# 🌊 Kayak Maurice - Site de Location de Kayaks Transparents

Site web moderne et responsive pour la location de kayaks et paddles transparents à l'île Maurice.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## 📋 Description

Site web professionnel conçu pour une entreprise de location de kayaks et paddles transparents basée à l'île Maurice. Le site présente trois produits principaux :

- 🛶 **Kayak 1 Place Transparent** - Idéal pour l'exploration en solo
- 🚣 **Kayak 2 Places Transparent** - Parfait pour partager l'expérience
- 🏄 **Paddle Transparent** - Pour marcher sur l'eau et observer les fonds marins

## ✨ Fonctionnalités

- **Design Moderne et Attractif**
  - Interface utilisateur clean et professionnelle
  - Animations fluides et transitions douces
  - Effets de parallaxe et scroll animé

- **Responsive Design**
  - Adaptation automatique à tous les écrans (mobile, tablette, desktop)
  - Menu mobile optimisé
  - Grilles flexibles et images adaptatives

- **Sections Complètes**
  - Hero section avec call-to-action
  - Présentation détaillée des produits
  - Section "À Propos" avec avantages
  - Formulaire de contact fonctionnel
  - Footer avec liens et réseaux sociaux

- **Interactivité**
  - Navigation smooth scroll
  - Modal de réservation
  - Validation de formulaire en temps réel
  - Notifications de confirmation
  - Animations au scroll

- **Optimisations**
  - Code propre et bien structuré
  - Performance optimisée
  - SEO-friendly
  - Accessibilité améliorée

## 🚀 Installation et Utilisation

### Prérequis

Aucun prérequis spécifique ! Le site utilise uniquement du HTML, CSS et JavaScript vanilla (pas de framework requis).

### Installation

1. **Cloner le repository**
```bash
git clone <repository-url>
cd Principal
```

2. **Ouvrir le site**

Ouvrez simplement le fichier `index.html` dans votre navigateur web préféré :

- Double-cliquez sur `index.html`, ou
- Clic droit → Ouvrir avec → Navigateur, ou
- Utilisez un serveur local (recommandé pour le développement)

### Utiliser un serveur local (recommandé)

#### Option 1 : Python
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000
```

#### Option 2 : Node.js (avec http-server)
```bash
npx http-server -p 8000
```

#### Option 3 : PHP
```bash
php -S localhost:8000
```

Ensuite, ouvrez votre navigateur à l'adresse : `http://localhost:8000`

## 📁 Structure du Projet

```
Principal/
├── index.html          # Page principale du site
├── styles.css          # Fichier de styles CSS
├── script.js           # Fichier JavaScript pour l'interactivité
├── README.md           # Ce fichier
└── CLAUDE.md           # Guide pour les assistants IA
```

## 🎨 Personnalisation

### Couleurs

Les couleurs principales sont définies dans `styles.css` avec des variables CSS :

```css
:root {
    --primary-color: #00b4d8;    /* Bleu principal */
    --secondary-color: #0077b6;   /* Bleu secondaire */
    --accent-color: #90e0ef;      /* Bleu accent */
    --dark-color: #023e8a;        /* Bleu foncé */
    --light-color: #caf0f8;       /* Bleu clair */
}
```

Modifiez ces valeurs pour changer le thème de couleur du site.

### Contenu

#### Modifier les informations de contact

Dans `index.html`, recherchez la section `<!-- Contact Section -->` et modifiez :

```html
<p>+230 XXX XXXX</p>              <!-- Numéro de téléphone -->
<p>contact@kayakmaurice.mu</p>    <!-- Email -->
```

#### Ajouter des images

Remplacez le placeholder dans la section "À Propos" :

```html
<div class="image-placeholder">
    <!-- Remplacer par : <img src="votre-image.jpg" alt="Description"> -->
</div>
```

#### Modifier les produits

Dans `index.html`, section `<!-- Products Section -->`, vous pouvez :
- Modifier les descriptions
- Ajouter/supprimer des caractéristiques
- Changer les icônes

### Polices

Le site utilise Google Fonts (Poppins). Pour changer :

```html
<!-- Dans index.html, modifier cette ligne : -->
<link href="https://fonts.googleapis.com/css2?family=VotrePolice:wght@300;400;600;700&display=swap" rel="stylesheet">
```

## 🔧 Configuration du Formulaire de Contact

Actuellement, le formulaire affiche un message de confirmation sans envoyer les données. Pour le connecter à un backend :

### Option 1 : FormSpree (facile, gratuit)

```html
<form action="https://formspree.io/f/VOTRE_ID" method="POST">
    <!-- Vos champs de formulaire -->
</form>
```

### Option 2 : EmailJS (JavaScript)

```javascript
// Ajouter EmailJS dans script.js
emailjs.send("service_id", "template_id", formData)
    .then(() => showNotification('Message envoyé !', 'success'));
```

### Option 3 : Backend personnalisé

Modifiez la fonction de soumission dans `script.js` pour envoyer à votre API :

```javascript
fetch('/api/contact', {
    method: 'POST',
    body: JSON.stringify(formData),
    headers: { 'Content-Type': 'application/json' }
});
```

## 📱 Compatibilité

- ✅ Chrome (dernières versions)
- ✅ Firefox (dernières versions)
- ✅ Safari (dernières versions)
- ✅ Edge (dernières versions)
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

## 🎯 Fonctionnalités à Venir

- [ ] Intégration d'une galerie photo
- [ ] Système de réservation en ligne avec calendrier
- [ ] Paiement en ligne
- [ ] Multilingue (Français, Anglais)
- [ ] Blog/Actualités
- [ ] Témoignages clients
- [ ] Carte interactive des spots de location

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créer une branche (`git checkout -b feature/amelioration`)
3. Commit vos changements (`git commit -m 'Ajout d'une fonctionnalité'`)
4. Push vers la branche (`git push origin feature/amelioration`)
5. Ouvrir une Pull Request

## 📄 License

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Support

Pour toute question ou support :

- Email : contact@kayakmaurice.mu
- Site web : [À définir]

## 👨‍💻 Auteur

Créé avec passion pour Kayak Maurice 🌊

---

**Note** : Ce site est un projet de démonstration. Adaptez-le à vos besoins spécifiques avant de le mettre en production.

## 🔒 Sécurité

- Assurez-vous de valider toutes les entrées côté serveur
- Utilisez HTTPS en production
- Implémentez un système CAPTCHA pour le formulaire
- Gardez toutes les dépendances à jour

## 🚀 Déploiement

### GitHub Pages

1. Poussez le code sur GitHub
2. Allez dans Settings → Pages
3. Sélectionnez la branche principale
4. Le site sera accessible à `https://username.github.io/repository`

### Netlify

1. Créez un compte sur Netlify
2. Connectez votre repository GitHub
3. Déployez en un clic

### Vercel

1. Créez un compte sur Vercel
2. Importez le projet GitHub
3. Déployez automatiquement

---

**Fait avec ❤️ pour l'île Maurice**
