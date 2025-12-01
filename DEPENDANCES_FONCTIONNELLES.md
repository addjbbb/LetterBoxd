# Dépendances Fonctionnelles (DF)

**Tâche 1.4 - Phase 1 : Analyse et Conception**

---

## 📋 Définition

Une **dépendance fonctionnelle** X → Y signifie :
> "La valeur de X détermine **de manière unique** la valeur de Y"

---

## 🔍 Dépendances Fonctionnelles par Entité

### 1. FILM

**Relation** : `FILM(film_id, title, year, synopsis, url, poster_url, average_rating, review_count)`

**Dépendances Fonctionnelles** :
- `film_id` → `title, year, synopsis, url, poster_url, average_rating, review_count`
- `url` → `film_id, title, year, synopsis, poster_url, average_rating, review_count`

**Clés candidates** :
- `film_id` (clé primaire choisie)
- `url` (clé candidate alternative - UNIQUE)

**Justification** :
- Un `film_id` identifie **un seul** film
- Une `url` Letterboxd identifie **un seul** film
- Les autres attributs dépendent de l'identifiant du film

---

### 2. DIRECTOR

**Relation** : `DIRECTOR(director_id, name)`

**Dépendances Fonctionnelles** :
- `director_id` → `name`
- `name` → `director_id` (car name est UNIQUE)

**Clés candidates** :
- `director_id` (clé primaire choisie)
- `name` (clé candidate alternative - UNIQUE)

**Justification** :
- Un réalisateur a un nom unique dans la base
- Pas deux réalisateurs avec exactement le même nom

---

### 3. GENRE

**Relation** : `GENRE(genre_id, name)`

**Dépendances Fonctionnelles** :
- `genre_id` → `name`
- `name` → `genre_id` (car name est UNIQUE)

**Clés candidates** :
- `genre_id` (clé primaire choisie)
- `name` (clé candidate alternative - UNIQUE)

**Justification** :
- Un genre a un nom unique (Action, Drama, etc.)

---

### 4. ACTOR

**Relation** : `ACTOR(actor_id, name)`

**Dépendances Fonctionnelles** :
- `actor_id` → `name`

**Clés candidates** :
- `actor_id` (clé primaire)

**Justification** :
- Un acteur peut avoir le même nom qu'un autre (homonymes possibles)
- Donc `name` n'est pas UNIQUE

---

### 5. USER

**Relation** : `USER(user_id, username, email, password_hash, created_at, bio)`

**Dépendances Fonctionnelles** :
- `user_id` → `username, email, password_hash, created_at, bio`
- `username` → `user_id, email, password_hash, created_at, bio`
- `email` → `user_id, username, password_hash, created_at, bio`

**Clés candidates** :
- `user_id` (clé primaire choisie)
- `username` (clé candidate - UNIQUE)
- `email` (clé candidate - UNIQUE)

**Justification** :
- Un utilisateur a un `username` unique
- Un utilisateur a un `email` unique
- Chacun peut servir d'identifiant unique

---

### 6. RATING

**Relation** : `RATING(rating_id, user_id, film_id, score, rated_at)`

**Dépendances Fonctionnelles** :
- `rating_id` → `user_id, film_id, score, rated_at`
- `(user_id, film_id)` → `rating_id, score, rated_at`

**Clés candidates** :
- `rating_id` (clé primaire choisie)
- `(user_id, film_id)` (clé candidate composite - UNIQUE)

**Justification** :
- Un utilisateur ne peut noter qu'**une seule fois** un film donné
- La combinaison `(user_id, film_id)` est unique
- `rating_id` est une clé surrogate pour simplifier les références

---

### 7. REVIEW

**Relation** : `REVIEW(review_id, user_id, film_id, content, created_at, updated_at, likes_count)`

**Dépendances Fonctionnelles** :
- `review_id` → `user_id, film_id, content, created_at, updated_at, likes_count`

**Clés candidates** :
- `review_id` (clé primaire)

**Justification** :
- Un utilisateur peut écrire **plusieurs critiques** pour un film (éditions, versions différentes)
- Donc `(user_id, film_id)` n'est **pas** unique
- `review_id` est la seule clé

**Note** : Dans une version simplifiée, on pourrait limiter à une seule critique par utilisateur/film.

---

### 8. MOVIE_LIST

**Relation** : `MOVIE_LIST(list_id, user_id, name, description, created_at, is_public)`

**Dépendances Fonctionnelles** :
- `list_id` → `user_id, name, description, created_at, is_public`

**Clés candidates** :
- `list_id` (clé primaire)

**Justification** :
- Un utilisateur peut créer plusieurs listes avec le **même nom**
- Donc `(user_id, name)` n'est pas nécessairement unique
- `list_id` est la clé unique

---

## 🔗 Dépendances Fonctionnelles des Tables de Liaison

### 9. FILM_DIRECTOR

**Relation** : `FILM_DIRECTOR(film_id, director_id)`

**Dépendances Fonctionnelles** :
- Aucune DF non-triviale

**Clés candidates** :
- `(film_id, director_id)` (clé primaire composite)

**Justification** :
- Une paire (film, réalisateur) est unique
- Un film peut avoir plusieurs réalisateurs
- Un réalisateur peut avoir réalisé plusieurs films

---

### 10. FILM_GENRE

**Relation** : `FILM_GENRE(film_id, genre_id)`

**Dépendances Fonctionnelles** :
- Aucune DF non-triviale

**Clés candidates** :
- `(film_id, genre_id)` (clé primaire composite)

**Justification** :
- Une paire (film, genre) est unique
- Un film peut appartenir à plusieurs genres
- Un genre contient plusieurs films

---

### 11. FILM_ACTOR

**Relation** : `FILM_ACTOR(film_id, actor_id, role, order)`

**Dépendances Fonctionnelles** :
- `(film_id, actor_id)` → `role, order`

**Clés candidates** :
- `(film_id, actor_id)` (clé primaire composite)

**Justification** :
- Un acteur ne joue qu'**une seule fois** dans un film donné
- `role` et `order` dépendent de la paire (film, acteur)

---

### 12. LIST_FILM

**Relation** : `LIST_FILM(list_id, film_id, position, added_at)`

**Dépendances Fonctionnelles** :
- `(list_id, film_id)` → `position, added_at`

**Clés candidates** :
- `(list_id, film_id)` (clé primaire composite)

**Justification** :
- Un film ne peut apparaître qu'**une seule fois** dans une liste donnée
- `position` et `added_at` dépendent de la paire (liste, film)

---

## 📊 Tableau récapitulatif des Clés

| Entité / Relation | Clé Primaire (PK) | Clés Candidates | Clés Étrangères (FK) |
|-------------------|-------------------|-----------------|----------------------|
| **FILM** | `film_id` | `url` | - |
| **DIRECTOR** | `director_id` | `name` | - |
| **GENRE** | `genre_id` | `name` | - |
| **ACTOR** | `actor_id` | - | - |
| **USER** | `user_id` | `username`, `email` | - |
| **RATING** | `rating_id` | `(user_id, film_id)` | `user_id`, `film_id` |
| **REVIEW** | `review_id` | - | `user_id`, `film_id` |
| **MOVIE_LIST** | `list_id` | - | `user_id` |
| **FILM_DIRECTOR** | `(film_id, director_id)` | - | `film_id`, `director_id` |
| **FILM_GENRE** | `(film_id, genre_id)` | - | `film_id`, `genre_id` |
| **FILM_ACTOR** | `(film_id, actor_id)` | - | `film_id`, `actor_id` |
| **LIST_FILM** | `(list_id, film_id)` | - | `list_id`, `film_id` |

---

## ✅ Vérification des DF

### Propriétés vérifiées :

**1. Chaque relation a une clé primaire** ✅
- Toutes les entités ont un identifiant unique
- Les tables de liaison ont des clés composites

**2. Les DF sont complètes** ✅
- Tous les attributs non-clés dépendent de la clé primaire
- Pas d'attributs "orphelins"

**3. Pas de DF partielles** ✅
- Dans les clés composites, tous les attributs non-clés dépendent de **toute la clé**, pas d'une partie seulement

**4. Pas de DF transitives** ✅
- Aucun attribut non-clé ne dépend d'un autre attribut non-clé
- Exemple vérifié : Dans FILM, `average_rating` dépend directement de `film_id`, pas d'un autre attribut

---

## 🎯 Implications pour la Normalisation

### Forme Normale actuelle : **3NF / BCNF**

**Vérification 1NF** ✅ :
- Tous les attributs sont **atomiques** (pas de listes, pas de groupes)
- Les colonnes `directors`, `genres`, `cast` du dataset ont été **décomposées** en tables séparées

**Vérification 2NF** ✅ :
- Pas de **dépendance partielle**
- Dans les tables avec clés composites (FILM_ACTOR, LIST_FILM), tous les attributs dépendent de **toute la clé**

**Vérification 3NF** ✅ :
- Pas de **dépendance transitive**
- Tous les attributs non-clés dépendent **directement** de la clé primaire

**Vérification BCNF** ✅ :
- Pour chaque DF X → Y, X est une **clé candidate**
- Pas de DF où le déterminant n'est pas une clé

---

## 🔍 Cas particuliers discutés

### Cas 1 : RATING - Pourquoi avoir rating_id ET (user_id, film_id) ?

**Décision** :
- `rating_id` : Clé primaire surrogate (simplification)
- `(user_id, film_id)` : Contrainte UNIQUE pour garantir "un utilisateur = une note par film"

**Avantage** :
- `rating_id` simplifie les références (clé simple vs composite)
- Contrainte UNIQUE assure l'intégrité métier

---

### Cas 2 : REVIEW - Plusieurs critiques par utilisateur/film ?

**Décision** :
- Autoriser plusieurs critiques par utilisateur/film
- Cas d'usage : éditions, versions différentes, critiques mises à jour

**Alternative simplifiée** :
- Si on voulait limiter à une seule critique : ajouter UNIQUE(user_id, film_id)

---

### Cas 3 : Attributs calculés (average_rating, review_count)

**Décision** :
- Garder ces attributs pour **performance**
- Ce sont des **DF dérivées** : calculées à partir d'autres tables
- Seront maintenues par **TRIGGERS** PostgreSQL

**Justification** :
- Éviter de recalculer la moyenne à chaque requête
- Dénormalisation contrôlée et documentée
- Toujours synchronisées via triggers

---

## 📝 Prochaine étape

✅ **Tâche 1.5 : Normalisation complète (1NF → 2NF → 3NF → BCNF)**

---

**Créé par** : Personne A (Expert BDD & Backend)
**Date** : 2025-12-01
**Version** : 1.0
