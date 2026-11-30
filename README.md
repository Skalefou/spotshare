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
| 2. Feed immersif et carte (clustering, géolocalisation) | ⏳ |
| 3. Fiche spot (galerie, avis) | ⏳ |
| 4. Création de spot (formulaire, photo + annotation, GPS / adresse) | ⏳ |
| 5. Social (favoris, commentaires, partage) | ⏳ |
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
    ├── profile/   {domain, data, presentation}
    ├── settings/  {domain, data, presentation}
    └── spots/     {domain, presentation}
```

**Navigation** : `go_router` avec `StatefulShellRoute` (chaque onglet garde son état). Une redirection, fonction pure testée dans `core/router/auth_redirect.dart`, envoie l'utilisateur vers la connexion ou le feed selon l'état de `authStateProvider`.

**Rebuilds ciblés** : `ref.watch(provider.select(...))` et `Consumer` locaux. Par exemple, l'écran Paramètres ne reconstruit que le sélecteur modifié, et `MaterialApp` ne se reconstruit que si la langue ou le thème change.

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
  AuthUser "1" -- "1" UserProfile : uid
  UserProfile --> SpotCategory
```

Firestore :

| Collection | Document | Champs |
|---|---|---|
| `users` | `{uid}` | `displayName`, `bio`, `avatarUrl`, `favoriteCategories[]`, `createdAt` |

Les règles de sécurité (`firestore.rules`) n'autorisent la lecture qu'aux utilisateurs connectés, et la création ou la modification qu'au propriétaire du profil, avec validation des champs.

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
5. Déployez les règles de sécurité : `firebase deploy --only firestore:rules`.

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
| Tests | `mocktail`, `fake_cloud_firestore` | Mocks sans génération de code ; Firestore en mémoire pour tester les vrais mappings. |

À venir : `flutter_map` + OpenStreetMap (carte, sans clé côté client), `flutter_map_marker_cluster`, `geolocator`, `image_picker`, `drift`, `connectivity_plus`, `share_plus`.

## Tests et qualité

```bash
flutter analyze   # lints stricts (const, trailing commas…), 0 avertissement attendu
flutter test      # tests unitaires et de widgets
```

Couverture actuelle :

- **Unitaires** : validateurs, use cases (mocks), mappers d'erreurs, `FirebaseAuthRepository` (mocks), `ProfileRepositoryImpl` (Firestore en mémoire), controllers Riverpod, redirection du router, persistance des paramètres.
- **Widgets** : formulaire de connexion (validation en temps réel, état de chargement, erreurs), profil (layout téléphone et tablette), édition du profil, shell de navigation adaptatif, `AsyncValueWidget`.

## Répartition des tâches

| Membre | Contributions |
|---|---|
| Skalefou | Socle (architecture, thème, l10n, navigation), authentification et profil |
| *(à compléter)* | |
| *(à compléter)* | |
