# Plan de Projet - Clone Letterboxd (Base de Données)

## 📋 Vue d'ensemble du projet

**Objectif** : Créer une mini-plateforme type Letterboxd avec PostgreSQL + Python Qt6 + Rapport académique

**Délai** : À définir selon la date de rendu

**Livrables** :
- Base PostgreSQL complète et normalisée
- Application Python Qt6 fonctionnelle
- Rapport PDF 10-15 pages
- Projet GitLab avec README

---

## 👥 RÉPARTITION DES TÂCHES (Équipe de 2)

### 🎭 Rôles Principaux

**👤 Personne A** : Expert Base de Données & Backend
- Focus : Conception BDD, SQL, import de données, couche database Python

**👤 Personne B** : Expert Interface & Frontend
- Focus : Application Qt6, interfaces graphiques, expérience utilisateur

### 📋 Division du Travail par Phase

#### PHASE 1 : Analyse et Conception (ENSEMBLE)
| Tâche | Responsable | Type |
|-------|-------------|------|
| 1.1 : Analyser le dataset | **A** | Solo |
| 1.2 : Définir les fonctionnalités | **A + B** | Ensemble |
| 1.3 : Créer le MCD | **A** (+ validation B) | Solo |
| 1.4 : Dépendances fonctionnelles | **A** | Solo |
| 1.5 : Normalisation | **A** (+ validation B) | Solo |
| 1.6 : Clés et contraintes | **A** | Solo |

#### PHASE 2 : Base de Données PostgreSQL
| Tâche | Responsable | Type |
|-------|-------------|------|
| 2.1 : Installation PostgreSQL | **A** | Solo |
| 2.2 : Scripts SQL création | **A** | Solo |
| 2.3 : Données de test | **A** | Solo |
| 2.4 : Requêtes SQL | **A** (50%) + **B** (50%) | Parallèle |
| 2.5 : Optimisation/Index | **A** | Solo |

**Répartition 2.4** :
- **A** : Recherche, agrégation, jointures complexes, sous-requêtes
- **B** : Tri, filtrage, statistiques utilisateurs, requêtes listes

#### PHASE 3 : Nettoyage et Import des Données
| Tâche | Responsable | Type |
|-------|-------------|------|
| 3.1 : Nettoyage dataset | **A** | Solo |
| 3.2 : Mapping relationnel | **A** | Solo |
| 3.3 : Import PostgreSQL | **A** | Solo |
| 3.4 : Validation import | **A + B** | Ensemble |

#### PHASE 4 : Application Python Qt6
| Tâche | Responsable | Type |
|-------|-------------|------|
| 4.1 : Configuration projet Python | **B** | Solo |
| 4.2 : Couche Base de Données | **A** | Solo |
| 4.3 : Modèles de données | **A** | Solo |
| 4.4 : Interface principale | **B** | Solo |
| 4.5 : Interface films (browser) | **B** | Solo |
| 4.6 : Interface détails film | **B** | Solo |
| 4.7 : Système notation | **B** | Solo |
| 4.8 : Système critiques | **B** | Solo |
| 4.9 : Système listes | **B** | Solo |
| 4.10 : Gestion utilisateur | **A** (auth) + **B** (UI) | Collaboration |
| 4.11 : Fonctionnalités avancées | **A** (stats) + **B** (UI) | Collaboration |
| 4.12 : Fichier principal | **B** | Solo |

**Répartition 4.10** :
- **A** : `models/user.py`, authentification, hash passwords, requêtes BDD
- **B** : `login_dialog.py`, `register_dialog.py`, `profile_page.py`

**Répartition 4.11** :
- **A** : Recherche avancée (requêtes SQL), statistiques (calculs)
- **B** : Interface recherche, graphiques matplotlib, export PDF/CSV

#### PHASE 5 : Tests et Validation
| Tâche | Responsable | Type |
|-------|-------------|------|
| 5.1 : Tests BDD | **A** | Solo |
| 5.2 : Tests application | **B** | Solo |
| 5.3 : Tests d'intégration | **A + B** | Ensemble |
| 5.4 : Validation académique | **A + B** | Ensemble |

#### PHASE 6 : Rapport Académique
| Tâche | Responsable | Type |
|-------|-------------|------|
| 6.1 : Structure rapport | **A + B** | Ensemble |
| 6.2 : Introduction | **B** | Solo |
| 6.3 : Modèle Conceptuel | **A** | Solo |
| 6.4 : Dépendances Fonctionnelles | **A** | Solo |
| 6.5 : Normalisation | **A** | Solo |
| 6.6 : Schéma Relationnel | **A** | Solo |
| 6.7 : Scripts SQL | **A** | Solo |
| 6.8 : Application Python | **B** | Solo |
| 6.9 : Difficultés et Solutions | **A + B** | Ensemble |
| 6.10 : Contribution des Membres | **A + B** | Ensemble |
| 6.11 : Conclusion | **B** | Solo |
| 6.12 : Finalisation rapport | **A + B** | Ensemble |

#### PHASE 7 : Livraison et Documentation
| Tâche | Responsable | Type |
|-------|-------------|------|
| 7.1 : README.md | **B** | Solo |
| 7.2 : INSTALL.md | **B** | Solo |
| 7.3 : Arborescence projet | **A + B** | Ensemble |
| 7.4 : Script installation | **A** | Solo |
| 7.5 : Dépôt GitLab | **B** | Solo |
| 7.6 : Vérification finale | **A + B** | Ensemble |
| 7.7 : Démonstration | **A + B** | Ensemble |

#### PHASE 8 : Améliorations (OPTIONNEL)
| Tâche | Responsable | Type |
|-------|-------------|------|
| 8.1 : Fonctionnalités bonus | Selon compétences | Flexible |
| 8.2 : Optimisations | **A** | Solo |
| 8.3 : Documentation avancée | **B** | Solo |

### 📊 Répartition de la Charge de Travail

| Personne | Phases principales | % Estimation |
|----------|-------------------|--------------|
| **A** | BDD (100%), Backend (70%), Rapport BDD (100%) | ~50% |
| **B** | Frontend (100%), UI/UX (100%), Rapport App (100%) | ~50% |

### 🤝 Points de Synchronisation Obligatoires

1. **Après Phase 1** : Validation commune du modèle conceptuel et relationnel
2. **Après Phase 2** : A présente la BDD et les requêtes à B
3. **Pendant Phase 4** : Réunions régulières pour intégration backend-frontend
4. **Phase 5** : Tests croisés (A teste UI de B, B teste BDD de A)
5. **Phase 6** : Relecture croisée du rapport
6. **Phase 7** : Validation finale ensemble avant livraison

### 💬 Communication Recommandée

- **Daily check-in** : 10 min par jour pour synchroniser l'avancement
- **Session de travail commune** : 2-3h par semaine pour les tâches "Ensemble"
- **Partage de code** : Commits réguliers sur GitLab avec branches séparées
- **Documentation** : Commenter le code pour faciliter la collaboration

### ⚠️ Points d'Attention

**Pour A (BDD/Backend)** :
- Documenter les requêtes SQL pour que B puisse les utiliser
- Créer des fonctions Python claires dans `database/queries.py`
- Fournir des exemples d'utilisation pour chaque fonction

**Pour B (Frontend/UI)** :
- Communiquer les besoins en requêtes SQL à A
- Tester régulièrement avec la vraie BDD
- Faire des captures d'écran pour le rapport au fur et à mesure

---

## 🎯 PHASE 1 : Analyse et Conception (Semaine 1)

### Tâche 1.1 : Analyser le dataset Letterboxd
- [ ] Télécharger le dataset depuis https://huggingface.co/datasets/pkchwy/letterboxd-all-movie-data
- [ ] Examiner la structure des données (format, colonnes, types)
- [ ] Identifier les colonnes pertinentes pour le projet
- [ ] Détecter les données manquantes, doublons, incohérences
- [ ] Documenter les observations dans un fichier `DATASET_ANALYSIS.md`

### Tâche 1.2 : Définir les fonctionnalités de l'application
- [ ] Lister les fonctionnalités essentielles :
  - Consultation de films (recherche, filtres, détails)
  - Système de notation (0-5 étoiles)
  - Rédaction de critiques
  - Création de listes personnalisées
  - Gestion de compte utilisateur
  - Suivi d'autres utilisateurs (optionnel)
- [ ] Prioriser les fonctionnalités (MVP vs Nice-to-have)
- [ ] Documenter les cas d'utilisation principaux

### Tâche 1.3 : Créer le Modèle Conceptuel de Données (MCD)
- [ ] Identifier les entités principales (Film, Utilisateur, Critique, Liste, etc.)
- [ ] Définir les attributs de chaque entité
- [ ] Identifier les relations et leurs cardinalités
- [ ] Dessiner le diagramme entité-relation (ER)
- [ ] Valider la cohérence du modèle conceptuel

### Tâche 1.4 : Établir les Dépendances Fonctionnelles (DF)
- [ ] Pour chaque entité, lister toutes les dépendances fonctionnelles
- [ ] Identifier les clés candidates pour chaque relation
- [ ] Documenter les DF dans un tableau clair
- [ ] Vérifier l'exhaustivité des dépendances

### Tâche 1.5 : Normalisation du Modèle
- [ ] Vérifier la 1ère forme normale (1NF) - atomicité des attributs
- [ ] Appliquer la 2ème forme normale (2NF) - éliminer dépendances partielles
- [ ] Appliquer la 3ème forme normale (3NF) - éliminer dépendances transitives
- [ ] Vérifier la forme normale de Boyce-Codd (BCNF)
- [ ] Documenter chaque étape de normalisation avec justifications
- [ ] Créer le schéma relationnel normalisé final

### Tâche 1.6 : Définir les Clés et Contraintes
- [ ] Définir les clés primaires pour chaque table
- [ ] Identifier toutes les clés étrangères
- [ ] Définir les contraintes d'intégrité (NOT NULL, UNIQUE, CHECK)
- [ ] Planifier les index pour optimiser les performances
- [ ] Documenter toutes les contraintes dans un schéma

---

## 🗄️ PHASE 2 : Base de Données PostgreSQL (Semaine 2)

### Tâche 2.1 : Installer et configurer PostgreSQL
- [ ] Vérifier l'installation de PostgreSQL (version 12+)
- [ ] Créer la base de données `letterboxd_db`
- [ ] Configurer un utilisateur dédié avec permissions appropriées
- [ ] Tester la connexion à la base de données

### Tâche 2.2 : Écrire les scripts SQL de création
- [ ] Créer le fichier `schema.sql` avec :
  - Commandes DROP TABLE IF EXISTS (pour réinitialisation)
  - Création de toutes les tables dans le bon ordre
  - Définition de toutes les clés primaires
  - Définition de toutes les clés étrangères
  - Toutes les contraintes d'intégrité
- [ ] Créer le fichier `indexes.sql` pour les index de performance
- [ ] Ajouter des commentaires explicatifs dans les scripts
- [ ] Tester l'exécution des scripts SQL

### Tâche 2.3 : Créer les scripts de données de test
- [ ] Créer le fichier `seed_data.sql` avec des données de test manuelles
- [ ] Insérer au minimum :
  - 5-10 utilisateurs de test
  - 20-30 films variés
  - Critiques et notes associées
  - Quelques listes personnalisées
- [ ] Vérifier l'intégrité référentielle des données de test

### Tâche 2.4 : Développer les requêtes SQL principales
- [ ] Créer le fichier `queries.sql` avec toutes les requêtes :
  - **Recherche** : films par titre, année, genre, réalisateur
  - **Agrégation** : moyenne des notes par film
  - **Tri** : films les mieux notés, plus récents, plus populaires
  - **Filtrage** : films par genre, décennie, durée
  - **Utilisateurs** : critiques d'un utilisateur, listes créées
  - **Statistiques** : nombre de critiques par film, films les plus listés
  - **Jointures complexes** : films avec leurs critiques et notes
  - **Sous-requêtes** : films jamais notés, utilisateurs les plus actifs
- [ ] Tester et optimiser chaque requête
- [ ] Documenter le but de chaque requête

### Tâche 2.5 : Optimisation et Indexation
- [ ] Analyser les plans d'exécution (EXPLAIN ANALYZE)
- [ ] Créer des index sur :
  - Colonnes de recherche fréquentes (titre, année)
  - Clés étrangères
  - Colonnes de tri (note moyenne, date de sortie)
- [ ] Tester l'amélioration des performances
- [ ] Documenter les choix d'indexation

---

## 🧹 PHASE 3 : Nettoyage et Import des Données (Semaine 2-3)

### Tâche 3.1 : Analyser et nettoyer le dataset
- [ ] Créer le script Python `data_cleaning.py`
- [ ] Charger le dataset dans pandas
- [ ] Nettoyer les données :
  - Supprimer les doublons
  - Gérer les valeurs manquantes
  - Normaliser les formats (dates, durées)
  - Valider les types de données
  - Corriger les encodages de caractères
- [ ] Extraire et séparer les genres, réalisateurs, acteurs
- [ ] Sauvegarder les données nettoyées en CSV

### Tâche 3.2 : Mapper les données au schéma relationnel
- [ ] Créer le script Python `data_mapping.py`
- [ ] Transformer les données en fonction du schéma :
  - Séparer en tables distinctes (Films, Genres, Réalisateurs, etc.)
  - Générer les clés primaires et étrangères
  - Créer les tables de liaison (many-to-many)
- [ ] Exporter chaque table en CSV distinct

### Tâche 3.3 : Importer les données dans PostgreSQL
- [ ] Créer le script Python `data_import.py`
- [ ] Se connecter à PostgreSQL avec psycopg2
- [ ] Importer les données dans l'ordre correct :
  - D'abord les tables sans dépendances
  - Ensuite les tables avec clés étrangères
- [ ] Gérer les erreurs d'import et les enregistrer dans un log
- [ ] Vérifier le nombre de lignes importées par table
- [ ] Valider l'intégrité référentielle après import

### Tâche 3.4 : Valider l'import des données
- [ ] Exécuter des requêtes de vérification :
  - Compter les enregistrements par table
  - Vérifier l'absence de valeurs NULL non autorisées
  - Tester les jointures entre tables
- [ ] Créer un rapport d'import avec statistiques
- [ ] Corriger les éventuels problèmes détectés

---

## 🖥️ PHASE 4 : Application Python Qt6 (Semaine 3-4)

### Tâche 4.1 : Configuration du projet Python
- [ ] Créer l'environnement virtuel Python
- [ ] Installer les dépendances :
  - PyQt6
  - psycopg2 ou psycopg2-binary
  - python-dotenv (pour config)
- [ ] Créer le fichier `requirements.txt`
- [ ] Créer la structure de dossiers :
  ```
  /src
    /gui         (interfaces Qt6)
    /database    (connexion et requêtes)
    /models      (classes métier)
    /utils       (utilitaires)
  /config        (fichiers de configuration)
  /data          (datasets et CSV)
  /sql           (scripts SQL)
  ```

### Tâche 4.2 : Développer la couche Base de Données
- [ ] Créer le module `database/connection.py` :
  - Classe de gestion de connexion PostgreSQL
  - Pool de connexions si nécessaire
  - Gestion des erreurs de connexion
- [ ] Créer le module `database/queries.py` :
  - Fonctions pour toutes les requêtes SQL
  - Utilisation de requêtes paramétrées (protection SQL injection)
  - Gestion des transactions
- [ ] Créer le fichier `config/.env.example` pour la configuration
- [ ] Tester la connexion et les requêtes

### Tâche 4.3 : Développer les modèles de données
- [ ] Créer `models/film.py` (classe Film)
- [ ] Créer `models/user.py` (classe User)
- [ ] Créer `models/review.py` (classe Review)
- [ ] Créer `models/list.py` (classe MovieList)
- [ ] Implémenter les méthodes CRUD pour chaque modèle

### Tâche 4.4 : Créer l'interface principale (Main Window)
- [ ] Créer `gui/main_window.py`
- [ ] Implémenter la fenêtre principale avec :
  - Menu de navigation (Films, Critiques, Listes, Profil)
  - Barre de recherche
  - Zone d'affichage principale
  - Barre de statut
- [ ] Appliquer un style cohérent (QSS ou thème)

### Tâche 4.5 : Créer l'interface de consultation des films
- [ ] Créer `gui/movies_browser.py`
- [ ] Implémenter :
  - Liste/grille de films avec pagination
  - Filtres (genre, année, note)
  - Tri (titre, date, note moyenne)
  - Barre de recherche en temps réel
- [ ] Afficher les informations de chaque film :
  - Titre, année, durée, genres
  - Note moyenne et nombre de critiques
  - Affiche/poster si disponible

### Tâche 4.6 : Créer l'interface de détails d'un film
- [ ] Créer `gui/movie_detail.py`
- [ ] Afficher toutes les informations du film
- [ ] Afficher la liste des critiques
- [ ] Ajouter un bouton pour noter le film
- [ ] Ajouter un bouton pour écrire une critique
- [ ] Ajouter un bouton pour ajouter à une liste

### Tâche 4.7 : Créer le système de notation
- [ ] Créer `gui/rating_widget.py`
- [ ] Implémenter un widget d'étoiles cliquable
- [ ] Enregistrer la note dans la base de données
- [ ] Mettre à jour la note moyenne du film en temps réel

### Tâche 4.8 : Créer le système de critiques
- [ ] Créer `gui/review_dialog.py`
- [ ] Formulaire de rédaction de critique :
  - Zone de texte multiligne
  - Note associée (optionnel)
  - Date automatique
- [ ] Enregistrer la critique dans la base
- [ ] Afficher les critiques avec mise en forme

### Tâche 4.9 : Créer le système de listes personnalisées
- [ ] Créer `gui/lists_manager.py`
- [ ] Fonctionnalités :
  - Créer une nouvelle liste (nom, description)
  - Afficher toutes les listes de l'utilisateur
  - Ajouter/retirer des films d'une liste
  - Supprimer une liste
  - Partager une liste (optionnel)

### Tâche 4.10 : Créer le système de gestion utilisateur
- [ ] Créer `gui/login_dialog.py` (connexion)
- [ ] Créer `gui/register_dialog.py` (inscription)
- [ ] Créer `gui/profile_page.py` (profil utilisateur) :
  - Afficher les statistiques (nombre de films vus, critiques)
  - Historique des notes et critiques
  - Listes créées
- [ ] Implémenter l'authentification simple (hash du mot de passe)

### Tâche 4.11 : Ajouter les fonctionnalités avancées
- [ ] Implémenter la recherche avancée multi-critères
- [ ] Ajouter des statistiques utilisateur (graphiques avec matplotlib)
- [ ] Implémenter l'export de listes (CSV/PDF)
- [ ] Ajouter un système de recommandation simple (optionnel)

### Tâche 4.12 : Créer le fichier principal d'exécution
- [ ] Créer `main.py` :
  - Point d'entrée de l'application
  - Initialisation de Qt6
  - Vérification de la connexion BDD
  - Lancement de la fenêtre principale
- [ ] Gérer les erreurs au démarrage
- [ ] Ajouter un splash screen (optionnel)

---

## 🧪 PHASE 5 : Tests et Validation (Semaine 4)

### Tâche 5.1 : Tests de la base de données
- [ ] Tester toutes les contraintes d'intégrité
- [ ] Tester les cascades de suppression
- [ ] Vérifier les performances des requêtes (EXPLAIN ANALYZE)
- [ ] Tester avec un volume de données important
- [ ] Documenter les résultats des tests

### Tâche 5.2 : Tests de l'application Python
- [ ] Tester toutes les fonctionnalités principales :
  - Connexion/Inscription
  - Recherche de films
  - Notation et critiques
  - Création et gestion de listes
- [ ] Tester la gestion des erreurs :
  - Connexion BDD perdue
  - Entrées utilisateur invalides
  - Opérations concurrentes
- [ ] Tester sur un poste de TP (environnement cible)

### Tâche 5.3 : Tests d'intégration
- [ ] Scénario complet utilisateur de bout en bout
- [ ] Vérifier la cohérence données GUI ↔ BDD
- [ ] Tester avec plusieurs utilisateurs simultanés
- [ ] Vérifier les transactions et rollbacks

### Tâche 5.4 : Validation académique
- [ ] Vérifier que tous les livrables sont présents
- [ ] Vérifier la conformité avec les exigences du projet
- [ ] Relire les consignes pour ne rien oublier
- [ ] Préparer les éléments de démonstration

---

## 📝 PHASE 6 : Rapport Académique (Semaine 4-5)

### Tâche 6.1 : Structure et squelette du rapport
- [ ] Créer le document LaTeX ou Word
- [ ] Définir la structure complète :
  1. Page de garde
  2. Sommaire
  3. Introduction
  4. Modèle conceptuel de données
  5. Dépendances fonctionnelles
  6. Normalisation
  7. Schéma relationnel final
  8. Scripts SQL
  9. Application Python
  10. Difficultés rencontrées
  11. Contribution des membres
  12. Conclusion
  13. Annexes
- [ ] Préparer les espaces pour les captures d'écran

### Tâche 6.2 : Rédiger l'Introduction (1 page)
- [ ] Contexte du projet
- [ ] Objectifs visés
- [ ] Fonctionnalités implémentées
- [ ] Technologies utilisées
- [ ] Organisation du rapport

### Tâche 6.3 : Rédiger le Modèle Conceptuel (2 pages)
- [ ] Présenter le diagramme entité-relation
- [ ] Décrire chaque entité et ses attributs
- [ ] Expliquer les relations et cardinalités
- [ ] Justifier les choix de modélisation

### Tâche 6.4 : Rédiger les Dépendances Fonctionnelles (1-2 pages)
- [ ] Lister toutes les DF par relation
- [ ] Présenter sous forme de tableau
- [ ] Identifier les clés candidates
- [ ] Expliquer la démarche d'identification

### Tâche 6.5 : Rédiger la Normalisation (2-3 pages)
- [ ] Expliquer la 1NF avec exemples
- [ ] Expliquer la 2NF avec décompositions si nécessaire
- [ ] Expliquer la 3NF avec décompositions si nécessaire
- [ ] Vérifier et justifier la BCNF
- [ ] Montrer les transformations étape par étape

### Tâche 6.6 : Présenter le Schéma Relationnel Final (1 page)
- [ ] Diagramme relationnel complet
- [ ] Liste de toutes les tables avec attributs
- [ ] Clés primaires et étrangères clairement indiquées
- [ ] Contraintes d'intégrité

### Tâche 6.7 : Documenter les Scripts SQL (2 pages)
- [ ] Présenter les scripts de création (extraits importants)
- [ ] Expliquer les contraintes implémentées
- [ ] Présenter les index créés et justifier
- [ ] Montrer quelques requêtes SQL clés avec résultats

### Tâche 6.8 : Décrire l'Application Python (2 pages)
- [ ] Architecture de l'application
- [ ] Diagramme de classes (si pertinent)
- [ ] Description des modules principaux
- [ ] Captures d'écran de l'interface
- [ ] Exemples de code significatifs

### Tâche 6.9 : Rédiger Difficultés et Solutions (1 page)
- [ ] Lister les problèmes rencontrés
- [ ] Expliquer les solutions apportées
- [ ] Mentionner les optimisations réalisées
- [ ] Proposer des améliorations futures

### Tâche 6.10 : Rédiger Contribution des Membres (0.5 page)
- [ ] Tableau de répartition des tâches
- [ ] Pourcentage de contribution
- [ ] Rôles de chacun

### Tâche 6.11 : Rédiger la Conclusion (0.5 page)
- [ ] Synthèse du travail réalisé
- [ ] Compétences acquises
- [ ] Résultats obtenus
- [ ] Perspectives d'amélioration

### Tâche 6.12 : Finaliser le rapport
- [ ] Numéroter toutes les pages
- [ ] Vérifier la cohérence du sommaire
- [ ] Relire et corriger orthographe/grammaire
- [ ] Vérifier la qualité des captures d'écran
- [ ] Vérifier que le rapport fait 10-15 pages
- [ ] Exporter en PDF

---

## 📦 PHASE 7 : Livraison et Documentation (Semaine 5)

### Tâche 7.1 : Créer le README.md complet
- [ ] Titre et description du projet
- [ ] Prérequis (PostgreSQL, Python 3.x, dépendances)
- [ ] Instructions d'installation étape par étape
- [ ] Configuration de la base de données
- [ ] Configuration de l'application
- [ ] Guide d'utilisation
- [ ] Captures d'écran
- [ ] Architecture du projet (arborescence)
- [ ] Crédits et auteurs

### Tâche 7.2 : Créer le fichier INSTALL.md
- [ ] Guide d'installation détaillé pour les postes de TP
- [ ] Commandes exactes à exécuter
- [ ] Configuration PostgreSQL
- [ ] Création de l'environnement virtuel
- [ ] Installation des dépendances
- [ ] Import des données
- [ ] Lancement de l'application

### Tâche 7.3 : Organiser l'arborescence du projet
```
letterboxd-project/
├── README.md
├── INSTALL.md
├── requirements.txt
├── .env.example
├── main.py
├── src/
│   ├── gui/
│   ├── database/
│   ├── models/
│   └── utils/
├── sql/
│   ├── schema.sql
│   ├── indexes.sql
│   ├── queries.sql
│   └── seed_data.sql
├── data/
│   ├── cleaning/
│   └── processed/
├── scripts/
│   ├── data_cleaning.py
│   ├── data_mapping.py
│   └── data_import.py
├── docs/
│   ├── rapport.pdf
│   ├── diagrams/
│   └── screenshots/
└── tests/
```
- [ ] Vérifier l'organisation
- [ ] Nettoyer les fichiers inutiles
- [ ] Vérifier que tous les chemins sont corrects

### Tâche 7.4 : Créer un script d'installation automatisé
- [ ] Créer `setup.sh` (Linux/Mac) ou `setup.bat` (Windows)
- [ ] Automatiser :
  - Création de l'environnement virtuel
  - Installation des dépendances
  - Création de la base de données
  - Import du schéma SQL
  - Import des données
- [ ] Tester le script sur un système propre

### Tâche 7.5 : Préparer le dépôt GitLab
- [ ] Initialiser le dépôt Git
- [ ] Créer un `.gitignore` approprié (venv, __pycache__, .env, etc.)
- [ ] Faire des commits atomiques et bien nommés
- [ ] Créer des branches si nécessaire (dev, feature/...)
- [ ] Pousser sur GitLab
- [ ] Configurer le projet en privé
- [ ] Ajouter les membres de l'équipe
- [ ] Vérifier que tout est accessible

### Tâche 7.6 : Vérification finale
- [ ] Cloner le projet dans un nouveau dossier
- [ ] Suivre le README pour installer
- [ ] Vérifier que l'application fonctionne
- [ ] Tester toutes les fonctionnalités principales
- [ ] Vérifier que le rapport est complet
- [ ] Vérifier tous les livrables obligatoires

### Tâche 7.7 : Préparer la démonstration
- [ ] Préparer un scénario de démonstration
- [ ] Préparer des données de démonstration intéressantes
- [ ] Anticiper les questions possibles
- [ ] S'entraîner à présenter le projet

---

## 🎁 PHASE 8 : Améliorations pour Excellence (Optionnel)

### Tâche 8.1 : Fonctionnalités bonus
- [ ] Système de recommandation basique (films similaires)
- [ ] Statistiques avancées avec graphiques
- [ ] Export de données (PDF, CSV)
- [ ] Mode sombre pour l'interface
- [ ] Internationalisation (FR/EN)

### Tâche 8.2 : Optimisations avancées
- [ ] Mise en cache des requêtes fréquentes
- [ ] Pagination optimisée
- [ ] Lazy loading des images
- [ ] Compression des données

### Tâche 8.3 : Documentation technique avancée
- [ ] Diagrammes UML supplémentaires
- [ ] Documentation du code (docstrings)
- [ ] API documentation
- [ ] Guide de contribution

---

## ✅ Checklist Finale de Livraison

### Livrables obligatoires
- [ ] Base PostgreSQL complète et fonctionnelle
- [ ] Script Python principal exécutable sur postes de TP
- [ ] Requêtes SQL propres et efficaces
- [ ] Modèle relationnel normalisé (3NF/BCNF) documenté
- [ ] Rapport PDF 10-15 pages complet
- [ ] Projet GitLab privé avec README soigné

### Contenu du rapport (vérification)
- [ ] Tables et attributs
- [ ] Dépendances fonctionnelles
- [ ] Normalisation avec justifications
- [ ] Clés primaires/candidates/étrangères
- [ ] Toutes les requêtes SQL utilisées
- [ ] Description de l'application Python
- [ ] Difficultés rencontrées
- [ ] Contribution de chaque membre

### Qualité du code
- [ ] Code commenté et lisible
- [ ] Pas de code mort ou commenté
- [ ] Conventions de nommage respectées
- [ ] Gestion d'erreurs appropriée
- [ ] Sécurité (pas de SQL injection)

### Tests finaux
- [ ] Installation sur un poste de TP vierge réussie
- [ ] Toutes les fonctionnalités testées
- [ ] Performance acceptable avec gros volume de données
- [ ] Pas d'erreurs ni de warnings

---

## 📊 Estimation des Durées

| Phase | Durée estimée | Priorité |
|-------|---------------|----------|
| Phase 1 : Conception | 5-7 jours | Critique |
| Phase 2 : SQL | 3-4 jours | Critique |
| Phase 3 : Import données | 3-4 jours | Critique |
| Phase 4 : Application Qt6 | 7-10 jours | Critique |
| Phase 5 : Tests | 2-3 jours | Haute |
| Phase 6 : Rapport | 4-5 jours | Critique |
| Phase 7 : Livraison | 2-3 jours | Critique |
| Phase 8 : Bonus | Variable | Basse |

**Total estimé : 4-5 semaines de travail**

---

## 💡 Conseils pour la Meilleure Note

1. **Rigueur académique** : Justifiez tous vos choix (normalisation, index, etc.)
2. **Propreté du code** : Code lisible, commenté, organisé
3. **Documentation complète** : README détaillé, rapport soigné
4. **Tests approfondis** : Démontrez que tout fonctionne
5. **Qualité visuelle** : Interface Qt6 claire et ergonomique
6. **Volume de données** : Importez vraiment des milliers de lignes
7. **Requêtes variées** : Montrez différents types de requêtes SQL
8. **Optimisation** : Justifiez vos choix d'index
9. **Respect des consignes** : Vérifiez tous les points du cahier des charges
10. **Présentation** : Préparez une démonstration fluide et professionnelle

---

## 📞 Points de Contrôle Suggérés

- **Fin Semaine 1** : Modèle relationnel validé, dépendances et normalisation complètes
- **Fin Semaine 2** : Base PostgreSQL créée, données importées
- **Fin Semaine 3** : Application Qt6 fonctionnelle (MVP)
- **Fin Semaine 4** : Application complète, tests réalisés, rapport à 50%
- **Fin Semaine 5** : Rapport finalisé, livraison prête

---

**Bonne chance pour ce projet ! 🚀**
