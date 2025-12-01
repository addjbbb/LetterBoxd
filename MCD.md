# Modèle Conceptuel de Données (MCD)

**Tâche 1.3 - Phase 1 : Analyse et Conception**

---

## 🎯 Vue d'ensemble

Ce MCD modélise une plateforme type Letterboxd permettant de :
- Consulter des films et leurs informations
- Noter et critiquer des films
- Créer des listes personnalisées de films
- Gérer un compte utilisateur

---

## 📦 Entités principales

### 1. FILM
**Description** : Représente un film du catalogue

**Attributs** :
- `film_id` : Identifiant unique (PK)
- `title` : Titre du film (NOT NULL)
- `year` : Année de sortie
- `synopsis` : Synopsis/résumé du film
- `url` : URL Letterboxd (UNIQUE)
- `poster_url` : URL de l'affiche
- `average_rating` : Note moyenne calculée
- `review_count` : Nombre de critiques

**Contraintes** :
- `url` doit être UNIQUE
- `year` doit être entre 1800 et 2030

---

### 2. DIRECTOR
**Description** : Représente un réalisateur

**Attributs** :
- `director_id` : Identifiant unique (PK)
- `name` : Nom du réalisateur (NOT NULL, UNIQUE)

**Contraintes** :
- `name` doit être UNIQUE (pas de doublons)

---

### 3. GENRE
**Description** : Représente un genre de film

**Attributs** :
- `genre_id` : Identifiant unique (PK)
- `name` : Nom du genre (NOT NULL, UNIQUE)

**Contraintes** :
- `name` doit être UNIQUE

**Exemples** : Action, Drama, Comedy, Horror, Thriller, etc.

---

### 4. ACTOR
**Description** : Représente un acteur

**Attributs** :
- `actor_id` : Identifiant unique (PK)
- `name` : Nom de l'acteur (NOT NULL)

---

### 5. USER
**Description** : Représente un utilisateur de la plateforme

**Attributs** :
- `user_id` : Identifiant unique (PK)
- `username` : Nom d'utilisateur (NOT NULL, UNIQUE)
- `email` : Email (NOT NULL, UNIQUE)
- `password_hash` : Hash du mot de passe (NOT NULL)
- `created_at` : Date de création du compte
- `bio` : Biographie (optionnel)

**Contraintes** :
- `username` et `email` doivent être UNIQUE
- `password_hash` doit utiliser bcrypt ou similaire

---

### 6. RATING
**Description** : Représente la note d'un utilisateur pour un film

**Attributs** :
- `rating_id` : Identifiant unique (PK)
- `user_id` : Référence vers USER (FK)
- `film_id` : Référence vers FILM (FK)
- `score` : Note entre 0.5 et 5.0 (par pas de 0.5)
- `rated_at` : Date de la notation

**Contraintes** :
- Un utilisateur ne peut noter qu'**une seule fois** par film
- `score` doit être entre 0.5 et 5.0
- UNIQUE(user_id, film_id)

---

### 7. REVIEW
**Description** : Représente une critique d'un utilisateur sur un film

**Attributs** :
- `review_id` : Identifiant unique (PK)
- `user_id` : Référence vers USER (FK)
- `film_id` : Référence vers FILM (FK)
- `content` : Texte de la critique (NOT NULL)
- `created_at` : Date de création
- `updated_at` : Date de dernière modification
- `likes_count` : Nombre de likes (défaut: 0)

**Contraintes** :
- Un utilisateur peut avoir **plusieurs critiques** par film (mais généralement une seule)
- `content` ne doit pas être vide

---

### 8. MOVIE_LIST
**Description** : Représente une liste personnalisée de films créée par un utilisateur

**Attributs** :
- `list_id` : Identifiant unique (PK)
- `user_id` : Référence vers USER (FK)
- `name` : Nom de la liste (NOT NULL)
- `description` : Description de la liste
- `created_at` : Date de création
- `is_public` : Liste publique ou privée (défaut: true)

**Contraintes** :
- Un utilisateur peut créer plusieurs listes
- `name` ne doit pas être vide

---

## 🔗 Relations et Cardinalités

### Relations Many-to-Many (N:M)

#### 1. FILM ↔ DIRECTOR (via FILM_DIRECTOR)

**Cardinalités** :
- Un FILM peut avoir **plusieurs** DIRECTORS (0,N)
- Un DIRECTOR peut réaliser **plusieurs** FILMS (0,N)

**Table de liaison : FILM_DIRECTOR**
- `film_id` (FK vers FILM)
- `director_id` (FK vers DIRECTOR)
- PK composite : (film_id, director_id)

---

#### 2. FILM ↔ GENRE (via FILM_GENRE)

**Cardinalités** :
- Un FILM peut appartenir à **plusieurs** GENRES (0,N)
- Un GENRE peut contenir **plusieurs** FILMS (0,N)

**Table de liaison : FILM_GENRE**
- `film_id` (FK vers FILM)
- `genre_id` (FK vers GENRE)
- PK composite : (film_id, genre_id)

---

#### 3. FILM ↔ ACTOR (via FILM_ACTOR)

**Cardinalités** :
- Un FILM peut avoir **plusieurs** ACTORS (0,N)
- Un ACTOR peut jouer dans **plusieurs** FILMS (0,N)

**Table de liaison : FILM_ACTOR**
- `film_id` (FK vers FILM)
- `actor_id` (FK vers ACTOR)
- `role` : Nom du personnage (optionnel)
- `order` : Ordre dans le casting (optionnel)
- PK composite : (film_id, actor_id)

---

#### 4. MOVIE_LIST ↔ FILM (via LIST_FILM)

**Cardinalités** :
- Une MOVIE_LIST peut contenir **plusieurs** FILMS (0,N)
- Un FILM peut être dans **plusieurs** MOVIE_LISTS (0,N)

**Table de liaison : LIST_FILM**
- `list_id` (FK vers MOVIE_LIST)
- `film_id` (FK vers FILM)
- `position` : Position dans la liste (optionnel)
- `added_at` : Date d'ajout
- PK composite : (list_id, film_id)

---

### Relations One-to-Many (1:N)

#### 5. USER → RATING

**Cardinalités** :
- Un USER peut créer **plusieurs** RATINGS (0,N)
- Un RATING appartient à **un seul** USER (1,1)

**Relation** : `user_id` dans RATING (FK vers USER)

---

#### 6. FILM → RATING

**Cardinalités** :
- Un FILM peut avoir **plusieurs** RATINGS (0,N)
- Un RATING concerne **un seul** FILM (1,1)

**Relation** : `film_id` dans RATING (FK vers FILM)

---

#### 7. USER → REVIEW

**Cardinalités** :
- Un USER peut écrire **plusieurs** REVIEWS (0,N)
- Une REVIEW est écrite par **un seul** USER (1,1)

**Relation** : `user_id` dans REVIEW (FK vers USER)

---

#### 8. FILM → REVIEW

**Cardinalités** :
- Un FILM peut avoir **plusieurs** REVIEWS (0,N)
- Une REVIEW concerne **un seul** FILM (1,1)

**Relation** : `film_id` dans REVIEW (FK vers FILM)

---

#### 9. USER → MOVIE_LIST

**Cardinalités** :
- Un USER peut créer **plusieurs** MOVIE_LISTS (0,N)
- Une MOVIE_LIST appartient à **un seul** USER (1,1)

**Relation** : `user_id` dans MOVIE_LIST (FK vers USER)

---

## 📊 Diagramme ER (Notation textuelle)

```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│  DIRECTOR   │─────────│FILM_DIRECTOR │─────────│    FILM     │
│             │  (0,N)  │              │  (0,N)  │             │
│ director_id │         │ film_id      │         │  film_id    │
│ name        │         │ director_id  │         │  title      │
└─────────────┘         └──────────────┘         │  year       │
                                                 │  synopsis   │
┌─────────────┐         ┌──────────────┐         │  url        │
│   GENRE     │─────────│  FILM_GENRE  │─────────│  poster_url │
│             │  (0,N)  │              │  (0,N)  └─────────────┘
│  genre_id   │         │  film_id     │                │
│  name       │         │  genre_id    │                │
└─────────────┘         └──────────────┘                │
                                                         │
┌─────────────┐         ┌──────────────┐                │
│   ACTOR     │─────────│  FILM_ACTOR  │────────────────┘
│             │  (0,N)  │              │  (0,N)
│  actor_id   │         │  film_id     │
│  name       │         │  actor_id    │
└─────────────┘         │  role        │
                        │  order       │
                        └──────────────┘

┌─────────────┐
│    USER     │
│             │
│  user_id    │───────┐
│  username   │       │
│  email      │       │
│  password   │       │
│  created_at │       │
│  bio        │       │
└─────────────┘       │
       │              │
       │ (1,N)        │ (1,N)
       │              │
       ▼              ▼
┌─────────────┐  ┌─────────────┐      ┌──────────────┐
│   RATING    │  │   REVIEW    │      │  MOVIE_LIST  │
│             │  │             │      │              │
│  rating_id  │  │  review_id  │      │   list_id    │
│  user_id    │  │  user_id    │◄─────│   user_id    │
│  film_id    │  │  film_id    │(1,N) │   name       │
│  score      │  │  content    │      │   description│
│  rated_at   │  │  created_at │      │   created_at │
└─────────────┘  │  updated_at │      │   is_public  │
       │         │  likes_count│      └──────────────┘
       │         └─────────────┘             │
       │                │                    │
       │ (N,1)          │ (N,1)              │ (1,N)
       │                │                    │
       └────────────────┴────────────────────┼───► FILM
                                             │
                                             │
                        ┌──────────────┐     │
                        │  LIST_FILM   │─────┘
                        │              │ (0,N)
                        │  list_id     │
                        │  film_id     │
                        │  position    │
                        │  added_at    │
                        └──────────────┘
```

---

## 🎯 Justifications des choix de modélisation

### 1. Séparation RATING et REVIEW
**Pourquoi ?**
- Un utilisateur peut noter un film **sans** écrire de critique
- Un utilisateur peut écrire une critique **avec ou sans** note
- Flexibilité et normalisation

### 2. Tables de liaison pour Many-to-Many
**Pourquoi ?**
- Éviter la redondance de données
- Respecter la 3NF/BCNF
- Faciliter les requêtes de recherche (par réalisateur, genre, acteur)

### 3. Attributs calculés (average_rating, review_count)
**Pourquoi ?**
- Performance : éviter de recalculer à chaque requête
- Seront mis à jour via TRIGGERS PostgreSQL
- Dénormalisation contrôlée pour optimisation

### 4. MOVIE_LIST séparée de FILM
**Pourquoi ?**
- Un utilisateur peut créer plusieurs listes
- Une liste peut contenir plusieurs films
- Relation N:M nécessite une table de liaison

### 5. Champs temporels (created_at, updated_at)
**Pourquoi ?**
- Traçabilité
- Possibilité de trier par date
- Audit et statistiques

---

## ✅ Conformité aux exigences

### Fonctionnalités couvertes par le MCD :

✅ **Consulter les films** : Entité FILM + relations DIRECTOR, GENRE, ACTOR
✅ **Noter un film** : Entité RATING
✅ **Écrire une critique** : Entité REVIEW
✅ **Créer des listes** : Entités MOVIE_LIST + LIST_FILM
✅ **Gérer un compte** : Entité USER
✅ **Recherche par genre/réalisateur/acteur** : Relations N:M
✅ **Statistiques** : Champs calculés + timestamps

---

## 📝 Prochaines étapes

1. ✅ **Définir les Dépendances Fonctionnelles** (Tâche 1.4)
2. ✅ **Normaliser en BCNF** (Tâche 1.5)
3. ✅ **Transformer en Modèle Relationnel** (Tâche 1.6)
4. ✅ **Créer les scripts SQL** (Phase 2)

---

**Créé par** : Personne A (Expert BDD & Backend)
**Date** : 2025-12-01
**Version** : 1.0
