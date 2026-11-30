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

| Mode clair | Mode sombre |
|---|---|
| *(à venir)* | *(à venir)* |

## Fonctionnalités

| Axe | État |
|---|---|
| 1. Authentification (e-mail + Google) et profil (bio, catégories préférées, tableau de bord) | ✅ |
| 2. Feed immersif plein écran (favori, note, commentaires depuis la carte) | ✅ |
| 2 bis. Carte OpenStreetMap (spots à proximité, filtre par rayon, clustering, position GPS) | ✅ |
| 3. Fiche spot (infos, galerie carrousel + zoom plein écran, avis, note moyenne calculée côté serveur) | ✅ |
| 4. Création de spot (formulaire, photo + annotation, GPS / adresse) | ⏳ |
| 5. Social : favoris et commentaires ✅, partage externe ⏳ | 🟡 |
| 6. Mode hors-ligne (base locale Drift, synchronisation différée) | ⏳ |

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
  DS --> FB[(Firebase Auth / Firestore)]
```

- **Domain** : entités (`freezed`), interfaces de repository, use cases et règles de validation. Aucune dépendance à Flutter ni à Firebase.
- **Data** : implémentations des repositories, DTO et data sources. Les exceptions Firebase sont converties en `Failure` (sealed class) : l'UI ne voit jamais une exception propre à une librairie.
- **Presentation** : écrans, widgets et controllers Riverpod. Les états asynchrones passent par `AsyncValue` (Loading / Data / Error), rendus par un `AsyncValueWidget` commun avec `AnimatedSwitcher`.
- **Injection de dépendances** : providers Riverpod. Un seul fichier par feature choisit l'implémentation concrète (`*_data_providers.dart`) ; les tests la remplacent avec `overrideWithValue`.

```
lib/
├── main.dart / app.dart        # init Firebase, ProviderScope, MaterialApp.router
├── core/                       # transversal : thème, router, l10n, erreurs, widgets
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

**Mise à jour optimiste** : Firestore applique chaque écriture d'abord dans son cache local et notifie aussitôt les flux. Le cœur change donc instantanément, même hors-ligne, sans état optimiste écrit à la main.

**Riverpod 3 et providers en pause** : un provider sans écouteur est mis en pause. Les controllers attendent donc une valeur asynchrone avec `ref.readFuture(...)` (`core/riverpod/ref_extensions.dart`), qui garde le provider écouté pendant l'attente.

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
    int rating
    String comment
    DateTime createdAt
  }
  AuthUser "1" -- "1" UserProfile : uid
  UserProfile --> SpotCategory
  Spot --> SpotCategory
  Spot *-- GeoPosition
  Spot "1" *-- "0..*" Review : reviews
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

### Cloud Functions

| Fonction | Déclencheur | Rôle |
|---|---|---|
| `onReviewWritten` | écriture dans `spots/{id}/reviews/{uid}` | Met à jour `ratingSum` et `ratingCount` du spot avec un `increment` atomique. Les clients ne peuvent pas modifier ces champs (règles), ce qui rend la note infalsifiable. |
| `onFavoriteWritten` | écriture dans `users/{uid}/favorites/{spotId}` | Maintient `favoriteCount` du spot (+1 / -1). |
| `onCommentWritten` | écriture dans `spots/{id}/comments/{id}` | Maintient `commentCount` du spot (+1 / -1). |

Avis et commentaires sont distincts : un **avis** porte une note et il n'y en a qu'un par personne (modifiable) ; les **commentaires** forment un fil de discussion libre.

La note moyenne n'est pas stockée : elle est dérivée (`ratingSum / ratingCount`) dans l'entité `Spot`. Le calcul de la variation (`functions/src/rating.ts`) est une fonction pure, testée avec `node --test`.

## Installation et build

### Prérequis

- Flutter **3.50+** (Dart 3.13+) : `flutter --version`
- Android Studio avec Android SDK, *cmdline-tools* et un émulateur (image **Google Play**, requise pour la connexion Google), ou un téléphone Android en mode développeur
- Pour iOS : un Mac avec Xcode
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

Les fichiers générés (`*.g.dart`, `*.freezed.dart`, traductions) sont versionnés : le projet compile sans passer par `build_runner`.

### Configuration Firebase (nouveau projet Firebase uniquement)

Le dépôt est déjà relié au projet `spotshare-a403d`. Pour le relier à votre propre projet :

1. Dans la console Firebase, créez un projet en forfait **Blaze**, nécessaire pour Cloud Functions et Storage (configurez une alerte de budget).
2. Activez **Authentication** (fournisseurs *E-mail/Mot de passe* et *Google*) et **Cloud Firestore**.
3. `firebase login` puis `flutterfire configure --project=<id> --platforms=android,ios`.
4. Ajoutez l'empreinte SHA-1 de votre clé de debug (requise pour Google Sign-In) dans les paramètres de l'app Android, puis relancez l'étape 3 :
   ```bash
   cd android && ./gradlew signingReport
   ```
5. Déployez les règles de sécurité et les Cloud Functions (région `europe-west1`, même zone que la base `eur3`) :
   ```bash
   npm --prefix functions ci
   firebase deploy --only firestore:rules,functions
   ```

### Données de démonstration

En mode debug, l'onglet Feed vide propose un bouton **« Charger des spots de démo »** qui insère 5 spots parisiens avec un avis chacun. Le bouton est absent des builds release (`kDebugMode`).

## Variables d'environnement et secrets

- Les identifiants **client** Firebase (`lib/firebase_options.dart`, `android/app/google-services.json`) identifient le projet sans donner de droits : la sécurité repose sur les règles Firestore et sur Firebase Auth. Par précaution, `google-services.json` n'est **pas versionné** (voir `.gitignore`) : chaque développeur le télécharge depuis la console Firebase. Le modèle [`google-services.json.example`](android/app/google-services.json.example) décrit sa structure. Il contient le SHA-1 de la clé de debug de chaque poste (à ajouter dans la console, voir ci-dessus).
- Les **clés d'API sensibles** (géocodage / cartographie) ne sont **jamais** dans le code Flutter : elles seront stockées dans Secret Manager et utilisées uniquement par les Cloud Functions *(à venir)* :
  ```bash
  firebase functions:secrets:set GEOCODING_API_KEY
  ```
- Le fichier [`.env.example`](.env.example) documente les variables attendues. Copiez-le en `.env` (non versionné) pour l'émulateur local des Functions.

## Choix techniques et packages

| Besoin | Package | Pourquoi |
|---|---|---|
| Gestion d'état / DI | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` | `AsyncValue` couvre nativement Loading / Data / Error ; `select` pour des rebuilds ciblés ; overrides simples dans les tests. |
| Navigation | `go_router` | Routes déclaratives, redirection selon l'auth, `StatefulShellRoute` pour les onglets, deep links. |
| UI Material 3 | `material_ui`, `cupertino_ui` | Packages officiels qui remplacent `package:flutter/material.dart`, déprécié depuis Flutter 3.47. |
| Entités immuables | `freezed` | `copyWith`, égalité par valeur, moins de code répétitif. |
| Auth / BDD | `firebase_auth`, `cloud_firestore`, `google_sign_in` | Stack imposée. Session persistée et jeton JWT rafraîchi automatiquement par le SDK. |
| Préférences locales | `shared_preferences` | Langue et thème, lus de façon synchrone au démarrage (pas de flash). |
| Traductions | `flutter_localizations`, `intl` (ARB + `gen-l10n`) | Outil officiel, traductions typées et vérifiées à la compilation. |
| Images distantes | `cached_network_image` | Cache disque et décodage à la taille affichée (`memCacheWidth`). |
| Carte | `flutter_map`, `latlong2`, `flutter_map_marker_cluster` | Tuiles OpenStreetMap **sans clé d'API**, clustering des marqueurs, thème sombre via `darkModeTileBuilder`. |
| Géolocalisation | `geolocator` | Permission, GPS et dernière position connue en secours, sur Android et iOS. |
| Serveur | `firebase-functions` v2, `firebase-admin` (TypeScript, Node 22) | Logique critique hors du client (note des spots) ; secrets en Secret Manager. |
| Tests | `mocktail`, `fake_cloud_firestore` | Mocks sans génération de code ; Firestore en mémoire pour tester les vrais mappings. |

À venir : `image_picker`, `drift`, `connectivity_plus`, `share_plus`.

## Tests et qualité

```bash
flutter analyze   # lints stricts (const, trailing commas…), 0 avertissement attendu
flutter test      # tests unitaires et de widgets
npm --prefix functions test   # tests des Cloud Functions
```

Couverture actuelle :

- **Unitaires** : validateurs, use cases (mocks), mappers d'erreurs, `FirebaseAuthRepository` (mocks), `ProfileRepositoryImpl` et `SpotRepositoryImpl` (Firestore en mémoire), entités (`Spot.averageRating`, `GeoPosition.distanceTo`), filtre de proximité et `nearbySpotsProvider`, use cases sociaux (favori, commentaire, avis), repositories favoris/commentaires (Firestore en mémoire), controllers Riverpod, redirection du router, persistance des paramètres, calcul de note et des compteurs des Cloud Functions.
- **Widgets** : formulaire de connexion (validation en temps réel, état de chargement, erreurs), profil (layout téléphone et tablette), édition du profil, **fiche spot** (infos, avis, spot introuvable, layout tablette, ouverture de la galerie plein écran), **feed** (carte plein écran, compteurs, swipe vertical, format portrait sur tablette), **bouton favori** (rebuild isolé), feuille de notation, feuille de commentaires, **carte** (marqueurs, clustering, aperçu au tap, permission refusée, rayon vide), étoiles de notation, shell de navigation adaptatif, `AsyncValueWidget`.

## Répartition des tâches

| Membre | Contributions |
|---|---|
| Skalefou | Socle (architecture, thème, l10n, navigation), authentification et profil |
| *(à compléter)* | |
| *(à compléter)* | |
