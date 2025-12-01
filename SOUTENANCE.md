# 🎤 Guide de Soutenance - Projet Letterboxd

**Durée estimée : 15-20 minutes**

---

## 📋 Plan de Présentation

### 1. Introduction (2 min)

**À dire :**
> "Nous avons développé une base de données pour une plateforme type Letterboxd, permettant de consulter des films, les noter, écrire des critiques et créer des listes personnalisées."

**Afficher :**
- Dataset : 847 000 films
- Technologies : PostgreSQL + Python
- 12 tables normalisées en BCNF

---

### 2. Analyse du Dataset (3 min)

**Points clés à présenter :**

✅ **Problèmes identifiés :**
- 87% de ratings manquants
- 30 000 URLs en doublon
- Colonnes multi-valuées (directors, genres, cast = LISTES)

✅ **Décisions prises :**
- Déduplication par URL
- Décomposition des listes en tables séparées
- Conversion des types (year → INTEGER, rating → FLOAT)

**Slide à montrer :**
```
Dataset brut → 847k lignes, 10 colonnes
Problème : colonnes = LISTES ❌
Solution : Normalisation ✅
```

---

### 3. Modèle Conceptuel (4 min)

**Schéma simplifié à présenter :**

```
         FILM (centrale)
          ↓
    ┌─────┼─────┬─────┐
    ↓     ↓     ↓     ↓
 DIRECTOR GENRE ACTOR USER
                        ↓
                   ┌────┼────┐
                   ↓    ↓    ↓
               RATING REVIEW LIST
```

**À expliquer :**

✅ **8 entités principales**
- Film, Director, Genre, Actor (catalogue)
- User, Rating, Review, MovieList (utilisateurs)

✅ **4 tables de liaison** (Many-to-Many)
- Film_Director, Film_Genre, Film_Actor, List_Film

**Questions possibles du jury :**
- *Pourquoi Many-to-Many ?*
  → Un film a plusieurs réalisateurs, un réalisateur a plusieurs films

---

### 4. Normalisation (5 min) **[IMPORTANT]**

**C'est le cœur de la soutenance !**

#### Étape 1 : **1NF** (Première Forme Normale)

**Problème :**
```sql
-- AVANT (NON NORMALISÉ)
Film(title, directors[liste], genres[liste])  ❌
```

**Solution :**
```sql
-- APRÈS 1NF
Film(film_id, title)
Director(director_id, name)
Film_Director(film_id, director_id)  ✅
```

**À dire :**
> "Les colonnes directors, genres et cast contenaient des listes. Pour respecter la 1NF, nous les avons décomposées en tables séparées avec des relations Many-to-Many."

---

#### Étape 2 : **2NF** (Deuxième Forme Normale)

**Règle :** Pas de dépendance partielle

**À expliquer :**
> "Dans nos tables de liaison avec clés composites, tous les attributs dépendent de TOUTE la clé, pas d'une partie."

**Exemple :**
```sql
Film_Actor(film_id, actor_id, role)
-- 'role' dépend de (film_id, actor_id) ✅
-- pas seulement de actor_id
```

**Conclusion :** Toutes nos tables respectent 2NF ✅

---

#### Étape 3 : **3NF** (Troisième Forme Normale)

**Règle :** Pas de dépendance transitive

**À dire :**
> "Aucun attribut non-clé ne dépend d'un autre attribut non-clé. Tout dépend directement de la clé primaire."

**Vérification :**
```sql
Film(film_id, title, year, synopsis)
-- title dépend de film_id (PK) ✅
-- year dépend de film_id ✅
-- Pas de dépendance transitive
```

---

#### Étape 4 : **BCNF** (Boyce-Codd)

**Règle :** Tous les déterminants sont des clés candidates

**À expliquer :**
> "BCNF est plus stricte que 3NF. Nous avons vérifié que pour chaque dépendance fonctionnelle, le déterminant est une clé."

**Exemple :**
```sql
User(user_id, username, email)

-- Dépendances Fonctionnelles:
user_id → username, email  (user_id = PK ✅)
username → user_id, email  (username = clé candidate ✅)
email → user_id, username  (email = clé candidate ✅)

→ BCNF respectée ✅
```

**Tableau récapitulatif :**
| Table | Clé Primaire | Clés Candidates | BCNF ? |
|-------|--------------|-----------------|--------|
| Film | film_id | url | ✅ |
| User | user_id | username, email | ✅ |
| Rating | rating_id | (user_id, film_id) | ✅ |

---

### 5. Contraintes et Optimisations (3 min)

**Contraintes implémentées :**

✅ **Clés primaires** : 12 tables
✅ **Clés étrangères** : CASCADE sur DELETE
✅ **UNIQUE** : username, email, url
✅ **CHECK** : year entre 1800-2030, score entre 0.5-5.0
✅ **NOT NULL** : sur colonnes essentielles

**Index créés :**
- Sur toutes les FK (optimiser JOINs)
- Sur colonnes de recherche (title, year)
- 15 index au total

**Triggers (2) :**

1. **update_film_rating** : Recalcule average_rating automatiquement
2. **update_review_count** : Compte les critiques automatiquement

**À dire :**
> "Nous avons implémenté des triggers pour maintenir automatiquement la cohérence. Par exemple, quand un utilisateur note un film, la note moyenne se met à jour automatiquement."

**Démonstration possible :**
```sql
-- Insérer une note
INSERT INTO Rating (user_id, film_id, score) VALUES (1, 1, 5.0);

-- Vérifier que average_rating s'est mis à jour
SELECT title, average_rating FROM Film WHERE film_id = 1;
-- → Le trigger a fonctionné automatiquement ✅
```

---

### 6. Démonstration (2-3 min)

**Requêtes à montrer :**

```sql
-- 1. Films les mieux notés
SELECT title, year, average_rating
FROM Film
WHERE average_rating IS NOT NULL
ORDER BY average_rating DESC
LIMIT 5;

-- 2. Films par réalisateur
SELECT f.title, f.year, d.name
FROM Film f
JOIN Film_Director fd ON f.film_id = fd.film_id
JOIN Director d ON fd.director_id = d.director_id
WHERE d.name = 'Akira Kurosawa';

-- 3. Films par genre
SELECT f.title, g.name as genre
FROM Film f
JOIN Film_Genre fg ON f.film_id = fg.film_id
JOIN Genre g ON fg.genre_id = g.genre_id
WHERE g.name = 'Action';

-- 4. Statistiques utilisateur
SELECT u.username,
       COUNT(r.rating_id) as nb_notes,
       AVG(r.score) as note_moyenne
FROM "User" u
LEFT JOIN Rating r ON u.user_id = r.user_id
GROUP BY u.user_id, u.username;
```

---

### 7. Difficultés Rencontrées (1 min)

**À mentionner :**

❌ **Dataset volumineux** : 847k films, 1.1 GB
→ Solution : Filtrage et optimisation

❌ **Colonnes multi-valuées** : directors/genres/cast = listes
→ Solution : Normalisation avec tables de liaison

❌ **87% de ratings manquants**
→ Solution : Gérer les NULL, average_rating peut être NULL

---

### 8. Conclusion (1 min)

**Résumé :**
- ✅ Base de données normalisée BCNF
- ✅ 12 tables avec contraintes complètes
- ✅ Triggers pour cohérence automatique
- ✅ Index pour optimisation
- ✅ Données de test fonctionnelles

**Perspectives :**
- Importer le dataset complet (847k films)
- Développer l'application Qt6
- Ajouter fonctionnalités (recommandations, statistiques)

---

## 🎯 Questions Fréquentes du Jury

### Q1 : "Pourquoi BCNF et pas juste 3NF ?"

**Réponse :**
> "Nous avons appliqué BCNF pour garantir l'absence totale de redondance. Dans notre cas, certaines tables comme User ont plusieurs clés candidates (user_id, username, email). BCNF assure que toutes ces clés sont bien gérées."

---

### Q2 : "Expliquez la différence entre 3NF et BCNF"

**Réponse :**
> "3NF élimine les dépendances transitives (attribut non-clé → attribut non-clé). BCNF va plus loin : TOUS les déterminants doivent être des clés candidates. C'est plus strict."

**Exemple :**
```
3NF : Pas de A → B → C (où A = clé)
BCNF : Si X → Y, alors X doit être une clé candidate
```

---

### Q3 : "Pourquoi avoir à la fois rating_id ET (user_id, film_id) ?"

**Réponse :**
> "rating_id est une clé surrogate pour simplifier les références. (user_id, film_id) est une clé naturelle avec contrainte UNIQUE pour garantir qu'un utilisateur ne note qu'une fois un film."

---

### Q4 : "Comment gérez-vous les performances ?"

**Réponse :**
> "Nous avons créé des index sur toutes les clés étrangères pour accélérer les JOINs, et sur les colonnes de recherche (title, year). Nous utilisons aussi des triggers pour éviter de recalculer les moyennes à chaque requête."

---

### Q5 : "Pourquoi CASCADE sur les clés étrangères ?"

**Réponse :**
> "Si on supprime un film, ses notes et critiques n'ont plus de sens. CASCADE supprime automatiquement les enregistrements dépendants pour maintenir l'intégrité référentielle."

---

## 📊 Slides Recommandés

**Slide 1 :** Titre + Technologies
**Slide 2 :** Problématique (dataset, problèmes)
**Slide 3 :** MCD (diagramme)
**Slide 4 :** Normalisation 1NF → BCNF
**Slide 5 :** Tableau des dépendances fonctionnelles
**Slide 6 :** Contraintes et triggers
**Slide 7 :** Démo requêtes SQL
**Slide 8 :** Conclusion

---

## ⏱️ Timing

| Section | Durée | Importance |
|---------|-------|------------|
| Introduction | 2 min | Moyenne |
| Analyse dataset | 3 min | Moyenne |
| MCD | 4 min | Haute |
| **Normalisation** | **5 min** | **CRITIQUE** |
| Contraintes/Triggers | 3 min | Haute |
| Démonstration | 3 min | Haute |
| Conclusion | 1 min | Basse |

**Total : 20-25 min avec questions**

---

## ✅ Checklist Avant Soutenance

- [ ] BDD installée et fonctionnelle
- [ ] Données de test chargées
- [ ] Requêtes SQL testées
- [ ] Slides préparés
- [ ] MCD imprimé (backup si problème technique)
- [ ] Normalisation claire dans votre tête
- [ ] Exemples de DF mémorisés
- [ ] Trigger expliqué simplement

---

## 🎤 Conseils Généraux

✅ **Parlez lentement** : Le jury doit comprendre
✅ **Montrez le code SQL** : Visuellement efficace
✅ **Expliquez POURQUOI** : Pas juste QUOI
✅ **Donnez des exemples concrets** : "Par exemple, un film peut avoir plusieurs réalisateurs..."
✅ **Soyez confiants** : Vous avez bien travaillé !

---

**Bonne chance ! 🚀**
