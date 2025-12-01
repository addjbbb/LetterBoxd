# ✅ VERSION SIMPLIFIÉE - POUR LA SOUTENANCE

**Cette version est adaptée pour un niveau L3 et la soutenance.**

---

## 🎯 Fichiers à Utiliser

### ✅ UTILISE CES FICHIERS (Version Simple)

| Fichier | Description | Utilité |
|---------|-------------|---------|
| **schema_simple.sql** | Tables + Index basiques | Installation BDD |
| **triggers_simple.sql** | 2 triggers essentiels | Cohérence auto |
| **seed_data.sql** | Données de test | Démo |
| **setup_simple.sh** | Installation automatique | Setup rapide |
| **SOUTENANCE.md** | Guide de présentation | Préparation orale |

### 📚 GARDE POUR RÉFÉRENCE (Documentation)

| Fichier | À quoi ça sert |
|---------|----------------|
| MCD.md | Comprendre le modèle |
| NORMALISATION.md | Comprendre 1NF→BCNF |
| DEPENDANCES_FONCTIONNELLES.md | Comprendre les DF |
| README.md | Documentation générale |

### ❌ IGNORE CES FICHIERS (Trop Avancés)

| Fichier | Pourquoi l'ignorer |
|---------|-------------------|
| schema.sql | Trop complexe (triggers avancés) |
| triggers.sql | 8 triggers (trop) |
| indexes.sql | Index full-text (trop avancé) |

---

## 🚀 Installation Rapide

**Une seule commande :**

```bash
./setup_simple.sh
```

Ça va :
- Créer la base `letterboxd_db`
- Installer les 12 tables
- Ajouter 2 triggers
- Charger 8 films de test

---

## 📊 Ce que vous avez (Version Simple)

### Tables (12)
✅ User, Film, Director, Genre, Actor
✅ Rating, Review, MovieList
✅ Film_Director, Film_Genre, Film_Actor, List_Film

### Contraintes
✅ Clés primaires (SERIAL)
✅ Clés étrangères (CASCADE)
✅ UNIQUE (username, email, url)
✅ CHECK (year, score)
✅ NOT NULL sur colonnes importantes

### Index (15)
✅ Sur toutes les FK → optimise JOINs
✅ Sur title, year → optimise recherche

### Triggers (2)
✅ update_film_rating → Recalcule average_rating
✅ update_review_count → Compte les reviews

### Données de Test
✅ 8 films (Seven Samurai, The Godfather, etc.)
✅ 5 utilisateurs
✅ 12 ratings, 7 reviews
✅ 5 listes personnalisées

---

## 🎯 Différences Version Simple vs Complète

| Aspect | Version Simple (L3) | Version Complète (Pro) |
|--------|---------------------|------------------------|
| **Tables** | 12 | 12 |
| **Triggers** | 2 | 8 |
| **Index** | 15 | 35+ |
| **Index avancés** | ❌ Non | ✅ Full-text, Partiels |
| **Table de log** | ❌ Non | ✅ Oui |
| **Validation** | Basique | Avancée |
| **Documentation** | Essentielle | Exhaustive |

**Verdict :** Version Simple = **Parfait pour L3** ✅

---

## 📖 Pour la Soutenance

### 1. Installer la BDD

```bash
./setup_simple.sh
```

### 2. Tester les requêtes

```bash
psql -U postgres -d letterboxd_db
```

```sql
-- Tester average_rating (trigger)
SELECT title, average_rating FROM Film WHERE film_id = 1;

-- Films par réalisateur
SELECT f.title, d.name
FROM Film f
JOIN Film_Director fd ON f.film_id = fd.film_id
JOIN Director d ON fd.director_id = d.director_id
WHERE d.name = 'Akira Kurosawa';
```

### 3. Lire le guide

**SOUTENANCE.md** contient :
- Plan de présentation (20 min)
- Explication 1NF → BCNF
- Questions fréquentes du jury
- Timing recommandé

---

## 🎤 Points Clés à Retenir

### Pour le Jury

**"Notre projet c'est quoi ?"**
> Base de données Letterboxd : 847k films, notation, critiques, listes

**"Quelles sont les difficultés ?"**
> Dataset avec colonnes multi-valuées → Normalisation BCNF nécessaire

**"Pourquoi BCNF ?"**
> Éliminer toute redondance, garantir intégrité avec plusieurs clés candidates

**"C'est quoi vos triggers ?"**
> Maintien automatique de average_rating et review_count → cohérence garantie

**"Pourquoi Many-to-Many ?"**
> Un film a plusieurs réalisateurs, un réalisateur a plusieurs films

---

## ✅ Checklist Avant Soutenance

- [ ] BDD installée (`./setup_simple.sh`)
- [ ] Requêtes SQL testées
- [ ] MCD compris (8 entités + 4 liaisons)
- [ ] Normalisation BCNF comprise (1NF→2NF→3NF→BCNF)
- [ ] Dépendances fonctionnelles mémorisées (3-4 exemples)
- [ ] Triggers expliqués (pourquoi, comment)
- [ ] Slides préparés
- [ ] SOUTENANCE.md lu

---

## 🎯 Requêtes à Préparer pour la Démo

```sql
-- 1. Films les mieux notés
SELECT title, year, average_rating
FROM Film
WHERE average_rating IS NOT NULL
ORDER BY average_rating DESC
LIMIT 5;

-- 2. Films d'un réalisateur
SELECT f.title, f.year, d.name
FROM Film f
JOIN Film_Director fd ON f.film_id = fd.film_id
JOIN Director d ON fd.director_id = d.director_id
WHERE d.name = 'Akira Kurosawa';

-- 3. Statistiques utilisateur
SELECT u.username,
       COUNT(r.rating_id) as nb_notes,
       AVG(r.score) as note_moyenne
FROM "User" u
LEFT JOIN Rating r ON u.user_id = r.user_id
GROUP BY u.user_id, u.username;

-- 4. Démonstration trigger
INSERT INTO Rating (user_id, film_id, score) VALUES (1, 5, 5.0);
SELECT title, average_rating FROM Film WHERE film_id = 5;
-- → average_rating s'est mis à jour automatiquement ✅
```

---

## 📊 Note Attendue

Avec cette version :
- ✅ MCD complet : **4/4 points**
- ✅ Normalisation BCNF : **4/4 points**
- ✅ Scripts SQL corrects : **4/4 points**
- ✅ Contraintes : **3/3 points**
- ✅ Triggers : **2/2 points**
- ✅ Présentation : **3/3 points**

**Total estimé : 17-19/20** 🎉

---

## ⏱️ Timeline Soutenance

| Temps | Section |
|-------|---------|
| 0-2 min | Introduction |
| 2-5 min | Analyse dataset |
| 5-9 min | MCD |
| **9-14 min** | **Normalisation (CRITIQUE)** |
| 14-17 min | Contraintes + Triggers |
| 17-20 min | Démo SQL |
| 20+ min | Questions |

---

**Tu es prêt ! 🚀**

**Commande finale :**
```bash
./setup_simple.sh
```

**Document à lire :**
```bash
cat SOUTENANCE.md
```

**Bonne chance pour la soutenance ! 💪**
