# cuadrado_jonathan_movie_explorer

Movie Explorer - Flutter app utilisant l'API TMDB.

---

## Description

Movie Explorer est une application Flutter éducative qui permet de :

- Afficher une liste de films (grille 3 colonnes)  
- Rechercher des films
- Afficher les détails d’un film 
- Le tout avec un thème sombre

---

## Fonctionnalités

- Grille de films avec posters arrondis  
- Barre de recherche fonctionnelle  
- Page détail avec : 
  - Background image  
  - Titre en gras  
  - Année + durée + tag adulte  
  - Genres  
  - Description  
- Bouton “Voir plus” pour charger davantage de films (disponible uniquement sur la liste principale)  
- Transition Slide entre la grille et le détail  

---

## Installation

1. Clonez le dépôt :

```
git clone https://github.com/JoCuadrado/cuadrado_jonathan_movie_explorer.git
```

2. Entrez dans le projet :

```
cd cuadrado_jonathan_movie_explorer
```

3. Installez les dépendances :

```
flutter pub get
```

4. Créez un fichier `.env` à la racine du projet avec votre clé TMDB (voir Configuration ci-dessous)

5. Lancez l'application :

```
flutter run
```

---

## Configuration de l'API

Ce projet utilise l'API [The Movie Database (TMDB)](https://www.themoviedb.org/) pour récupérer les films.  
Pour que l'application fonctionne, vous devez créer un fichier `.env` à la racine du projet avec votre clé API.

### Étapes

1. Créez un fichier `.env` à la racine du projet :

```
.cuadrado_jonathan_movie_explorer/
 ├─ lib/
 ├─ pubspec.yaml
 ├─ ...
 └─ .env   <-- créer ici
```

2. Dans `.env`, ajoutez votre clé API :

```
TMDB_API_KEY=VOTRE_CLE_API_ICI
```

> ⚠️ Sans ce fichier `.env`, l'application ne pourra pas récupérer les films depuis l'API TMDB.