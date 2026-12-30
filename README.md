# SpotShare

Application mobile sociale (Android / iOS) de **découverte et de partage de « spots »** : cafés de spécialité, points de vue, street art, restaurants insolites, parcs urbains.

Projet de fin de module *Flutter programmation multiplateforme*.

> 🚧 Projet en cours de développement. Les sections marquées *(à venir)* seront complétées au fil des fonctionnalités.

## Sommaire

- [Captures d'écran](#captures-décran)
- [Fonctionnalités](#fonctionnalités)
- [Architecture](#architecture)
- [Modèle de données](#modèle-de-données)
- [Installation et build](#installation-et-build)
- [Variables d'environnement et secrets](#variables-denvironnement-et-secrets)
- [Choix techniques et packages](#choix-techniques-et-packages)
- [Tests et qualité](#tests-et-qualité)
- [Répartition des tâches](#répartition-des-tâches)

## Captures d'écran

| Écran | Mode clair | Mode sombre |
|---|---|---|
| Feed | <img src="docs/screenshots/feed_light.jpg" width="220" alt="Feed, mode clair"> | <img src="docs/screenshots/feed_dark.jpg" width="220" alt="Feed, mode sombre"> |
| Fiche spot | <img src="docs/screenshots/detail_light.jpg" width="220" alt="Fiche spot, mode clair"> | <img src="docs/screenshots/detail_dark.jpg" width="220" alt="Fiche spot, mode sombre"> |
| Carte | <img src="docs/screenshots/map_light.jpg" width="220" alt="Carte, mode clair"> | <img src="docs/screenshots/map_dark.jpg" width="220" alt="Carte, mode sombre"> |

## Fonctionnalités

| Axe | État |
|---|---|
| 1. Authentification (e-mail + Google) et profil (photo depuis l'appareil ou la galerie, bio, catégories préférées) | ✅ |
| 1 bis. Tableau de bord du profil (spots en attente d'envoi, « Mes spots », « Favoris ») | ✅ |
| 2. Feed immersif plein écran (favori, note, commentaires depuis la carte) | ✅ |
| 2 bis. Carte OpenStreetMap (spots à proximité, filtre par rayon, clustering, position GPS) | ✅ |
| 3. Fiche spot (infos, galerie carrousel + zoom plein écran, avis, note moyenne calculée côté serveur) | ✅ |
| 4. Création et édition de spot (validation en temps réel, photo appareil/galerie + annotation au doigt, GPS ou recherche d'adresse) | ✅ |
| 5. Social : favoris, commentaires, partage natif (Share Sheet) et deep links vers la fiche | ✅ |
| 6. Mode hors-ligne (spots et photos consultables sans réseau, création et modification hors-ligne avec synchronisation automatique, même application fermée) | ✅ |

Socle transversal : thème Material 3 clair/sombre, FR/EN avec persistance du choix, navigation adaptative téléphone / tablette.

## Architecture

Clean Architecture organisée **par feature**, chaque feature étant découpée en trois couches :

```mermaid
flowchart TB
  subgraph Presentation["Presentation (Flutter + Riverpod)"]
    W[Screens / Widgets] --> C[Controllers<br/>AsyncNotifier]
    C --> P[Providers]
  end
  subgraph Domain["Domain (Dart pur)"]
    UC[Use cases] --> RI[[Repository interfaces]]
    E[Entities / validators]
  end
  subgraph Data["Data"]
    RImpl[Repository impl] --> DS[Data sources]
    RImpl --> DTO[DTO + mappers]
  end
  C --> UC
  RImpl -. implémente .-> RI
  DS --> FB[(Firebase<br/>Auth / Firestore / Storage / Functions)]
  DS --> DB[(Drift / SQLite)]
```

- **Domain** : entités (`freezed`), interfaces de repository, use cases et règles de validation. Aucune dépendance à Flutter ni à Firebase.
- **Data** : implémentations des repositories, DTO et data sources. Les exceptions Firebase sont converties en `Failure` (sealed class) : l'UI ne voit jamais une exception propre à une librairie.
- **Presentation** : écrans, widgets et controllers Riverpod. Les états asynchrones passent par `AsyncValue` (Loading / Data / Error), rendus par un `AsyncValueWidget` commun avec `AnimatedSwitcher`.
- **Injection de dépendances** : providers Riverpod. Un seul fichier par feature choisit l'implémentation concrète (`*_data_providers.dart`) ; les tests la remplacent avec `overrideWithValue`.

```
lib/
├── main.dart / app.dart        # init Firebase, ProviderScope, MaterialApp.router
├── background_sync.dart        # point d'entrée de la tâche de fond (sans interface)
├── core/                       # transversal : thème, router, l10n, erreurs, widgets,
│                               # base locale, réseau, lecture hors-ligne
└── features/
    ├── auth/      {domain, data, presentation}
    ├── feed/      {presentation}
    ├── map/       {domain, data, presentation}
    ├── profile/   {domain, data, presentation}
    ├── social/    {domain, data, presentation}
    ├── settings/  {domain, data, presentation}
    └── spots/     {domain, data, presentation}
functions/                      # Cloud Functions (TypeScript)
```

**Navigation** : `go_router` avec `StatefulShellRoute` (chaque onglet garde son état). Une redirection, fonction pure testée dans `core/router/auth_redirect.dart`, envoie l'utilisateur vers la connexion ou le feed selon l'état de `authStateProvider`.

**Rebuilds ciblés** : `ref.watch(provider.select(...))` et `Consumer` locaux. Par exemple, l'écran Paramètres ne reconstruit que le sélecteur modifié, et `MaterialApp` ne se reconstruit que si la langue ou le thème change. Pour les favoris, `isFavoriteProvider(spotId)` expose un simple booléen par spot : liker un spot ne reconstruit que **son** cœur, ce que vérifie un test de widget (`favorite_button_test.dart`).

**Carte et proximité** : la distance est calculée dans le domaine (formule de haversine, `GeoPosition.distanceTo`), et `filterNearbySpots` est une fonction pure testée unitairement. Firestore ne sait pas faire de requête « dans un rayon » : les spots récents sont filtrés côté client. À plus grande échelle, on indexerait les spots par geohash. Sans permission de localisation, la carte reste utilisable : tous les spots s'affichent, avec un bandeau qui explique comment réactiver la localisation. Le provider de position désactive la relance automatique de Riverpod 3, qui redemanderait sinon la permission en boucle.

**Mise à jour optimiste** : Firestore applique chaque écriture d'abord dans son cache local et notifie aussitôt les flux. Le cœur change donc instantanément, même hors-ligne, sans état optimiste écrit à la main. En revanche, le `Future` d'une écriture ne se termine qu'à la réponse du serveur : `writeWithoutBlocking` l'attend 2 secondes au plus, pour qu'un commentaire ou une note envoyés sans réseau ne bloquent pas l'écran. Firestore les enverra au retour de la connexion.

**Riverpod 3 et providers en pause** : un provider sans écouteur est mis en pause. Les controllers attendent donc une valeur asynchrone avec `ref.readFuture(...)` (`core/riverpod/ref_extensions.dart`), qui garde le provider écouté pendant l'attente.

### Mode hors-ligne

**Lecture : la base locale est la seule source affichée.** Firestore met à jour la base Drift (SQLite), et l'écran n'observe que Drift. L'affichage est donc immédiat au lancement et identique avec ou sans réseau (`core/offline/offline_first.dart`).

```mermaid
flowchart LR
  FS[(Firestore)] -->|snapshots| R[SpotRepositoryImpl]
  R -->|enregistre| DB[(Drift / SQLite)]
  DB -->|watch| UI[Feed, carte, fiche]
  R -->|précharge les photos| IMG[(Cache images)]
```

Sans réseau, Firestore répond depuis son propre cache, qui peut être vide. Ces réponses (`isFromCache`) complètent la base locale mais n'y suppriment jamais rien : seule une réponse du serveur prouve qu'un spot a été supprimé.

**Écriture : file d'attente locale (« outbox »).** Un spot créé ou modifié passe toujours par la file, même en ligne :

```mermaid
sequenceDiagram
  participant F as Formulaire
  participant Q as File d'attente (Drift + fichiers)
  participant S as SyncPendingSpots
  participant B as Firebase
  F->>Q: spot + photos (id déjà réservé)
  Note over Q: hors-ligne : le spot attend ici
  S->>Q: spots en attente
  loop chaque photo pas encore envoyée
    S->>B: envoi de la photo
    S->>Q: URL enregistrée
  end
  S->>B: création ou mise à jour du document
  S->>Q: retrait de la file
```

- **Quand ?** `PendingSpotsSync` relance l'envoi au démarrage, au retour du réseau et au retour de l'application au premier plan.
- **Application fermée** : quand elle passe en arrière-plan avec des spots en attente, `WorkmanagerSyncScheduler` programme une tâche système qui attend le réseau (WorkManager sur Android, BGTaskScheduler sur iOS). Elle exécute `lib/background_sync.dart`, qui réutilise le même `SyncPendingSpots`. Elle est annulée au retour dans l'application, pour éviter deux envois en parallèle.
- **Pas de doublon** : l'id du spot est réservé dès sa création et le document est créé dans une transaction qui ne fait rien s'il existe déjà. Une instance unique de `SyncPendingSpots` traite les envois un par un.
- **Reprise** : l'URL de chaque photo envoyée est enregistrée, une coupure ne fait pas tout recommencer.
- **Erreurs** : sans réseau, le spot reste en attente. S'il est refusé par le serveur, il est signalé dans le profil, où l'on peut le renvoyer ou le supprimer.
- **Édition** : la fiche garde la version publiée tant que la modification n'est pas envoyée ; elle est listée dans le profil, et rouvrir le formulaire la reprend. Seul l'auteur peut modifier son spot : depuis deux appareils, la dernière version envoyée l'emporte.
- **Limites** : le système choisit le moment de la tâche de fond. iOS attend souvent que le téléphone soit inactif, et ne la lance pas si l'utilisateur a fermé l'application de force. Les avis et commentaires déjà consultés restent lisibles grâce au cache de Firestore.

## Modèle de données

```mermaid
classDiagram
  class AuthUser {
    String uid
    String email
    String? displayName
    String? photoUrl
  }
  class UserProfile {
    String uid
    String displayName
    String bio
    String? avatarUrl
    List~SpotCategory~ favoriteCategories
  }
  class SpotCategory {
    <<enumeration>>
    cafe
    viewpoint
    streetArt
    restaurant
    park
  }
  class AppSettings {
    AppLanguage language
    AppThemePreference theme
  }
  class Spot {
    String id
    String title
    String description
    SpotCategory category
    String address
    GeoPosition position
    List~String~ photoUrls
    List~String~ tags
    String authorId
    String authorName
    int ratingSum
    int ratingCount
    int favoriteCount
    int commentCount
    DateTime createdAt
    double averageRating()
  }
  class GeoPosition {
    <<value object>>
    double latitude
    double longitude
  }
  class Review {
    String authorId
    String authorName
    String? authorAvatarUrl
    int rating
    String comment
    DateTime createdAt
  }
  class Comment {
    String id
    String authorId
    String authorName
    String? authorAvatarUrl
    String text
    DateTime createdAt
  }
  class PendingSpot {
    Spot spot
    PendingSpotStatus status
    bool isEdit
    List~String~ removedPhotoUrls
  }
  class PendingPhoto {
    String spotId
    int position
    String? filePath
    String contentType
    String? uploadedUrl
  }
  class PendingSpotStatus {
    <<enumeration>>
    waiting
    failed
  }
  PendingSpot *-- Spot
  PendingSpot "1" *-- "1..*" PendingPhoto
  PendingSpot --> PendingSpotStatus
  AuthUser "1" -- "1" UserProfile : uid
  UserProfile --> SpotCategory
  Spot --> SpotCategory
  Spot *-- GeoPosition
  Spot "1" *-- "0..*" Review : reviews
  Spot "1" *-- "0..*" Comment : comments
  UserProfile "1" -- "0..*" Spot : authorId
```

Firestore :

| Collection | Document | Champs |
|---|---|---|
| `users` | `{uid}` | `displayName`, `bio`, `avatarUrl`, `favoriteCategories[]`, `createdAt` |
| `spots` | `{spotId}` | `title`, `description`, `category`, `address`, `location` (GeoPoint), `photoUrls[]`, `tags[]`, `authorId`, `authorName`, `ratingSum`, `ratingCount`, `favoriteCount`, `commentCount`, `createdAt` |
| `spots/{spotId}/reviews` | `{authorUid}` | `authorName`, `authorAvatarUrl`, `rating` (1-5), `comment`, `createdAt` |
| `spots/{spotId}/comments` | `{autoId}` | `authorId`, `authorName`, `authorAvatarUrl`, `text` (1-500), `createdAt` |
| `users/{uid}/favorites` | `{spotId}` | `createdAt` (privé : seul le propriétaire lit et écrit) |

Les règles de sécurité (`firestore.rules`) n'autorisent la lecture qu'aux utilisateurs connectés. Chacun ne peut créer ou modifier que ses propres documents (profil, spots, avis), avec validation des champs. L'id d'un avis est l'uid de son auteur, donc un seul avis par personne et par spot.

Base locale (Drift, `core/database/app_database.dart`) :

| Table | Clé | Contenu |
|---|---|---|
| `cached_spots` | `id` | Copie des spots Firestore, listes `photoUrls` et `tags` en JSON |
| `pending_spots` | `id` | Spots créés ou modifiés (`isEdit`) sur l'appareil, pas encore publiés, avec leur `status` et les photos à supprimer |
| `pending_photos` | `spotId`, `position` | Nom du fichier de chaque photo, `uploadedUrl` une fois envoyée |

### Cloud Functions

| Fonction | Déclencheur | Rôle |
|---|---|---|
| `onReviewWritten` | écriture dans `spots/{id}/reviews/{uid}` | Recalcule `ratingSum` et `ratingCount` du spot avec une agrégation (`sum` + `count`) sur ses avis. Recalculer plutôt qu'incrémenter rend la fonction idempotente : un déclencheur livré deux fois ne compte pas l'avis en double, et les avis écrits avant le déploiement sont rattrapés. Les clients ne peuvent pas modifier ces champs (règles), ce qui rend la note infalsifiable. |
| `onFavoriteWritten` | écriture dans `users/{uid}/favorites/{spotId}` | Maintient `favoriteCount` du spot (+1 / -1). |
| `onCommentWritten` | écriture dans `spots/{id}/comments/{id}` | Maintient `commentCount` du spot (+1 / -1). |
| `geocodeSearch` | appel HTTPS (callable), utilisateur connecté | Recherche d'adresse (autocomplétion Geoapify). La clé d'API vient de Secret Manager et n'est jamais envoyée au client. |
| `geocodeReverse` | appel HTTPS (callable), utilisateur connecté | Adresse lisible d'une position GPS. |

### Firebase Storage

Les photos des spots sont rangées dans `users/{uid}/spots/{spotId}/…` et les photos de profil dans `users/{uid}/avatar/…` (`storage.rules`, 2 Mo max, réduites à 512 px). Chacun n'écrit que dans son propre dossier, uniquement des images JPEG ou PNG de moins de 5 Mo ; la lecture est réservée aux utilisateurs connectés. Les photos sont redimensionnées à 1600 px avant l'envoi.

Avis et commentaires sont distincts : un **avis** porte une note et il n'y en a qu'un par personne (modifiable) ; les **commentaires** forment un fil de discussion libre.

La note moyenne n'est pas stockée : elle est dérivée (`ratingSum / ratingCount`) dans l'entité `Spot`. La mise en forme du résultat (`functions/src/rating.ts`) est une fonction pure, testée avec `node --test`.

## Installation et build

### Prérequis

- Flutter **3.50+** (Dart 3.13.7+) : `flutter --version`, puis `flutter upgrade` si besoin
- Android Studio avec Android SDK, *cmdline-tools* et un émulateur (image **Google Play**, requise pour la connexion Google), ou un téléphone Android en mode développeur
- Pour iOS (15.0 minimum) : un Mac avec Xcode
- Node.js 20+ et Firebase CLI : `npm i -g firebase-tools`
- FlutterFire CLI : `dart pub global activate flutterfire_cli`

### Étapes

```bash
# 1. Cloner et installer les dépendances
git clone git@github.com:Skalefou/spotshare.git
cd spotshare
flutter pub get            # génère aussi les traductions (lib/l10n/generated)

# 2. (Uniquement si vous modifiez des classes @freezed / @riverpod)
dart run build_runner build -d

# 3. Ajouter la config Firebase Android (non versionnée, voir ci-dessous)
#    Console Firebase > Paramètres du projet > votre app Android > google-services.json
#    à placer dans android/app/google-services.json
#    (modèle : android/app/google-services.json.example)

# 4. Lancer l'application
flutter run
```

Au premier build Android, Gradle télécharge les composants manquants du SDK (NDK, CMake, plateformes) : prévoir une bonne connexion et environ 3 Go.

### Sur un appareil physique

- **Android** : activez le débogage USB, branchez le téléphone, puis `flutter run`.
- **iOS** : ouvrez `ios/Runner.xcworkspace` dans Xcode, choisissez votre compte dans *Runner > Signing & Capabilities > Team*, puis `flutter run`.

`flutter devices` liste les appareils détectés. Pour une démo fluide, utilisez le mode release : `flutter run --release`.

### Générer l'application

```bash
flutter build apk --release    # build/app/outputs/flutter-apk/app-release.apk
flutter build ipa --release    # nécessite un compte Apple Developer
```

L'APK de release est signé avec la clé de debug, ce qui suffit pour l'installer à la main. Une publication sur le Play Store demanderait une clé dédiée.

### Connexion Google sur iOS

`ios/Runner/Info.plist` contient l'identifiant client iOS (`GIDClientID`, le même que `iosClientId` dans `lib/firebase_options.dart`) et sa version inversée dans `CFBundleURLSchemes`. Si vous reliez l'application à un autre projet Firebase, remplacez ces deux valeurs : sans elles, l'application plante à l'ouverture de la connexion Google.

Les fichiers générés (`*.g.dart`, `*.freezed.dart`, traductions) sont versionnés : le projet compile sans passer par `build_runner`.

### Configuration Firebase (nouveau projet Firebase uniquement)

Le dépôt est déjà relié au projet `spotshare-a403d`. Pour le relier à votre propre projet :

1. Dans la console Firebase, créez un projet en forfait **Blaze**, nécessaire pour Cloud Functions et Storage (configurez une alerte de budget).
2. Activez **Authentication** (fournisseurs *E-mail/Mot de passe* et *Google*), **Cloud Firestore** et **Storage**.
3. `firebase login` puis `flutterfire configure --project=<id> --platforms=android,ios`.
4. Ajoutez l'empreinte SHA-1 de votre clé de debug (requise pour Google Sign-In) dans les paramètres de l'app Android, puis relancez l'étape 3 :
   ```bash
   cd android && ./gradlew signingReport
   ```
5. Déployez les règles de sécurité et les Cloud Functions (région `europe-west1`, même zone que la base `eur3`) :
   ```bash
   npm --prefix functions ci
   firebase functions:secrets:set GEOCODING_API_KEY   # clé Geoapify (voir plus bas)
   firebase deploy --only firestore:rules,storage,functions,hosting
   ```

### Partage et deep links

Le bouton **Partager** (feed et fiche) ouvre la feuille de partage native avec un lien `https://spotshare-a403d.web.app/spot/<id>` :

- **Android, app installée** : le lien est un *App Link* vérifié et ouvre directement la fiche. La vérification repose sur [`hosting/public/.well-known/assetlinks.json`](hosting/public/.well-known/assetlinks.json), qui liste l'empreinte **SHA-256** du certificat de signature (clé de debug du poste de dev ; ajoutez celle de la clé release pour une build publiée).
- **Sinon** (app absente, lien non vérifié, iOS) : Firebase Hosting affiche une petite page ([`spot.html`](hosting/public/spot.html)) avec un bouton `spotshare://app/spot/<id>`, schéma personnalisé déclaré sur Android et iOS.
- Les *Universal Links* iOS demandent un compte Apple Developer payant (Team ID) : on s'en tient au schéma personnalisé.

go_router ne garde que le chemin du lien (`/spot/<id>`), qui est exactement la route de la fiche. Si l'utilisateur n'est pas connecté, la page demandée est mémorisée (`/sign-in?from=/spot/<id>`) et rouverte après la connexion. Ouverte par un lien, la fiche est seule dans la pile : un bouton « Retour au feed » remplace la flèche retour.

```bash
firebase deploy --only hosting
# Empreinte SHA-256 de la clé de debug (à reporter dans assetlinks.json)
keytool -J-Duser.language=en -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android | grep SHA256
# Tester un lien sur l'émulateur
adb shell am start -a android.intent.action.VIEW -d "https://spotshare-a403d.web.app/spot/<id>"
```

### Données de démonstration

En mode debug, l'onglet Feed vide propose un bouton **« Charger des spots de démo »** qui insère 5 spots parisiens avec un avis chacun. Le bouton est absent des builds release (`kDebugMode`).

### Essayer le mode hors-ligne

1. Avec du réseau, connectez-vous et parcourez le feed : les spots et leurs photos sont enregistrés sur l'appareil.
2. Activez le mode avion : un bandeau « Hors ligne » s'affiche, le feed et les fiches restent consultables.
3. Créez un spot avec une photo : il apparaît dans le profil, « En attente de publication ».
4. Désactivez le mode avion en gardant l'application ouverte : le spot est publié automatiquement et quitte la liste.

Pour tester l'envoi application fermée, passez-la en arrière-plan avant l'étape 4. Le système choisit le moment de l'envoi, qui n'est donc pas immédiat.

## Variables d'environnement et secrets

- Les identifiants **client** Firebase (`lib/firebase_options.dart`, `android/app/google-services.json`) identifient le projet sans donner de droits : la sécurité repose sur les règles Firestore et sur Firebase Auth. Par précaution, `google-services.json` n'est **pas versionné** (voir `.gitignore`) : chaque développeur le télécharge depuis la console Firebase. Le modèle [`google-services.json.example`](android/app/google-services.json.example) décrit sa structure. Il contient le SHA-1 de la clé de debug de chaque poste (à ajouter dans la console, voir ci-dessus).
- La carte utilise les tuiles OpenStreetMap, qui **ne demandent aucune clé**.
- La **clé de géocodage** (recherche d'adresse, [Geoapify](https://www.geoapify.com/), offre gratuite) n'est **jamais** dans le code Flutter. Elle est stockée dans Secret Manager et lue uniquement par les Cloud Functions `geocodeSearch` et `geocodeReverse` (`defineSecret`), qui vérifient aussi que l'appelant est connecté :
  ```bash
  firebase functions:secrets:set GEOCODING_API_KEY
  ```
- Le fichier [`.env.example`](.env.example) documente les secrets attendus. Pour l'émulateur local des Functions, copiez-le en `functions/.secret.local` (non versionné) et renseignez la clé.

## Choix techniques et packages

| Besoin | Package | Pourquoi |
|---|---|---|
| Gestion d'état / DI | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` | `AsyncValue` couvre nativement Loading / Data / Error ; `select` pour des rebuilds ciblés ; overrides simples dans les tests. |
| Navigation | `go_router` | Routes déclaratives, redirection selon l'auth, `StatefulShellRoute` pour les onglets, deep links. |
| UI Material 3 | `material_ui`, `cupertino_ui` | Packages officiels qui remplacent `package:flutter/material.dart`, déprécié depuis Flutter 3.47. |
| Entités immuables | `freezed` | `copyWith`, égalité par valeur, moins de code répétitif. |
| Auth / BDD | `firebase_auth`, `cloud_firestore`, `google_sign_in` | Stack imposée. Session persistée et jeton JWT rafraîchi automatiquement par le SDK. |
| Préférences locales | `shared_preferences` | Langue et thème, lus de façon synchrone au démarrage (pas de flash). |
| Base locale | `drift`, `drift_flutter`, `path_provider` | SQL typé, vérifié à la compilation, et requêtes observables (`watch`) qui se branchent directement sur Riverpod. |
| État du réseau | `connectivity_plus` | Détecte le retour de la connexion pour lancer la synchronisation. |
| Tâche de fond | `workmanager` | Envoie les spots en attente quand l'application est fermée, sur Android et iOS. |
| Traductions | `flutter_localizations`, `intl` (ARB + `gen-l10n`) | Outil officiel, traductions typées et vérifiées à la compilation. |
| Images distantes | `cached_network_image` | Cache disque et décodage à la taille affichée (`memCacheWidth`). |
| Carte | `flutter_map`, `latlong2`, `flutter_map_marker_cluster` | Tuiles OpenStreetMap **sans clé d'API**, clustering des marqueurs, thème sombre via `darkModeTileBuilder`. |
| Géolocalisation | `geolocator` | Permission, GPS et dernière position connue en secours, sur Android et iOS. |
| Photos | `image_picker` | Appareil photo et galerie, redimensionnement natif (1600 px, JPEG 80 %). |
| Stockage / serveur | `firebase_storage`, `cloud_functions` | Upload des photos ; appel des fonctions de géocodage. |
| Partage | `share_plus` | Feuille de partage native Android/iOS (ancrée au bouton sur iPad). |
| Annotation | `CustomPainter` + `dart:ui` (aucun package) | Dessin au doigt et export PNG en pleine résolution. |
| Serveur | `firebase-functions` v2, `firebase-admin` (TypeScript, Node 22) | Logique critique hors du client (note des spots) ; secrets en Secret Manager. |
| Tests | `mocktail`, `fake_cloud_firestore` | Mocks sans génération de code ; Firestore en mémoire pour tester les vrais mappings. |

## Tests et qualité

```bash
flutter analyze   # lints stricts (const, trailing commas…), 0 avertissement attendu
flutter test      # tests unitaires et de widgets
npm --prefix functions test   # tests des Cloud Functions
```

### Accessibilité

Le RGAA vise les sites et services en ligne ; pour une application mobile, on s'appuie sur les règles WCAG dont il est tiré :

- **Contraste** : thèmes Material 3 clair et sombre, dégradés sombres sous les textes posés sur une photo.
- **Lecteur d'écran** (TalkBack, VoiceOver) : boutons, marqueurs de carte et compteurs nommés, titres de section annoncés comme titres, erreurs de formulaire et bandeau hors-ligne annoncés dès leur apparition.
- **Zones tactiles** : 48 px minimum.
- **Contrôle automatique** : `test/accessibility_test.dart` vérifie contraste, noms et zones tactiles sur six écrans, en clair et en sombre.

**Limites** : ces contrôles ne remplacent pas un audit ni un essai complet au lecteur d'écran. L'annotation de photo se fait uniquement au doigt (étape facultative), et les photos n'ont pas de description saisie par l'auteur.

### Couverture

Couverture actuelle :

- **Unitaires** : validateurs, use cases (mocks), mappers d'erreurs, `FirebaseAuthRepository` (mocks), `ProfileRepositoryImpl` et `SpotRepositoryImpl` (Firestore en mémoire), entités (`Spot.averageRating`, `GeoPosition.distanceTo`), filtre de proximité et `nearbySpotsProvider`, `SaveSpot` (upload, création, édition, photos retirées) et `SpotValidators`, écriture des spots, géocodage via Cloud Function (mocks), contrôleur de dessin et export de l'image annotée, use cases sociaux (favori, commentaire, avis), repositories favoris/commentaires (Firestore en mémoire), controllers Riverpod, redirection du router (dont la conservation d'un deep link à travers la connexion), liens de partage et use case `ShareSpot`, persistance des paramètres, calcul de note, compteurs et mise en forme du géocodage des Cloud Functions, **mode hors-ligne** (flux `offlineFirst`, base Drift en mémoire, file d'attente et ses fichiers, synchronisation : coupure, reprise, refus, envois simultanés, modification remplacée ou reprise, tâche de fond, et scénario complet création hors-ligne → publication).
- **Widgets** : formulaire de connexion (validation en temps réel, état de chargement, erreurs), profil (layout téléphone et tablette), édition du profil, **fiche spot** (infos, avis, spot introuvable, layout tablette, ouverture de la galerie plein écran, retour au feed après un deep link), **feed** (carte plein écran, compteurs, swipe vertical, format portrait sur tablette), **bouton favori** (rebuild isolé), **bouton partager** (message traduit, lien, erreur), feuille de notation, feuille de commentaires, **carte** (marqueurs, clustering, aperçu au tap, permission refusée, rayon vide), **formulaire de spot** (erreurs de chaque champ, validation en temps réel, tags, publication complète de bout en bout, édition préremplie), étoiles de notation, shell de navigation adaptatif, bandeau hors-ligne, spots en attente (progression, nouvel essai, suppression confirmée), `AsyncValueWidget`.

## Répartition des tâches

| Membre | Contributions |
|---|---|
| Skalefou | Socle (architecture, thème, l10n, navigation), axes 1 à 5 : authentification et profil, feed et carte, fiche spot, création et édition de spot, social et partage ; règles de sécurité, Cloud Functions et Hosting |
| Fantom | Axe 6 : mode hors-ligne (base locale Drift, préchargement des photos, file d'attente et synchronisation, création et modification hors-ligne, tâche de fond) |
| Cece111 | Tableau de bord du profil (« Mes spots » et « Favoris », disponibles hors-ligne), transitions `Hero` entre onglets, validation du formulaire de spot champ par champ, accessibilité (lecteur d'écran, contrastes, zones tactiles), recentrage de la carte |
