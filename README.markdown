# Système Expert d'Enquête Policière

Ce projet est une application web qui combine un backend Prolog et un frontend React pour analyser des enquêtes criminelles. Les utilisateurs peuvent sélectionner un type de crime (Assassinat, Vol, Escroquerie) via une interface web, et l'application affiche les résultats pour chaque suspect, incluant leur verdict (Coupable ou Innocent) et les preuves associées. Les noms des suspects et des crimes commencent par une majuscule, et les suspects sont affichés avec des icônes spécifiques au genre (👨 pour les hommes, 👩 pour les femmes).

## Architecture

- **Backend** : Implémenté en Prolog avec SWI-Prolog, utilisant le module HTTP pour exposer une API REST.
  - `enquete.pl` : Contient la base de connaissances (faits et règles) pour les crimes, suspects, et logique de décision.
  - `serveur.pl` : Configure un serveur HTTP sur `http://localhost:8010` avec deux endpoints :
    - `GET /crimes` : Liste les types de crimes disponibles.
    - `GET /decision?crime=<crime>` : Retourne les résultats pour un crime donné, incluant le verdict, les preuves, et le genre de chaque suspect.
- **Frontend** : Application React construite avec Vite, utilisant `react-router-dom` pour la navigation et `axios` pour les appels API.
  - Pages : Page d'accueil (`Home.jsx`) pour sélectionner un crime, page des résultats (`Results.jsx`) pour afficher les suspects et leurs preuves.
  - Styles : CSS personnalisé avec un design moderne et responsive, incluant des animations et des icônes.
- **Communication** : Le frontend communique avec le backend via un proxy Vite (`/api/*` → `http://localhost:8010/*`), avec gestion des erreurs CORS.

## Fonctionnalités

- **Sélection des crimes** : Menu déroulant avec les types de crimes (Assassinat, Vol, Escroquerie) commençant par une majuscule.
- **Résultats d'enquête** :
  - Affiche chaque suspect avec leur nom en majuscule (par exemple, John, Mary).
  - Utilise des icônes spécifiques au genre : 👨 pour les hommes (John, Bruno), 👩 pour les femmes (Mary, Alice, Sophie).
  - Montre le verdict (Coupable ou Innocent) et les preuves associées sous forme de liste.
- **Gestion des erreurs** : Affiche des messages d'erreur si le serveur backend est inaccessible ou si aucun crime n'est sélectionné.
- **Responsive** : Interface adaptée aux écrans mobiles et desktops.

## Prérequis

- **Backend** :
  - SWI-Prolog (version 8.2.0 ou supérieure recommandée pour une compatibilité optimale avec `http_cors`).
  - Vérifiez l'installation avec : `swipl --version`.
- **Frontend** :
  - Node.js (version 16 ou supérieure).
  - npm (inclus avec Node.js).
- **Navigateur** : Chrome, Firefox, ou tout autre navigateur moderne.

## Structure du Projet

```
PrologReact/
├── backend/
│   ├── enquete.pl      # Base de connaissances Prolog (crimes, suspects, règles)
│   └── serveur.pl      # Serveur HTTP Prolog avec API REST
├── enquete-frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Home.jsx     # Page d'accueil avec menu déroulant
│   │   │   └── Results.jsx  # Page des résultats avec suspects et preuves
│   │   ├── App.jsx          # Configuration des routes
│   │   ├── App.css          # Styles principaux
│   │   ├── index.css        # Styles globaux
│   │   └── main.jsx         # Point d'entrée React
│   ├── vite.config.js       # Configuration Vite avec proxy
│   ├── package.json         # Dépendances npm
│   └── public/              # Fichiers statiques
└── README.md                # Ce fichier
```

## Installation

### 1. Backend (Prolog)
1. **Installer SWI-Prolog** :
   - Téléchargez et installez SWI-Prolog depuis [swi-prolog.org](https://www.swi-prolog.org/download/stable).
   - Ajoutez SWI-Prolog à votre PATH système pour exécuter `swipl` depuis le terminal.

2. **Configurer le backend** :
   - Placez `enquete.pl` et `serveur.pl` dans le dossier `backend/`.
   - (Optionnel) Ajoutez un fait pour `eyewitness_identification/2` dans `enquete.pl` pour des résultats complets pour `Assassinat` :
     ```prolog
     eyewitness_identification('Mary', 'Assassinat').
     ```

### 2. Frontend (React)
1. **Installer Node.js** :
   - Téléchargez et installez Node.js depuis [nodejs.org](https://nodejs.org).
   - Vérifiez l'installation avec : `node --version` et `npm --version`.

2. **Configurer le frontend** :
   - Naviguez vers le dossier `enquete-frontend/` :
     ```bash
     cd enquete-frontend
     ```
   - Installez les dépendances :
     ```bash
     npm install
     ```

## Exécution

1. **Lancer le backend** :
   - Naviguez vers le dossier `backend/` :
     ```bash
     cd backend
     ```
   - Lancez le serveur Prolog :
     ```bash
     swipl -s serveur.pl -g server
     ```
   - Vérifiez que le serveur fonctionne :
     - Ouvrez `http://localhost:8010/crimes` dans un navigateur. Vous devriez voir :
       ```json
       {"crimes":["Assassinat","Vol","Escroquerie"]}
       ```
     - Testez `http://localhost:8010/decision?crime=Vol` pour voir les résultats des suspects.

2. **Lancer le frontend** :
   - Naviguez vers le dossier `enquete-frontend/` :
     ```bash
     cd enquete-frontend
     ```
   - Lancez le serveur de développement :
     ```bash
     npm run dev
     ```
   - Ouvrez `http://localhost:3000` dans un navigateur.

## Utilisation

1. **Page d'accueil (`http://localhost:3000`)** :
   - Sélectionnez un crime dans le menu déroulant (par exemple, `Vol`).
   - Cliquez sur "Analyser l'Enquête" pour naviguer vers la page des résultats.

2. **Page des résultats (`/results?crime=<crime>`)** :
   - Affiche la liste des suspects (par exemple, 👨 John, 👩 Mary) avec leur verdict et les preuves.
   - Les noms des suspects et des crimes commencent par une majuscule.
   - Les icônes reflètent le genre : 👨 pour les hommes, 👩 pour les femmes.
   - Cliquez sur "Nouvelle Enquête" pour revenir à la page d'accueil.

## Dépannage

- **Problèmes CORS** :
  - Si des erreurs CORS apparaissent dans la console du navigateur (par exemple, `Access to XMLHttpRequest... blocked by CORS policy`), vérifiez que `serveur.pl` inclut `:- cors_enable.` et que le serveur Prolog est redémarré.
  - Testez les endpoints directement (`http://localhost:8010/crimes` ou `http://localhost:8010/decision?crime=Vol`) avec Postman ou un navigateur.

- **Menu déroulant vide** :
  - Vérifiez que le serveur Prolog est en cours d'exécution et que `http://localhost:8010/crimes` renvoie les crimes.
  - Consultez la console du navigateur (F12 → Console) pour voir les logs `Crimes received`.

- **Résultats vides** :
  - Assurez-vous que le crime est correctement passé dans l'URL (par exemple, `/results?crime=Vol`).
  - Vérifiez les logs dans `Results.jsx` (`Results received`) pour confirmer que les données sont reçues.
  - Pour `Assassinat`, ajoutez le fait `eyewitness_identification('Mary', 'Assassinat').` dans `enquete.pl`.

- **Icônes de genre incorrectes** :
  - Vérifiez que `enquete.pl` inclut les faits `gender/2` pour chaque suspect.
  - Assurez-vous que `serveur.pl` inclut `gender: Gender` dans la réponse JSON de `/decision`.

- **Noms sans majuscule** :
  - Confirmez que `enquete.pl` utilise des noms capitalisés (par exemple, `'John'`, `'Assassinat'`).
  - Redémarrez le serveur Prolog après toute modification.

- **Erreurs React Router** :
  - Les avertissements sur `v7_startTransition` et `v7_relativeSplatPath` sont supprimés via `future` dans `main.jsx`. Si des erreurs persistent, mettez à jour `react-router-dom` :
    ```bash
    npm install react-router-dom@latest
    ```

## Dépendances

### Backend
- SWI-Prolog avec les modules :
  - `library(http/http_server)`
  - `library(http/http_dispatch)`
  - `library(http/http_parameters)`
  - `library(http/http_json)`
  - `library(http/http_cors)`

### Frontend
Fichier `package.json` typique :
```json
{
  "name": "enquete-frontend",
  "private": true,
  "version": "0.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "axios": "^1.7.7",
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "react-router-dom": "^6.26.1"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.3.1",
    "vite": "^5.4.8"
  }
}
```

## Améliorations Futures

- Ajouter un formulaire pour saisir dynamiquement des faits (par exemple, `eyewitness_identification`) via le frontend.
- Améliorer le style des icônes avec des images SVG ou des bibliothèques comme FontAwesome.
- Ajouter des filtres pour trier les suspects (par exemple, afficher uniquement les coupables).
- Supporter plusieurs langues pour l'interface utilisateur.

## Crédits

Développé avec SWI-Prolog pour le backend logique et React/Vite pour le frontend interactif. Les icônes de genre utilisent des emojis standards (👨, 👩).