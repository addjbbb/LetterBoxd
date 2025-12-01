# Clés et Contraintes

**Tâche 1.6 - Phase 1 : Analyse et Conception**

---

## 📋 Vue d'ensemble

Ce document définit toutes les **clés** (primaires, étrangères, candidates) et **contraintes d'intégrité** pour garantir la cohérence de la base de données.

---

## 🔑 Clés Primaires (PRIMARY KEY)

| Table | Clé Primaire | Type | Auto-increment |
|-------|--------------|------|----------------|
| FILM | `film_id` | SERIAL | ✅ |
| DIRECTOR | `director_id` | SERIAL | ✅ |
| GENRE | `genre_id` | SERIAL | ✅ |
| ACTOR | `actor_id` | SERIAL | ✅ |
| USER | `user_id` | SERIAL | ✅ |
| RATING | `rating_id` | SERIAL | ✅ |
| REVIEW | `review_id` | SERIAL | ✅ |
| MOVIE_LIST | `list_id` | SERIAL | ✅ |
| FILM_DIRECTOR | `(film_id, director_id)` | Composite | ❌ |
| FILM_GENRE | `(film_id, genre_id)` | Composite | ❌ |
| FILM_ACTOR | `(film_id, actor_id)` | Composite | ❌ |
| LIST_FILM | `(list_id, film_id)` | Composite | ❌ |

---

## 🔗 Clés Étrangères (FOREIGN KEY)

### Table : RATING

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `user_id` | USER(user_id) | CASCADE | CASCADE |
| `film_id` | FILM(film_id) | CASCADE | CASCADE |

**Justification** :
- **CASCADE** : Si un film ou utilisateur est supprimé, ses notes sont supprimées aussi

---

### Table : REVIEW

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `user_id` | USER(user_id) | CASCADE | CASCADE |
| `film_id` | FILM(film_id) | CASCADE | CASCADE |

**Justification** :
- **CASCADE** : Si un film ou utilisateur est supprimé, ses critiques sont supprimées

---

### Table : MOVIE_LIST

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `user_id` | USER(user_id) | CASCADE | CASCADE |

**Justification** :
- **CASCADE** : Si un utilisateur est supprimé, ses listes sont supprimées

---

### Table : FILM_DIRECTOR

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `film_id` | FILM(film_id) | CASCADE | CASCADE |
| `director_id` | DIRECTOR(director_id) | CASCADE | CASCADE |

**Justification** :
- **CASCADE** : Si un film ou réalisateur est supprimé, les liaisons sont supprimées

---

### Table : FILM_GENRE

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `film_id` | FILM(film_id) | CASCADE | CASCADE |
| `genre_id` | GENRE(genre_id) | CASCADE | CASCADE |

---

### Table : FILM_ACTOR

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `film_id` | FILM(film_id) | CASCADE | CASCADE |
| `actor_id` | ACTOR(actor_id) | CASCADE | CASCADE |

---

### Table : LIST_FILM

| Colonne | Référence | On Delete | On Update |
|---------|-----------|-----------|-----------|
| `list_id` | MOVIE_LIST(list_id) | CASCADE | CASCADE |
| `film_id` | FILM(film_id) | CASCADE | CASCADE |

---

## 🎯 Clés Candidates (UNIQUE)

| Table | Colonne(s) | Justification |
|-------|------------|---------------|
| FILM | `url` | URL Letterboxd unique |
| DIRECTOR | `name` | Pas deux réalisateurs avec le même nom |
| GENRE | `name` | Pas deux genres avec le même nom |
| USER | `username` | Nom d'utilisateur unique |
| USER | `email` | Email unique |
| RATING | `(user_id, film_id)` | Un utilisateur note une seule fois un film |

---

## ✅ Contraintes NOT NULL

### Table : FILM

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `film_id` | ✅ | Clé primaire |
| `title` | ✅ | Un film doit avoir un titre |
| `year` | ❌ | Optionnel (certains films sans année) |
| `synopsis` | ❌ | Optionnel |
| `url` | ✅ | Identifiant unique Letterboxd |
| `poster_url` | ❌ | Optionnel |
| `average_rating` | ❌ | NULL si aucune note |
| `review_count` | ✅ | Défaut: 0 |

---

### Table : DIRECTOR

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `director_id` | ✅ | Clé primaire |
| `name` | ✅ | Un réalisateur doit avoir un nom |

---

### Table : GENRE

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `genre_id` | ✅ | Clé primaire |
| `name` | ✅ | Un genre doit avoir un nom |

---

### Table : ACTOR

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `actor_id` | ✅ | Clé primaire |
| `name` | ✅ | Un acteur doit avoir un nom |

---

### Table : USER

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `user_id` | ✅ | Clé primaire |
| `username` | ✅ | Obligatoire pour connexion |
| `email` | ✅ | Obligatoire |
| `password_hash` | ✅ | Obligatoire pour authentification |
| `created_at` | ✅ | Date de création du compte |
| `bio` | ❌ | Optionnel |

---

### Table : RATING

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `rating_id` | ✅ | Clé primaire |
| `user_id` | ✅ | Obligatoire |
| `film_id` | ✅ | Obligatoire |
| `score` | ✅ | Une note doit avoir un score |
| `rated_at` | ✅ | Date de la notation |

---

### Table : REVIEW

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `review_id` | ✅ | Clé primaire |
| `user_id` | ✅ | Obligatoire |
| `film_id` | ✅ | Obligatoire |
| `content` | ✅ | Une critique ne peut être vide |
| `created_at` | ✅ | Date de création |
| `updated_at` | ❌ | NULL si jamais modifiée |
| `likes_count` | ✅ | Défaut: 0 |

---

### Table : MOVIE_LIST

| Colonne | NOT NULL | Justification |
|---------|----------|---------------|
| `list_id` | ✅ | Clé primaire |
| `user_id` | ✅ | Obligatoire |
| `name` | ✅ | Une liste doit avoir un nom |
| `description` | ❌ | Optionnel |
| `created_at` | ✅ | Date de création |
| `is_public` | ✅ | Défaut: TRUE |

---

## 🔒 Contraintes CHECK

### Table : FILM

```sql
CHECK (year >= 1800 AND year <= 2030)
```
**Justification** : Années valides pour un film

---

### Table : RATING

```sql
CHECK (score >= 0.5 AND score <= 5.0)
CHECK (score % 0.5 = 0)  -- Note par pas de 0.5
```
**Justification** : Letterboxd utilise des notes de 0.5 à 5 étoiles

---

### Table : REVIEW

```sql
CHECK (LENGTH(content) >= 10)
```
**Justification** : Une critique doit être significative (minimum 10 caractères)

---

## 📊 Index à créer (Performance)

### Index sur Clés Étrangères

**Raison** : Accélérer les JOINs

```sql
CREATE INDEX idx_rating_user ON Rating(user_id);
CREATE INDEX idx_rating_film ON Rating(film_id);
CREATE INDEX idx_review_user ON Review(user_id);
CREATE INDEX idx_review_film ON Review(film_id);
CREATE INDEX idx_movielist_user ON MovieList(user_id);
CREATE INDEX idx_film_director_film ON Film_Director(film_id);
CREATE INDEX idx_film_director_director ON Film_Director(director_id);
CREATE INDEX idx_film_genre_film ON Film_Genre(film_id);
CREATE INDEX idx_film_genre_genre ON Film_Genre(genre_id);
CREATE INDEX idx_film_actor_film ON Film_Actor(film_id);
CREATE INDEX idx_film_actor_actor ON Film_Actor(actor_id);
CREATE INDEX idx_list_film_list ON List_Film(list_id);
CREATE INDEX idx_list_film_film ON List_Film(film_id);
```

---

### Index sur colonnes de recherche

**Raison** : Accélérer les requêtes de recherche

```sql
CREATE INDEX idx_film_title ON Film(title);
CREATE INDEX idx_film_year ON Film(year);
CREATE INDEX idx_director_name ON Director(name);
CREATE INDEX idx_genre_name ON Genre(name);
CREATE INDEX idx_actor_name ON Actor(name);
CREATE INDEX idx_user_username ON User(username);
```

---

### Index composites

**Raison** : Optimiser les recherches multi-critères

```sql
CREATE INDEX idx_film_title_year ON Film(title, year);
CREATE INDEX idx_rating_user_film ON Rating(user_id, film_id);
```

---

## 🔧 Triggers à implémenter

### 1. Mise à jour automatique de `average_rating`

**Trigger** : Après INSERT/UPDATE/DELETE sur RATING

```sql
CREATE OR REPLACE FUNCTION update_film_rating()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE Film
    SET average_rating = (
        SELECT AVG(score)
        FROM Rating
        WHERE film_id = COALESCE(NEW.film_id, OLD.film_id)
    )
    WHERE film_id = COALESCE(NEW.film_id, OLD.film_id);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_rating_after_insert
AFTER INSERT OR UPDATE OR DELETE ON Rating
FOR EACH ROW EXECUTE FUNCTION update_film_rating();
```

---

### 2. Mise à jour automatique de `review_count`

**Trigger** : Après INSERT/DELETE sur REVIEW

```sql
CREATE OR REPLACE FUNCTION update_review_count()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE Film
    SET review_count = (
        SELECT COUNT(*)
        FROM Review
        WHERE film_id = COALESCE(NEW.film_id, OLD.film_id)
    )
    WHERE film_id = COALESCE(NEW.film_id, OLD.film_id);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_review_count
AFTER INSERT OR DELETE ON Review
FOR EACH ROW EXECUTE FUNCTION update_review_count();
```

---

### 3. Mise à jour automatique de `updated_at` dans REVIEW

**Trigger** : Avant UPDATE sur REVIEW

```sql
CREATE OR REPLACE FUNCTION update_modified_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_review_updated
BEFORE UPDATE ON Review
FOR EACH ROW EXECUTE FUNCTION update_modified_timestamp();
```

---

## 📋 Récapitulatif des Contraintes

| Type de contrainte | Nombre | Objectif |
|--------------------|--------|----------|
| PRIMARY KEY | 12 | Identifiant unique |
| FOREIGN KEY | 16 | Intégrité référentielle |
| UNIQUE | 6 | Unicité des valeurs |
| NOT NULL | ~40 | Valeurs obligatoires |
| CHECK | 3 | Validations métier |
| INDEX | ~20 | Performance |
| TRIGGER | 3 | Cohérence automatique |

---

## ✅ Bénéfices des Contraintes

### Intégrité des données
- ✅ Pas d'orphelins (CASCADE des FK)
- ✅ Pas de doublons (UNIQUE)
- ✅ Valeurs valides (CHECK)

### Performance
- ✅ Recherches rapides (INDEX)
- ✅ JOINs optimisés

### Maintenabilité
- ✅ Règles métier dans la BDD
- ✅ Mise à jour automatique (TRIGGERS)
- ✅ Cohérence garantie

---

## 📝 Prochaine étape

✅ **Tâche 2.2 : Créer les scripts SQL (schema.sql, indexes.sql, triggers.sql)**

---

**Créé par** : Personne A (Expert BDD & Backend)
**Date** : 2025-12-01
**Version** : 1.0
