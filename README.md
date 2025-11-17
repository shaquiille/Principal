# Visualization App - Application d'Apprentissage de la Visualisation

Une application iOS native développée en SwiftUI pour apprendre et pratiquer la visualisation mentale guidée.

## 📱 Aperçu

Visualization App est une application mobile iOS qui aide les utilisateurs à apprendre et pratiquer différentes techniques de visualisation mentale. L'application propose des exercices guidés avec minuteur, suivi de progression et multiples catégories d'exercices.

## ✨ Fonctionnalités

### Exercices de Visualisation
- **8 exercices guidés** couvrant différentes catégories
- **Instructions étape par étape** pour chaque exercice
- **Durées variées** (5 à 12 minutes)
- **Niveaux de difficulté** : Débutant, Intermédiaire, Avancé

### Catégories d'Exercices
- 🧘 **Relaxation** - Détente et réduction du stress
- 🎯 **Concentration** - Amélioration du focus mental
- 🎨 **Créativité** - Stimulation de l'imagination
- 💚 **Guérison** - Bien-être physique et mental
- 🎓 **Objectifs** - Visualisation de la réussite
- 🧠 **Mémoire** - Techniques de mémorisation

### Lecteur d'Exercices
- ⏱️ **Minuteur interactif** avec cercle de progression
- ▶️ **Contrôles lecture/pause**
- ⏭️ **Navigation entre les étapes**
- 🎵 **Support audio ambiant** (infrastructure en place)
- ⭐ **Évaluation post-exercice**

### Suivi de Progression
- 📊 **Statistiques détaillées**
  - Nombre total de sessions
  - Minutes de pratique accumulées
  - Série actuelle et record
  - Catégorie préférée
- 📅 **Historique des sessions**
- ✅ **Exercices complétés**
- 📈 **Barre de progression globale**

### Paramètres et Personnalisation
- 🔔 **Notifications et rappels quotidiens**
- 🔊 **Contrôle du volume audio**
- 📚 **Guide de visualisation intégré**
- 💡 **Conseils pour débutants**
- 🔄 **Réinitialisation des données**

## 🏗️ Architecture

L'application suit les bonnes pratiques SwiftUI avec une architecture MVVM (Model-View-ViewModel) :

```
VisualizationApp/
├── VisualizationApp/
│   ├── VisualizationAppApp.swift          # Point d'entrée de l'application
│   ├── Models/
│   │   ├── VisualizationExercise.swift    # Modèle des exercices
│   │   └── UserProgress.swift              # Modèle de progression et ProgressManager
│   └── Views/
│       ├── ContentView.swift               # Vue principale avec TabView
│       ├── ExerciseListView.swift          # Liste des exercices avec filtres
│       ├── ExerciseDetailView.swift        # Détails d'un exercice
│       ├── ExercisePlayerView.swift        # Lecteur guidé avec timer
│       ├── ProgressView.swift              # Statistiques et progression
│       └── SettingsView.swift              # Paramètres et aide
```

## 🛠️ Technologies Utilisées

- **Swift** - Langage de programmation
- **SwiftUI** - Framework UI déclaratif
- **AVFoundation** - Pour la gestion audio (infrastructure)
- **UserDefaults** - Persistance des données locales
- **Combine** - Gestion d'état réactive avec `@Published`

## 📋 Prérequis

- macOS 13.0+ (Ventura ou supérieur)
- Xcode 15.0+
- iOS 17.0+ (pour le déploiement)
- Compte développeur Apple (pour le déploiement sur appareil physique)

## 🚀 Installation et Configuration

### 1. Cloner le Repository

```bash
git clone <repository-url>
cd Principal
```

### 2. Créer un Projet Xcode

Puisque le code source Swift est fourni, vous devez créer un nouveau projet Xcode :

1. Ouvrir Xcode
2. File > New > Project
3. Sélectionner "iOS" > "App"
4. Configurer le projet :
   - **Product Name** : VisualizationApp
   - **Team** : Sélectionner votre équipe de développement
   - **Organization Identifier** : com.yourcompany (ou votre identifiant)
   - **Interface** : SwiftUI
   - **Language** : Swift
   - **Storage** : None
5. Choisir l'emplacement de sauvegarde

### 3. Importer les Fichiers Sources

1. Supprimer le fichier `ContentView.swift` généré par défaut
2. Glisser-déposer tous les fichiers du dossier `VisualizationApp/VisualizationApp/` dans votre projet Xcode
3. Assurez-vous que les fichiers sont dans les bons groupes :
   - Models/
   - Views/
   - VisualizationAppApp.swift (racine)

### 4. Configuration du Projet

#### Info.plist

Si nécessaire, ajoutez les permissions suivantes dans Info.plist :

```xml
<key>NSUserNotificationsUsageDescription</key>
<string>Nous utilisons les notifications pour vous rappeler de pratiquer la visualisation quotidiennement.</string>

<key>NSMicrophoneUsageDescription</key>
<string>L'accès au microphone est utilisé pour le son ambiant (optionnel).</string>
```

#### Capacités (Capabilities)

Si vous souhaitez ajouter des notifications push :
1. Sélectionner le projet dans le navigateur
2. Target > Signing & Capabilities
3. Cliquer sur "+ Capability"
4. Ajouter "Push Notifications"

### 5. Compiler et Exécuter

1. Sélectionner un simulateur iOS (iPhone 15 Pro recommandé)
2. Appuyer sur `Cmd + R` ou cliquer sur le bouton Play
3. L'application devrait se lancer sur le simulateur

## 📱 Utilisation

### Commencer un Exercice

1. Ouvrir l'onglet **Exercices**
2. Parcourir les exercices disponibles
3. Utiliser les filtres pour trouver un exercice par catégorie ou difficulté
4. Appuyer sur un exercice pour voir les détails
5. Appuyer sur **"Commencer l'exercice"**
6. Suivre les instructions guidées

### Suivre Votre Progression

1. Ouvrir l'onglet **Progrès**
2. Consulter vos statistiques :
   - Sessions totales
   - Minutes de pratique
   - Série actuelle
   - Record personnel
3. Voir l'historique des sessions récentes
4. Suivre votre progression globale

### Personnaliser l'Application

1. Ouvrir l'onglet **Paramètres**
2. Activer/désactiver les notifications
3. Configurer l'heure du rappel quotidien
4. Ajuster le volume du son ambiant
5. Accéder aux guides et conseils

## 🎯 Exercices Inclus

### 1. La Plage Tranquille (5 min - Débutant)
Visualisation d'une plage paisible pour une relaxation profonde.

### 2. La Sphère de Lumière (7 min - Intermédiaire)
Création d'une sphère protectrice pour améliorer la concentration.

### 3. Le Jardin Créatif (10 min - Intermédiaire)
Exploration d'un jardin imaginaire pour stimuler la créativité.

### 4. Le Rayon de Guérison (8 min - Débutant)
Utilisation de la lumière curative pour le bien-être physique.

### 5. Vision de Réussite (9 min - Avancé)
Visualisation d'objectifs atteints pour programmer le succès.

### 6. Le Palais de Mémoire (12 min - Avancé)
Technique de mémorisation avec un palais mental.

### 7. La Montagne Intérieure (6 min - Débutant)
Visualisation d'une montagne pour force et stabilité mentale.

### 8. L'Eau Purificatrice (5 min - Débutant)
Purification mentale avec une cascade de lumière.

## 🔮 Fonctionnalités Futures

### Améliorations Prévues

- [ ] **Audio guidé** avec narration vocale
- [ ] **Sons d'ambiance** personnalisables par exercice
- [ ] **Mode sombre** automatique
- [ ] **Widget iOS** pour accès rapide
- [ ] **Exercices personnalisés** créés par l'utilisateur
- [ ] **Synchronisation iCloud** des données
- [ ] **Apple Watch** companion app
- [ ] **Raccourcis Siri** pour lancer des exercices
- [ ] **Graphiques de progression** détaillés
- [ ] **Badges et récompenses** pour motivation
- [ ] **Partage social** des accomplissements
- [ ] **Mode hors ligne** complet
- [ ] **Langues multiples** (anglais, espagnol, etc.)
- [ ] **Export des données** en CSV/PDF

## 🧪 Tests

### Tests à Implémenter

```swift
// ExerciseModelTests.swift
- Vérification du chargement des exercices
- Validation de la structure des données
- Tests de filtrage par catégorie/difficulté

// ProgressManagerTests.swift
- Tests de sauvegarde/chargement des sessions
- Calcul des statistiques
- Mise à jour des séries

// ViewModelTests.swift
- Tests de logique métier
- Gestion des états
```

### Lancer les Tests

```bash
# Dans Xcode
Cmd + U

# Ou en ligne de commande
xcodebuild test -scheme VisualizationApp -destination 'platform=iOS Simulator,name=iPhone 15 Pro'
```

## 📦 Build et Distribution

### Build de Production

```bash
# Archiver l'application
xcodebuild archive \
  -scheme VisualizationApp \
  -archivePath ./build/VisualizationApp.xcarchive \
  -configuration Release

# Exporter l'IPA
xcodebuild -exportArchive \
  -archivePath ./build/VisualizationApp.xcarchive \
  -exportPath ./build \
  -exportOptionsPlist ExportOptions.plist
```

### TestFlight

1. Archiver l'application dans Xcode (Product > Archive)
2. Uploader vers App Store Connect
3. Configurer les informations de test
4. Inviter les testeurs beta

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créer une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. Committer vos changements (`git commit -m 'feat: add amazing feature'`)
4. Pusher vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

### Guidelines de Contribution

- Suivre les conventions Swift standard
- Utiliser SwiftUI pour les nouvelles vues
- Ajouter des tests pour les nouvelles fonctionnalités
- Mettre à jour la documentation
- S'assurer que le code compile sans warnings

## 📄 License

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👥 Auteurs

- **Principal Team** - Développement initial

## 🙏 Remerciements

- Inspiration des techniques de visualisation de la psychologie positive
- Communauté SwiftUI pour les meilleures pratiques
- Designers pour les icônes SF Symbols d'Apple

## 📞 Support

Pour toute question ou problème :

- Ouvrir une issue sur GitHub
- Consulter la documentation dans l'application (Paramètres > Guide)
- Lire les conseils pour débutants intégrés

## 🔄 Changelog

### Version 1.0.0 (2025-11-17)

#### Ajouté
- 8 exercices de visualisation guidée
- Système de filtrage par catégorie et difficulté
- Lecteur d'exercices avec minuteur interactif
- Suivi de progression avec statistiques détaillées
- Historique des sessions avec évaluations
- Paramètres personnalisables
- Guide de visualisation intégré
- Conseils pour débutants
- Persistance locale des données

#### Fonctionnalités Principales
- Interface SwiftUI native
- Navigation par onglets
- Cartes d'exercices informatives
- Cercle de progression animé
- Système de notation par étoiles
- Calcul automatique des séries
- Thème violet et bleu apaisant

---

**Note** : Cette application est conçue pour l'éducation et le bien-être personnel. Elle ne remplace pas les conseils médicaux professionnels.

## 🧘‍♀️ À Propos de la Visualisation

La visualisation mentale est une technique puissante utilisée par les athlètes, les artistes et les professionnels pour :

- **Réduire le stress** et l'anxiété
- **Améliorer les performances** dans tous les domaines
- **Augmenter la confiance** en soi
- **Favoriser la guérison** et le bien-être
- **Atteindre les objectifs** plus facilement
- **Stimuler la créativité** et l'innovation

Cette application vous guide pas à pas dans l'apprentissage de ces techniques pour que vous puissiez les intégrer dans votre vie quotidienne.

---

**Commencez votre voyage de visualisation dès aujourd'hui ! 🌟**
