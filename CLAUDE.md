# CLAUDE.md : Projet Flutter « SpotShare »

Projet de fin de module *Flutter programmation multiplateforme*. Application sociale mobile de référencement et de partage de « spots » (cafés de spécialité, points de vue, street art, restaurants insolites, parcs urbains).

Objectif pédagogique : démontrer une maîtrise avancée de Flutter et de Dart 3 avec une application robuste, réactive, performante, résiliente aux pannes réseau et intégralement testée.

## Cadre du projet

- **Équipe** : 3 personnes maximum (2 seulement si l'effectif de la classe l'impose). Travail réparti équitablement ; chaque étudiant est évalué sur sa contribution personnelle et sur le livrable global.
- **Date limite des livrables** : 01/01/2027. Le dépôt git, avec toutes ses dépendances, doit être disponible au moins 2 semaines avant la soutenance.
- **Soutenance** : 15 min = 3 min de démo sur **device physique** + 12 min de questions/réponses. Pendant la soutenance, le code est relu et des fonctionnalités sont modifiées en direct.
- **Usage de l'IA** : autorisé et recommandé, mais **tout code doit pouvoir être expliqué et modifié par l'étudiant**. Écrire un code simple, lisible et commenté là où la logique n'est pas évidente. Ne pas introduire de code que l'équipe ne comprendrait pas.
- **Plateformes cibles** : Android et iOS (smartphones), avec layout adaptatif pour tablettes et grands écrans.

## Stack imposée

- Flutter + Dart 3
- Gestion d'état : **Riverpod** ou **BLoC/Cubit** (choisir l'un des deux et s'y tenir dans tout le projet)
- Backend Firebase : Authentication, Cloud Firestore, Cloud Functions
- Material 3, thème clair et sombre
- Images distantes via `CachedNetworkImage`

## Fonctionnalités à livrer (6 axes, à répartir équitablement)

1. **Authentification & profil** : inscription/connexion e-mail + mot de passe et OAuth ; édition du profil (avatar, bio, préférences) ; tableau de bord perso (spots créés, favoris).
2. **Feed immersif** : feed vertical plein écran (photos/vidéos courtes) ; notation, commentaires et favoris directement depuis les cartes du feed ; vue carte secondaire (spots à proximité, filtre géolocalisé, clustering).
3. **Fiche spot (Detail View)** : titre, description, catégorie, adresse, note moyenne, tags ; galerie carrousel (swipe, zoom plein écran) ; avis de la communauté.
4. **Création/édition de spot** : formulaire avec validation en temps réel ; photo via l'appareil ou la galerie, avec prévisualisation et annotation par dessin ; localisation par GPS ou recherche d'adresse.
5. **Social & partage** : favoris (« likes »), commentaires ; partage externe via Deep Links ou Share Sheet natif.
6. **Offline & persistance locale** : consultation hors-ligne des spots et images préchargés ; base locale avec stratégie de synchronisation ; capture photo hors-ligne avec stockage temporaire et synchronisation différée au retour du réseau.

## Règles d'architecture (critères éliminatoires pour la notation)

### Couches (Clean Architecture / Layered)

- **Presentation** : widgets, controllers/notifiers/blocs, logique UI.
- **Domain** : entités, value objects, use cases/interactors. Aucune dépendance à Flutter ni à Firebase.
- **Data** : DTOs, mappers, data sources (API distante / base locale).
- **Repository pattern** : abstraction totale des sources de données vis-à-vis du domaine. Le domaine ne connaît que des interfaces de repository.

### Gestion d'état

- Utiliser Riverpod **ou** BLoC/Cubit de façon cohérente, avec des responsabilités finement découpées.
- **Interdit** : `setState` global ou reconstruction d'une page entière pour un changement d'état local (ex. basculer un favori). Les rebuilds doivent être chirurgicaux et limités au composant concerné (`select`, `Consumer` ciblé, `BlocSelector`, etc.).
- États asynchrones **toujours explicites** via `AsyncValue` ou des sealed classes couvrant au minimum : `Initial`, `Loading`, `Data`, `Error`. L'UI doit gérer chacun de ces cas.

### UI & arbre de widgets

- **Modularité stricte** : toute méthode `build()` de plus de **80 lignes** doit être refactorisée en widgets isolés (`StatelessWidget`).
- Préférer `StatelessWidget` + gestion d'état robuste.
- **`const` partout** où c'est possible (constructeurs et arbre statique). Activer et respecter les lints `prefer_const_constructors` et `prefer_const_literals_to_create_immutables`.
- **Performance** : 60/120 fps constants, zéro jank lors des défilements de listes et manipulations de carte. Éviter le travail lourd dans `build()`.
- **Animations** : transitions `Hero` entre liste/carte et fiche détaillée ; `AnimatedSwitcher` pour les transitions d'état ; micro-interactions fluides.
- **Médias** : `CachedNetworkImage` avec dimensionnement optimisé et mise en cache.
- **Responsive** : `LayoutBuilder`, `OrientationBuilder` ou `MediaQuery` ; fonctionnel sur téléphones de toutes tailles et sur tablettes.
- **Material 3 & accessibilité** : `SafeArea` respectée, thème complet clair **et** sombre.
- **Localisation FR et EN** pour toutes les chaînes de l'interface (pas de texte en dur dans les widgets) ; la langue choisie par l'utilisateur est **persistée**.

### Backend Firebase

- **Firebase Auth** : sessions sécurisées, persistance des jetons (JWT).
- **Cloud Firestore** : données temps réel (spots, commentaires, profils) avec **règles de sécurité strictes** selon le rôle et l'état d'authentification.
- **Cloud Functions** : logique métier critique côté serveur.
- **Secrets** : la clé d'API cartographique et toute requête sensible passent par une Cloud Function. **Ne jamais exposer de clé d'API dans le code client Flutter** ni la committer dans le dépôt. Utiliser des variables d'environnement (fichier non versionné + exemple type `.env.example` documenté).

## Tests

- Tests unitaires couvrant les **Repositories**, **Use Cases** et **Providers/Blocs**.
- Tests de widgets sur les composants critiques : carte, fiche lieu, formulaires.
- Lancer `flutter analyze` et `flutter test` avant chaque commit/PR.

## Conventions Git

- Dépôt public ou accessible, **historique propre, atomique et structuré selon Conventional Commits** : `feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`, `style:`, `perf:`. Exemple : `feat(feed): add favorite toggle on spot card`.
- Un commit = un changement logique. Pas de commit fourre-tout.
- Recommandé : branches de fonctionnalités (`feature/...`) et Pull Requests relues entre pairs.
- L'historique doit refléter une contribution équilibrée entre les membres de l'équipe.

## Livrables : README.md professionnel

Le `README.md` doit contenir :

- Présentation du projet et captures d'écran (**modes clair et sombre**)
- Diagramme d'architecture et modèle de données (diagramme de classes / entités)
- Tableau de répartition des tâches réalisées par chaque membre
- Procédure d'installation et de build étape par étape
- Gestion des variables d'environnement (ex. clés d'API cartographiques)
- Documentation des choix techniques clés et des packages tiers retenus

## Grille d'évaluation (100 pts, convertis sur 20)

| Domaine | Points |
|---|---|
| 1. Architecture & gestion d'état (couches, Riverpod/BLoC, rebuilds isolés, états async) | 10 |
| 2. UI, arbre de widgets & ergonomie (modularité, `const`, responsive, M3 clair/sombre, FR/EN, animations) | 8 |
| 3. Services backend & base de données (Auth, Firestore + règles, Cloud Functions, masquage des clés) | 8 |
| 4. Périmètre fonctionnel & intégration (carte, géoloc, clustering, formulaire + photo, offline, social) | 8 |
| 5. Tests, robustesse & outillage (unitaires + widgets) | 6 |
| 6. Soutenance & travail d'équipe (historique Git, démo live sur device physique, justification des choix) | 60 |

La soutenance pèse 60 % de la note : la démo doit être fluide sur un appareil physique, et chaque membre doit savoir expliquer et modifier n'importe quelle partie du code.

## Consignes pour Claude

- Respecter strictement les règles d'architecture ci-dessus ; en cas de doute, proposer la solution la plus simple qui les respecte.
- Expliquer brièvement chaque choix non trivial pour que l'étudiant puisse le justifier à l'oral, et privilégier des changements petits et faciles à relire.
- Ne jamais mettre de secret ou de clé d'API dans le code client ni dans un commit.
- Écrire les messages de commit en Conventional Commits.
- Ajouter ou mettre à jour les tests en même temps que le code ; garder `flutter analyze` sans avertissement.
- Mettre à jour le README quand l'architecture, les packages ou la procédure de build changent.
