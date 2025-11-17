# Guide de Configuration du Projet Xcode

Ce document détaille les étapes pour créer un nouveau projet Xcode et importer les fichiers sources de l'application Visualization.

## Étape 1 : Créer un Nouveau Projet Xcode

1. **Lancer Xcode**
   - Ouvrir Xcode 15.0 ou supérieur
   - Si Xcode affiche un projet récent, fermer la fenêtre

2. **Créer un Nouveau Projet**
   - Cliquer sur `File` → `New` → `Project...`
   - Ou utiliser le raccourci `⇧⌘N` (Shift + Command + N)

3. **Choisir le Template**
   - Dans la section `iOS`, sélectionner `App`
   - Cliquer sur `Next`

4. **Configurer le Projet**

   Remplir les champs suivants :

   - **Product Name** : `VisualizationApp`
   - **Team** : Sélectionner votre équipe de développement Apple
     - Si vous n'avez pas d'équipe, vous pouvez utiliser un compte Apple gratuit
   - **Organization Identifier** : `com.yourcompany` (remplacer par votre identifiant)
     - Exemple : `com.principal` ou `com.yourdomain`
   - **Bundle Identifier** : (Généré automatiquement) `com.yourcompany.VisualizationApp`
   - **Interface** : Sélectionner `SwiftUI` ⚠️ IMPORTANT
   - **Language** : Sélectionner `Swift` ⚠️ IMPORTANT
   - **Storage** : Sélectionner `None`
   - **Include Tests** : Cocher (optionnel mais recommandé)

   Cliquer sur `Next`

5. **Choisir l'Emplacement**
   - Naviguer vers un dossier de votre choix (PAS le dossier Principal actuel)
   - **Décocher** "Create Git repository on my Mac" (nous utilisons déjà Git)
   - Cliquer sur `Create`

## Étape 2 : Structurer le Projet

1. **Créer les Groupes (Dossiers)**

   Dans le navigateur de projet Xcode (panneau gauche) :

   - Clic droit sur le dossier `VisualizationApp` (celui avec l'icône jaune)
   - Sélectionner `New Group`
   - Créer deux groupes :
     - `Models`
     - `Views`

2. **Supprimer le ContentView par Défaut**
   - Sélectionner `ContentView.swift` (celui créé par Xcode)
   - Appuyer sur `Delete` ou clic droit → `Delete`
   - Choisir `Move to Trash`

## Étape 3 : Importer les Fichiers Sources

### Méthode 1 : Glisser-Déposer (Recommandée)

1. **Ouvrir le Finder**
   - Naviguer vers le dossier `Principal/VisualizationApp/VisualizationApp/`

2. **Importer les Fichiers**

   **Pour les Models :**
   - Sélectionner les fichiers dans `Models/` :
     - `VisualizationExercise.swift`
     - `UserProgress.swift`
   - Glisser-déposer dans le groupe `Models` de Xcode
   - Dans la boîte de dialogue :
     - ✅ Cocher `Copy items if needed`
     - ✅ Cocher `Create groups`
     - ✅ S'assurer que la target `VisualizationApp` est cochée
     - Cliquer sur `Finish`

   **Pour les Views :**
   - Sélectionner tous les fichiers dans `Views/` :
     - `ContentView.swift`
     - `ExerciseListView.swift`
     - `ExerciseDetailView.swift`
     - `ExercisePlayerView.swift`
     - `ProgressView.swift`
     - `SettingsView.swift`
   - Glisser-déposer dans le groupe `Views` de Xcode
   - Mêmes options que ci-dessus

   **Pour le Fichier Principal :**
   - Sélectionner `VisualizationAppApp.swift`
   - Glisser-déposer à la racine du dossier `VisualizationApp` (au même niveau que les groupes)
   - Mêmes options que ci-dessus

3. **Remplacer Info.plist (Optionnel)**
   - Dans Xcode, trouver le fichier `Info.plist`
   - Le supprimer
   - Glisser-déposer le fichier `Info.plist` depuis `Principal/VisualizationApp/VisualizationApp/`

### Méthode 2 : Menu Add Files

1. Clic droit sur le groupe où vous voulez ajouter des fichiers
2. Sélectionner `Add Files to "VisualizationApp"...`
3. Naviguer vers les fichiers sources
4. Sélectionner les fichiers
5. Options :
   - ✅ Cocher `Copy items if needed`
   - ✅ Sélectionner `Create groups`
   - ✅ Cocher la target `VisualizationApp`
6. Cliquer sur `Add`

## Étape 4 : Vérifier la Structure

Votre navigateur de projet devrait ressembler à :

```
VisualizationApp
├── VisualizationApp
│   ├── VisualizationAppApp.swift
│   ├── Models
│   │   ├── VisualizationExercise.swift
│   │   └── UserProgress.swift
│   ├── Views
│   │   ├── ContentView.swift
│   │   ├── ExerciseListView.swift
│   │   ├── ExerciseDetailView.swift
│   │   ├── ExercisePlayerView.swift
│   │   ├── ProgressView.swift
│   │   └── SettingsView.swift
│   ├── Assets.xcassets
│   ├── Preview Content
│   └── Info.plist
└── VisualizationAppTests (si créé)
```

## Étape 5 : Configuration du Projet

### Configurer les Paramètres de Build

1. **Sélectionner le Projet**
   - Cliquer sur le projet (icône bleue) dans le navigateur

2. **Target Settings**
   - Sélectionner la target `VisualizationApp`

3. **General Tab**
   - **Display Name** : `Visualisation`
   - **Bundle Identifier** : Vérifier que c'est correct
   - **Version** : `1.0.0`
   - **Build** : `1`
   - **Deployment Info** :
     - iOS `17.0` (ou votre version minimale)
     - iPhone et iPad (ou juste iPhone)
     - Orientation : Portrait, Landscape Left, Landscape Right

4. **Signing & Capabilities**
   - Team : Sélectionner votre équipe
   - Signing Certificate : Automatic
   - Si vous voulez les notifications :
     - Cliquer sur `+ Capability`
     - Ajouter `Push Notifications`

### Configurer Info.plist

Si vous n'avez pas importé le fichier Info.plist fourni :

1. Sélectionner `Info.plist` dans le navigateur
2. Ajouter les clés suivantes :
   - `NSUserNotificationsUsageDescription`
     - Type : String
     - Value : "Nous utilisons les notifications pour vous rappeler de pratiquer la visualisation quotidiennement."
   - `UIBackgroundModes`
     - Type : Array
     - Ajouter un item : `audio`

## Étape 6 : Résoudre les Erreurs Potentielles

### Si Xcode affiche des erreurs :

1. **Clean Build Folder**
   - `Product` → `Clean Build Folder` (`⇧⌘K`)

2. **Rebuild**
   - `Product` → `Build` (`⌘B`)

3. **Vérifier les Imports**
   - Tous les fichiers doivent importer SwiftUI
   - ExercisePlayerView doit importer AVFoundation

4. **Vérifier les Targets**
   - Sélectionner chaque fichier Swift
   - Dans l'inspecteur de fichiers (panneau droit)
   - S'assurer que la target `VisualizationApp` est cochée

## Étape 7 : Lancer l'Application

1. **Sélectionner un Simulateur**
   - Dans la barre d'outils Xcode, cliquer sur le menu déroulant des devices
   - Sélectionner un simulateur iOS (recommandé : iPhone 15 Pro)

2. **Build et Run**
   - Cliquer sur le bouton Play (▶️)
   - Ou appuyer sur `⌘R`

3. **Première Compilation**
   - La première fois peut prendre 1-2 minutes
   - Le simulateur va se lancer et afficher l'application

## Étape 8 : Tester l'Application

Une fois lancée, vous devriez voir :

1. **Onglet Exercices** (par défaut)
   - Liste de 8 exercices
   - Barre de recherche
   - Filtres par catégorie et difficulté

2. **Onglet Progrès**
   - Statistiques à zéro au début
   - Message "Commencez votre voyage"

3. **Onglet Paramètres**
   - Options de configuration
   - Guide et conseils

### Test d'un Exercice Complet

1. Aller dans l'onglet Exercices
2. Sélectionner "La Plage Tranquille" (premier exercice)
3. Lire la description et les instructions
4. Appuyer sur "Commencer l'exercice"
5. Tester les contrôles :
   - Play/Pause
   - Navigation des étapes
6. Attendre la fin ou laisser le timer se terminer
7. Noter l'exercice (étoiles)
8. Vérifier que les statistiques sont mises à jour dans l'onglet Progrès

## Dépannage

### Problème : "No such module 'SwiftUI'"
**Solution** : Vérifier que le Deployment Target est iOS 13.0 ou supérieur

### Problème : "Cannot find type 'VisualizationExercise'"
**Solution** : Vérifier que tous les fichiers sont ajoutés à la target

### Problème : Le simulateur ne se lance pas
**Solution** :
- Redémarrer Xcode
- `Xcode` → `Preferences` → `Locations` → Vérifier Command Line Tools
- Essayer un autre simulateur

### Problème : Erreurs de compilation dans ExercisePlayerView
**Solution** : Vérifier que `import AVFoundation` est présent

### Problème : Les couleurs ou la mise en page semblent incorrectes
**Solution** : Vérifier que le mode d'interface est bien SwiftUI (pas UIKit)

## Ressources Supplémentaires

- [Documentation SwiftUI](https://developer.apple.com/documentation/swiftui/)
- [Guide iOS Development](https://developer.apple.com/ios/)
- [Xcode Help](https://developer.apple.com/documentation/xcode)

## Prochaines Étapes

Une fois le projet configuré et fonctionnel :

1. ✅ Lire le fichier `README.md` pour comprendre l'architecture
2. ✅ Consulter `CLAUDE.md` pour les conventions de code
3. ✅ Explorer le code source pour comprendre l'implémentation
4. ✅ Tester toutes les fonctionnalités
5. ✅ Commencer à ajouter vos propres fonctionnalités !

## Support

Si vous rencontrez des problèmes :

1. Vérifier que vous avez suivi toutes les étapes
2. Consulter la section Dépannage
3. Vérifier les erreurs de compilation dans le navigateur Issues (⚠️)
4. Ouvrir une issue sur GitHub avec :
   - Version de Xcode
   - Version de macOS
   - Capture d'écran de l'erreur
   - Étape où le problème est survenu

---

**Bonne configuration ! Une fois le projet prêt, vous pourrez commencer à explorer et améliorer l'application. 🚀**
