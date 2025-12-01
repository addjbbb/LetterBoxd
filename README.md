# 🎬 Projet Letterboxd - Mini-Plateforme de Films

Projet universitaire de Base de Données (L3 Informatique) - Clone minimal de Letterboxd

## 📋 Description

Une plateforme permettant de :
- Consulter un catalogue de films avec informations détaillées
- Noter et critiquer des films
- Créer des listes personnalisées
- Gérer un compte utilisateur
- Rechercher par titre, réalisateur, genre, acteur

**Technologies** : PostgreSQL + Python (Qt6)

---

## 🗂️ Structure du Projet

```
Projet-Letterboxd/
├── 📄 Documentation
│   ├── DATASET_ANALYSIS.md           # Analyse du dataset original
│   ├── MCD.md                         # Modèle Conceptuel de Données
│   ├── DEPENDANCES_FONCTIONNELLES.md  # Dépendances fonctionnelles
│   ├── NORMALISATION.md               # Processus de normalisation (1NF → BCNF)
│   └── CLES_ET_CONTRAINTES.md         # Clés, contraintes et index
│
├── 🗄️ Scripts SQL
│   ├── schema.sql                     # Création des tables
│   ├── indexes.sql                    # Index pour optimisation
│   ├── triggers.sql                   # Triggers de maintenance
│   └── seed_data.sql                  # Données de test
│
├── 🐍 Scripts Python
│   ├── analyze_dataset.py             # Analyse du dataset HuggingFace
│   ├── data_cleaning.py               # (À créer) Nettoyage des données
│   ├── data_import.py                 # (À créer) Import dans PostgreSQL
│   └── main.py                        # (À créer) Application Qt6
│
├── 📊 Fichiers de gestion
│   ├── PLAN_PROJET.md                 # Plan global du projet
│   ├── TACHES_PERSONNE_A.md           # Tâches Backend/BDD
│   ├── TACHES_PERSONNE_B.md           # Tâches Frontend/UI
│   └── Projet-BDD.md                  # Consignes du projet
│
└── 📖 README.md                       # Ce fichier
```

---

## 🚀 Installation

### Prérequis

- **PostgreSQL** 12+
- **Python** 3.8+
- **Git**

### Étape 1 : Cloner le projet

```bash
git clone <url-du-projet>
cd Projet-Letterboxd
```

### Étape 2 : Installer PostgreSQL

#### Sur Ubuntu/Debian :
```bash
sudo apt update
sudo apt install postgresql postgresql-contrib
```

#### Sur macOS :
```bash
brew install postgresql
```

#### Sur Windows :
Télécharger depuis [postgresql.org](https://www.postgresql.org/download/windows/)

### Étape 3 : Créer la base de données

```bash
# Se connecter à PostgreSQL
sudo -u postgres psql

# Créer la base de données
CREATE DATABASE letterboxd_db;

# Créer un utilisateur (optionnel)
CREATE USER letterboxd_user WITH PASSWORD 'votre_mot_de_passe';
GRANT ALL PRIVILEGES ON DATABASE letterboxd_db TO letterboxd_user;

# Quitter
\q
```

### Étape 4 : Exécuter les scripts SQL

```bash
# Dans l'ordre :
psql -U postgres -d letterboxd_db -f schema.sql
psql -U postgres -d letterboxd_db -f triggers.sql
psql -U postgres -d letterboxd_db -f indexes.sql
psql -U postgres -d letterboxd_db -f seed_data.sql
```

### Étape 5 : Installer les dépendances Python

```bash
# Créer un environnement virtuel
python3 -m venv venv
source venv/bin/activate  # Sur Windows: venv\Scripts\activate

# Installer les dépendances
pip install datasets pandas psycopg2-binary PyQt6 python-dotenv
```

---

## 🗄️ Schéma de la Base de Données

### Tables Principales (8)

| Table | Description | Lignes (dataset complet) |
|-------|-------------|-------------------------|
| **Film** | Catalogue de films | ~817 000 |
| **Director** | Réalisateurs | ~100 000 |
| **Genre** | Genres de films | 15 |
| **Actor** | Acteurs | ~200 000 |
| **User** | Utilisateurs de la plateforme | Variable |
| **Rating** | Notes attribuées par les users | Variable |
| **Review** | Critiques écrites | Variable |
| **MovieList** | Listes personnalisées | Variable |

### Tables de Liaison (4)

| Table | Relation |
|-------|----------|
| **Film_Director** | Film ↔ Director (N:M) |
| **Film_Genre** | Film ↔ Genre (N:M) |
| **Film_Actor** | Film ↔ Actor (N:M) |
| **List_Film** | MovieList ↔ Film (N:M) |

---

## 📊 Modèle Conceptuel

```
FILM ──┬── Film_Director ── DIRECTOR
       ├── Film_Genre ── GENRE
       ├── Film_Actor ── ACTOR
       ├── Rating ── USER
       └── Review ── USER

USER ──┬── Rating ── FILM
       ├── Review ── FILM
       └── MovieList ── List_Film ── FILM
```

**Forme Normale** : BCNF (Boyce-Codd Normal Form)

---

## 🧪 Tester la Base de Données

### Vérifier les tables créées

```sql
\dt
```

### Requêtes de test

```sql
-- Afficher tous les films avec leur note moyenne
SELECT title, year, average_rating, review_count
FROM Film
WHERE average_rating IS NOT NULL
ORDER BY average_rating DESC
LIMIT 10;

-- Films d'un réalisateur spécifique
SELECT f.title, f.year, d.name as director
FROM Film f
JOIN Film_Director fd ON f.film_id = fd.film_id
JOIN Director d ON fd.director_id = d.director_id
WHERE d.name = 'Akira Kurosawa'
ORDER BY f.year DESC;

-- Films par genre
SELECT f.title, f.year, g.name as genre
FROM Film f
JOIN Film_Genre fg ON f.film_id = fg.film_id
JOIN Genre g ON fg.genre_id = g.genre_id
WHERE g.name = 'Action'
ORDER BY f.average_rating DESC NULLS LAST
LIMIT 10;

-- Statistiques utilisateur
SELECT
    u.username,
    COUNT(DISTINCT r.rating_id) as nb_ratings,
    COUNT(DISTINCT rev.review_id) as nb_reviews,
    AVG(r.score) as avg_score
FROM "User" u
LEFT JOIN Rating r ON u.user_id = r.user_id
LEFT JOIN Review rev ON u.user_id = rev.user_id
GROUP BY u.user_id, u.username
ORDER BY nb_ratings DESC;
```

---

## 🔧 Utilisation

### Analyser le dataset original

```bash
python3 analyze_dataset.py
```

Cela va :
- Télécharger le dataset HuggingFace
- Analyser la structure
- Identifier les problèmes
- Générer un rapport

### Nettoyer et importer les données (Phase 3)

```bash
# Nettoyer le dataset
python3 data_cleaning.py

# Importer dans PostgreSQL
python3 data_import.py
```

### Lancer l'application Qt6 (Phase 4)

```bash
python3 main.py
```

---

## 📝 Fonctionnalités de l'Application

### ✅ Implémentées (Backend/BDD)
- ✅ Schéma relationnel complet (12 tables)
- ✅ Normalisation BCNF
- ✅ Contraintes d'intégrité
- ✅ Index pour optimisation
- ✅ Triggers de maintenance automatique
- ✅ Données de test

### 🔄 En cours (Frontend/Application)
- 🔄 Interface Qt6
- 🔄 Connexion/Inscription
- 🔄 Consultation de films
- 🔄 Notation et critiques
- 🔄 Gestion de listes
- 🔄 Recherche avancée

---

## 🛠️ Maintenance

### Sauvegarder la base de données

```bash
pg_dump -U postgres letterboxd_db > backup.sql
```

### Restaurer la base de données

```bash
psql -U postgres letterboxd_db < backup.sql
```

### Réinitialiser la base

```bash
# Supprimer et recréer
psql -U postgres -c "DROP DATABASE IF EXISTS letterboxd_db;"
psql -U postgres -c "CREATE DATABASE letterboxd_db;"

# Réexécuter les scripts
psql -U postgres -d letterboxd_db -f schema.sql
psql -U postgres -d letterboxd_db -f triggers.sql
psql -U postgres -d letterboxd_db -f indexes.sql
psql -U postgres -d letterboxd_db -f seed_data.sql
```

---

## 📚 Documentation Complète

- **[DATASET_ANALYSIS.md](DATASET_ANALYSIS.md)** : Analyse du dataset original
- **[MCD.md](MCD.md)** : Modèle Conceptuel de Données avec diagramme ER
- **[DEPENDANCES_FONCTIONNELLES.md](DEPENDANCES_FONCTIONNELLES.md)** : Liste complète des DF
- **[NORMALISATION.md](NORMALISATION.md)** : Processus de normalisation étape par étape
- **[CLES_ET_CONTRAINTES.md](CLES_ET_CONTRAINTES.md)** : Clés, contraintes, index et triggers

---

## 🎯 Objectifs du Projet

- [x] Analyser le dataset Letterboxd
- [x] Concevoir un modèle relationnel normalisé (BCNF)
- [x] Créer la base PostgreSQL avec contraintes
- [x] Optimiser avec index et triggers
- [ ] Nettoyer et importer les données réelles
- [ ] Développer l'application Python Qt6
- [ ] Implémenter les fonctionnalités CRUD
- [ ] Rédiger le rapport académique (10-15 pages)
- [ ] Préparer la démonstration finale

---

## 👥 Équipe

**Personne A** : Expert BDD & Backend
- Conception base de données
- Scripts SQL
- Import des données
- Couche backend Python

**Personne B** : Expert Frontend & UI/UX
- Application Qt6
- Interfaces graphiques
- Expérience utilisateur
- Documentation

---

## 📄 Licence

Projet universitaire - L3 Informatique

---

## 📞 Support

Pour toute question sur la base de données :
- Consulter la documentation dans le dossier `/docs`
- Vérifier les commentaires SQL dans les scripts
- Tester avec les données de seed_data.sql

---

**Version** : 1.0
**Date** : 2025-12-01
**Statut** : Phase 2 complète (BDD fonctionnelle)
