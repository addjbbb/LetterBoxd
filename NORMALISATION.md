# Normalisation de la Base de Données

**Tâche 1.5 - Phase 1 : Analyse et Conception**

---

## 🎯 Objectif

Transformer le dataset brut en un schéma relationnel respectant la **Forme Normale de Boyce-Codd (BCNF)** pour :
- Éliminer la redondance
- Garantir l'intégrité des données
- Optimiser les performances

---

## 📊 Dataset Brut (Forme Non-Normalisée)

**Structure initiale du dataset Letterboxd** :

```
LETTERBOXD_RAW(
    url,
    title,
    year,
    directors,      ← LISTE de réalisateurs
    genres,         ← LISTE de genres
    cast,           ← LISTE d'acteurs
    synopsis,
    rating,
    reviews,        ← LISTE de critiques
    poster_url
)
```

**Problèmes identifiés** :
- ❌ Attributs **multi-valués** (directors, genres, cast, reviews)
- ❌ **Redondance** (même réalisateur répété dans plusieurs films)
- ❌ **Anomalies** de mise à jour, insertion, suppression

---

## 📝 Étape 1 : Première Forme Normale (1NF)

### Définition de la 1NF

> Une relation est en 1NF si **tous ses attributs contiennent des valeurs atomiques** (pas de listes, pas de groupes répétitifs).

### Problème dans le dataset

Les colonnes `directors`, `genres`, `cast`, `reviews` contiennent des **listes** :

**Exemple** :
```
Film: "Seven Samurai"
Directors: ["Akira Kurosawa"]
Genres: ["Action", "Drama"]
Cast: ["Toshiro Mifune", "Takashi Shimura", ...]
```

### Solution : Décomposition en tables séparées

#### Avant 1NF (NON NORMALISÉ) :
```
FILM(film_id, title, year, directors, genres, cast, synopsis, url, poster_url)
                              ↑         ↑       ↑
                          LISTES (violation 1NF)
```

#### Après 1NF :

**1. Table FILM** (sans listes) :
```
FILM(film_id, title, year, synopsis, url, poster_url)
```

**2. Tables d'entités** :
```
DIRECTOR(director_id, name)
GENRE(genre_id, name)
ACTOR(actor_id, name)
```

**3. Tables de liaison** (pour relations N:M) :
```
FILM_DIRECTOR(film_id, director_id)
FILM_GENRE(film_id, genre_id)
FILM_ACTOR(film_id, actor_id, role, order)
```

**Exemple transformé** :

**FILM** :
| film_id | title | year | synopsis | url |
|---------|-------|------|----------|-----|
| 1 | Seven Samurai | 1954 | A samurai... | https://... |

**DIRECTOR** :
| director_id | name |
|-------------|------|
| 1 | Akira Kurosawa |

**FILM_DIRECTOR** :
| film_id | director_id |
|---------|-------------|
| 1 | 1 |

**GENRE** :
| genre_id | name |
|----------|------|
| 1 | Action |
| 2 | Drama |

**FILM_GENRE** :
| film_id | genre_id |
|---------|----------|
| 1 | 1 |
| 1 | 2 |

### ✅ Résultat 1NF

Toutes les tables ont maintenant des **attributs atomiques**.

---

## 📝 Étape 2 : Deuxième Forme Normale (2NF)

### Définition de la 2NF

> Une relation est en 2NF si :
> 1. Elle est en 1NF
> 2. Tous les attributs non-clés dépendent de **toute la clé primaire**, pas d'une partie seulement

### Analyse des dépendances partielles

#### Table FILM_ACTOR (avec attributs supplémentaires)

**Avant vérification** :
```
FILM_ACTOR(film_id, actor_id, role, order, actor_birthdate, actor_nationality)
           ↑────────────────↑
           Clé primaire composite
```

**Dépendances Fonctionnelles** :
- `(film_id, actor_id)` → `role, order` ✅ (dépend de TOUTE la clé)
- `actor_id` → `actor_birthdate, actor_nationality` ❌ (dépend d'UNE PARTIE de la clé)

**Problème** : **Dépendance partielle** détectée !

### Solution : Séparer les attributs

#### Après 2NF :

**FILM_ACTOR** :
```
FILM_ACTOR(film_id, actor_id, role, order)
```

**ACTOR** (étendue) :
```
ACTOR(actor_id, name, birthdate, nationality)
```

### Vérification de toutes les tables

| Table | Clé Primaire | Attributs non-clés | 2NF ? |
|-------|--------------|-------------------|-------|
| FILM | film_id | title, year, synopsis, url, poster_url | ✅ Clé simple |
| DIRECTOR | director_id | name | ✅ Clé simple |
| GENRE | genre_id | name | ✅ Clé simple |
| ACTOR | actor_id | name | ✅ Clé simple |
| USER | user_id | username, email, password, bio | ✅ Clé simple |
| RATING | rating_id | user_id, film_id, score, rated_at | ✅ Clé simple |
| REVIEW | review_id | user_id, film_id, content, dates | ✅ Clé simple |
| MOVIE_LIST | list_id | user_id, name, description, created_at | ✅ Clé simple |
| FILM_DIRECTOR | (film_id, director_id) | *aucun* | ✅ Pas d'attributs non-clés |
| FILM_GENRE | (film_id, genre_id) | *aucun* | ✅ Pas d'attributs non-clés |
| FILM_ACTOR | (film_id, actor_id) | role, order | ✅ Tous dépendent de toute la clé |
| LIST_FILM | (list_id, film_id) | position, added_at | ✅ Tous dépendent de toute la clé |

### ✅ Résultat 2NF

Aucune dépendance partielle détectée. Toutes les tables sont en **2NF**.

---

## 📝 Étape 3 : Troisième Forme Normale (3NF)

### Définition de la 3NF

> Une relation est en 3NF si :
> 1. Elle est en 2NF
> 2. Aucun attribut non-clé ne dépend d'un autre attribut non-clé (**pas de dépendance transitive**)

### Recherche de dépendances transitives

#### Exemple de dépendance transitive (hypothétique)

**Si FILM avait cette structure** :
```
FILM(film_id, title, year, director_id, director_name, director_country)
```

**Dépendances** :
- `film_id` → `director_id` (OK)
- `director_id` → `director_name, director_country` (**Transitive** ❌)

**Problème** : `director_name` et `director_country` dépendent de `director_id`, pas directement de `film_id`.

**Solution** : Séparer en deux tables.

### Vérification de notre schéma

| Table | DF transitives ? | 3NF ? |
|-------|------------------|-------|
| FILM | Non | ✅ |
| DIRECTOR | Non | ✅ |
| GENRE | Non | ✅ |
| ACTOR | Non | ✅ |
| USER | Non | ✅ |
| RATING | Non | ✅ |
| REVIEW | Non | ✅ |
| MOVIE_LIST | Non | ✅ |

**Analyse détaillée FILM** :
```
FILM(film_id, title, year, synopsis, url, poster_url, average_rating, review_count)
```

**Vérification** :
- `title` dépend-il d'un autre attribut non-clé ? **Non** → dépend directement de `film_id`
- `year` dépend-il d'un autre attribut non-clé ? **Non**
- `average_rating` dépend-il d'un autre attribut non-clé ? **Non** (calculé, pas stocké ailleurs)

**Note sur les attributs calculés** :
- `average_rating` et `review_count` sont **dérivés** (calculés depuis RATING/REVIEW)
- Ce sont des **dénormalisations contrôlées** pour performance
- Maintenus par **TRIGGERS** pour garantir cohérence

### ✅ Résultat 3NF

Aucune dépendance transitive. Toutes les tables sont en **3NF**.

---

## 📝 Étape 4 : Forme Normale de Boyce-Codd (BCNF)

### Définition de la BCNF

> Une relation est en BCNF si :
> 1. Elle est en 3NF
> 2. Pour chaque dépendance fonctionnelle X → Y, X est une **clé candidate**

**Autrement dit** : Tous les déterminants doivent être des clés.

### Différence entre 3NF et BCNF

**3NF** : Pas de DF transitive (attribut non-clé → attribut non-clé)
**BCNF** : Plus strict - même les attributs clés ne doivent pas dépendre d'attributs non-clés

### Vérification de notre schéma

#### Table FILM

**Dépendances** :
- `film_id` → `title, year, synopsis, url, poster_url, ...` (film_id est clé primaire ✅)
- `url` → `film_id, title, year, synopsis, ...` (url est clé candidate ✅)

**BCNF ?** ✅ Tous les déterminants (`film_id`, `url`) sont des clés candidates.

#### Table USER

**Dépendances** :
- `user_id` → `username, email, password_hash, ...` (user_id est PK ✅)
- `username` → `user_id, email, password_hash, ...` (username est clé candidate ✅)
- `email` → `user_id, username, password_hash, ...` (email est clé candidate ✅)

**BCNF ?** ✅ Tous les déterminants sont des clés candidates.

#### Table RATING

**Dépendances** :
- `rating_id` → `user_id, film_id, score, rated_at` (rating_id est PK ✅)
- `(user_id, film_id)` → `rating_id, score, rated_at` ((user_id, film_id) est clé candidate ✅)

**BCNF ?** ✅ Tous les déterminants sont des clés candidates.

### Vérification complète

| Table | Tous déterminants = clés ? | BCNF ? |
|-------|---------------------------|--------|
| FILM | ✅ | ✅ |
| DIRECTOR | ✅ | ✅ |
| GENRE | ✅ | ✅ |
| ACTOR | ✅ | ✅ |
| USER | ✅ | ✅ |
| RATING | ✅ | ✅ |
| REVIEW | ✅ | ✅ |
| MOVIE_LIST | ✅ | ✅ |
| FILM_DIRECTOR | ✅ | ✅ |
| FILM_GENRE | ✅ | ✅ |
| FILM_ACTOR | ✅ | ✅ |
| LIST_FILM | ✅ | ✅ |

### ✅ Résultat BCNF

Toutes les tables respectent la **BCNF**. Le schéma est **entièrement normalisé**.

---

## 🎯 Récapitulatif du Processus de Normalisation

### Schéma de transformation

```
Dataset Brut (NON NORMALISÉ)
         ↓
  ┌──────────────────┐
  │  1NF : Atomicité │
  │  - Supprimer listes
  │  - Créer tables de liaison
  └──────────────────┘
         ↓
  ┌──────────────────┐
  │  2NF : Dépendances partielles │
  │  - Tous attributs dépendent de TOUTE la clé
  └──────────────────┘
         ↓
  ┌──────────────────┐
  │  3NF : Dépendances transitives │
  │  - Pas de dépendance attribut non-clé → attribut non-clé
  └──────────────────┘
         ↓
  ┌──────────────────┐
  │  BCNF : Déterminants = clés │
  │  - Tous les déterminants sont des clés candidates
  └──────────────────┘
         ↓
   SCHÉMA FINAL NORMALISÉ ✅
```

---

## 📋 Justifications des Choix

### 1. Pourquoi garder `average_rating` et `review_count` dans FILM ?

**Violation apparente de 3NF ?**
- Ces attributs sont **calculés** depuis d'autres tables (RATING, REVIEW)
- Techniquement, ils créent une dépendance dérivée

**Justification** :
- **Performance** : Éviter de recalculer la moyenne à chaque requête
- **Dénormalisation contrôlée** : Maintenue par **TRIGGERS PostgreSQL**
- **Trade-off** documenté : Performance vs. Normalisation pure

**Alternative normalisée pure** :
```sql
-- Vue calculée (plus lent mais strictement normalisé)
CREATE VIEW FilmWithStats AS
SELECT f.*, AVG(r.score) as average_rating, COUNT(rev.review_id) as review_count
FROM Film f
LEFT JOIN Rating r ON f.film_id = r.film_id
LEFT JOIN Review rev ON f.film_id = rev.film_id
GROUP BY f.film_id;
```

**Choix final** : Garder les colonnes + TRIGGERS pour **performance**.

---

### 2. Pourquoi RATING a à la fois `rating_id` et contrainte UNIQUE(user_id, film_id) ?

**Deux clés candidates** :
- `rating_id` : Clé primaire surrogate (simple, auto-incrémentée)
- `(user_id, film_id)` : Clé naturelle (garantit l'unicité métier)

**Justification** :
- `rating_id` simplifie les références (clé simple vs composite)
- UNIQUE(user_id, film_id) garantit "un utilisateur = une note par film"

---

### 3. Pourquoi permettre plusieurs REVIEW par utilisateur/film ?

**Alternative 1** : Limiter à une critique par utilisateur/film
```sql
UNIQUE(user_id, film_id)  -- Une seule critique
```

**Alternative 2 (choisie)** : Permettre plusieurs critiques
```sql
-- Pas de contrainte UNIQUE
-- Un utilisateur peut modifier sa critique (nouvelle version)
```

**Justification** :
- Flexibilité : critiques mises à jour, versions différentes
- Historique : garder l'évolution des avis

---

## ✅ Conclusion

### Schéma Final : 12 tables en BCNF

**Tables d'entités (8)** :
1. FILM
2. DIRECTOR
3. GENRE
4. ACTOR
5. USER
6. RATING
7. REVIEW
8. MOVIE_LIST

**Tables de liaison (4)** :
9. FILM_DIRECTOR
10. FILM_GENRE
11. FILM_ACTOR
12. LIST_FILM

### Bénéfices de la normalisation

✅ **Pas de redondance** : Chaque information stockée une seule fois
✅ **Intégrité garantie** : Contraintes et clés étrangères
✅ **Flexibilité** : Facile d'ajouter/modifier des données
✅ **Performance** : Index sur clés + dénormalisation contrôlée
✅ **Maintenabilité** : Structure claire et logique

---

## 📝 Prochaine étape

✅ **Tâche 1.6 : Définir Clés et Contraintes complètes**

---

**Créé par** : Personne A (Expert BDD & Backend)
**Date** : 2025-12-01
**Version** : 1.0
