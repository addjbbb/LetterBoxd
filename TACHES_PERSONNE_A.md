# 👤 Tâches - Personne A (Expert BDD & Backend)

**Rôle** : Responsable de la base de données, du backend et de la partie SQL du projet

---

## 📋 VOS RESPONSABILITÉS PRINCIPALES

1. **Conception de la base de données** (MCD, normalisation, DF)
2. **Scripts SQL** (création tables, requêtes, optimisation)
3. **Import des données** (nettoyage, mapping, import)
4. **Couche backend Python** (connexion BDD, modèles, requêtes)
5. **Partie BDD du rapport** (50% du rapport)

---

## ✅ VOS TÂCHES PAR PHASE

### PHASE 1 : Analyse et Conception

- [ ] **1.1** : Télécharger et analyser le dataset Letterboxd
  - Examiner structure, colonnes, types de données
  - Identifier données manquantes et incohérences
  - Documenter dans `DATASET_ANALYSIS.md`

- [ ] **1.2** : Définir les fonctionnalités (AVEC B)
  - Réunion commune pour lister les fonctionnalités
  - Prioriser MVP vs Nice-to-have

- [ ] **1.3** : Créer le Modèle Conceptuel de Données (MCD)
  - Identifier toutes les entités (Film, User, Review, List...)
  - Définir attributs et relations
  - Dessiner le diagramme ER
  - **Faire valider par B**

- [ ] **1.4** : Établir les Dépendances Fonctionnelles
  - Lister toutes les DF pour chaque relation
  - Identifier les clés candidates
  - Créer tableau de documentation

- [ ] **1.5** : Normalisation (1NF → 2NF → 3NF → BCNF)
  - Appliquer chaque forme normale
  - Documenter chaque transformation
  - Justifier tous les choix
  - **Faire valider par B**

- [ ] **1.6** : Définir Clés et Contraintes
  - Clés primaires et étrangères
  - Contraintes d'intégrité (NOT NULL, UNIQUE, CHECK)
  - Planifier les index

---

### PHASE 2 : Base de Données PostgreSQL

- [ ] **2.1** : Installer et configurer PostgreSQL
  - Vérifier installation PostgreSQL 12+
  - Créer la base `letterboxd_db`
  - Configurer utilisateur avec permissions

- [ ] **2.2** : Écrire scripts SQL de création
  - Créer `schema.sql` (DROP + CREATE toutes tables)
  - Créer `indexes.sql` (tous les index)
  - Ajouter commentaires explicatifs
  - Tester l'exécution

- [ ] **2.3** : Créer données de test
  - Créer `seed_data.sql`
  - Insérer 5-10 users, 20-30 films
  - Vérifier intégrité référentielle

- [ ] **2.4** : Développer requêtes SQL (VOTRE PART - 50%)
  - Requêtes de **recherche** (titre, année, genre, réalisateur)
  - Requêtes d'**agrégation** (moyenne notes, COUNT, SUM)
  - **Jointures complexes** (films + critiques + notes)
  - **Sous-requêtes** (films jamais notés, users actifs)
  - Créer fichier `queries.sql` avec vos requêtes
  - Documenter chaque requête

- [ ] **2.5** : Optimisation et Indexation
  - Analyser plans d'exécution (EXPLAIN ANALYZE)
  - Créer index sur colonnes critiques
  - Tester amélioration des performances
  - Documenter choix d'indexation

**📤 LIVRABLE** : Présenter la BDD et les requêtes à B

---

### PHASE 3 : Nettoyage et Import des Données

- [ ] **3.1** : Analyser et nettoyer le dataset
  - Créer `data_cleaning.py`
  - Charger dataset avec pandas
  - Supprimer doublons, gérer valeurs manquantes
  - Normaliser formats (dates, durées)
  - Extraire genres, réalisateurs, acteurs
  - Sauvegarder CSV nettoyés

- [ ] **3.2** : Mapper les données au schéma relationnel
  - Créer `data_mapping.py`
  - Transformer selon schéma relationnel
  - Générer clés primaires/étrangères
  - Créer tables de liaison (many-to-many)
  - Exporter chaque table en CSV

- [ ] **3.3** : Importer dans PostgreSQL
  - Créer `data_import.py`
  - Se connecter avec psycopg2
  - Importer dans le bon ordre (sans deps → avec deps)
  - Gérer erreurs et créer logs
  - Vérifier nombre de lignes importées

- [ ] **3.4** : Valider l'import (AVEC B)
  - Exécuter requêtes de vérification
  - Créer rapport d'import
  - Corriger problèmes détectés

---

### PHASE 4 : Application Python Qt6

- [ ] **4.2** : Développer la couche Base de Données
  - Créer `database/connection.py`
    - Classe de gestion connexion PostgreSQL
    - Pool de connexions
    - Gestion d'erreurs
  - Créer `database/queries.py`
    - Fonctions pour toutes les requêtes SQL
    - Requêtes paramétrées (anti-SQL injection)
    - Gestion des transactions
  - Créer `config/.env.example`
  - **Documenter pour que B puisse utiliser facilement**

- [ ] **4.3** : Développer les modèles de données
  - Créer `models/film.py` (classe Film + CRUD)
  - Créer `models/user.py` (classe User + CRUD)
  - Créer `models/review.py` (classe Review + CRUD)
  - Créer `models/list.py` (classe MovieList + CRUD)

- [ ] **4.10** : Gestion utilisateur (VOTRE PART)
  - Créer `models/user.py` (si pas fait en 4.3)
  - Implémenter authentification
  - Hash des mots de passe (bcrypt ou hashlib)
  - Requêtes BDD pour login/register
  - **Coordonner avec B pour l'UI**

- [ ] **4.11** : Fonctionnalités avancées (VOTRE PART)
  - Recherche avancée multi-critères (requêtes SQL complexes)
  - Statistiques utilisateur (calculs, agrégations SQL)
  - **Coordonner avec B pour l'affichage**

---

### PHASE 5 : Tests et Validation

- [ ] **5.1** : Tests de la base de données
  - Tester toutes les contraintes d'intégrité
  - Tester cascades de suppression
  - Vérifier performances (EXPLAIN ANALYZE)
  - Tester avec gros volume de données
  - Documenter résultats

- [ ] **5.3** : Tests d'intégration (AVEC B)
  - Scénario utilisateur complet
  - Vérifier cohérence GUI ↔ BDD

- [ ] **5.4** : Validation académique (AVEC B)
  - Vérifier tous les livrables
  - Relire les consignes

---

### PHASE 6 : Rapport Académique

- [ ] **6.1** : Structure rapport (AVEC B)
  - Définir structure commune
  - Répartir les sections

- [ ] **6.3** : Rédiger Modèle Conceptuel (2 pages)
  - Présenter diagramme ER
  - Décrire entités et attributs
  - Expliquer relations et cardinalités
  - Justifier choix de modélisation

- [ ] **6.4** : Rédiger Dépendances Fonctionnelles (1-2 pages)
  - Lister toutes les DF
  - Tableau récapitulatif
  - Identifier clés candidates

- [ ] **6.5** : Rédiger Normalisation (2-3 pages)
  - Expliquer 1NF, 2NF, 3NF, BCNF
  - Montrer transformations étape par étape
  - Justifier chaque décomposition

- [ ] **6.6** : Présenter Schéma Relationnel Final (1 page)
  - Diagramme relationnel complet
  - Liste tables avec attributs
  - Clés primaires/étrangères

- [ ] **6.7** : Documenter Scripts SQL (2 pages)
  - Scripts de création (extraits)
  - Expliquer contraintes
  - Présenter index et justifier
  - Montrer requêtes SQL clés avec résultats

- [ ] **6.9** : Difficultés et Solutions (AVEC B)
  - Vos difficultés BDD/Backend
  - Solutions apportées

- [ ] **6.10** : Contribution des Membres (AVEC B)
  - Tableau de répartition
  - Pourcentages

- [ ] **6.12** : Finalisation rapport (AVEC B)
  - Relecture complète
  - Vérification cohérence

---

### PHASE 7 : Livraison et Documentation

- [ ] **7.3** : Arborescence projet (AVEC B)
  - Vérifier organisation
  - Nettoyer fichiers inutiles

- [ ] **7.4** : Script d'installation automatisé
  - Créer `setup.sh` ou `setup.bat`
  - Automatiser création venv, install deps
  - Automatiser création BDD, import schéma
  - Automatiser import données
  - Tester sur système propre

- [ ] **7.6** : Vérification finale (AVEC B)
  - Cloner projet dans nouveau dossier
  - Suivre README et tester

- [ ] **7.7** : Préparer démonstration (AVEC B)
  - Préparer scénario de démo
  - Anticiper questions

---

### PHASE 8 : Améliorations (OPTIONNEL)

- [ ] **8.2** : Optimisations avancées
  - Mise en cache requêtes
  - Pagination optimisée
  - Compression données

---

## 🎯 PRIORITÉS ET DEADLINES

| Phase | Votre deadline | Critique |
|-------|----------------|----------|
| Phase 1 | Fin Semaine 1 | ⚠️ CRITIQUE |
| Phase 2 | Fin Semaine 2 | ⚠️ CRITIQUE |
| Phase 3 | Milieu Semaine 3 | ⚠️ CRITIQUE |
| Phase 4 | Fin Semaine 3 | ⚠️ CRITIQUE |
| Phase 5 | Semaine 4 | Haute |
| Phase 6 | Semaine 4-5 | ⚠️ CRITIQUE |
| Phase 7 | Fin Semaine 5 | ⚠️ CRITIQUE |

---

## 📞 POINTS DE SYNCHRONISATION AVEC B

1. **Après Phase 1** : Présenter et valider le MCD ensemble
2. **Après Phase 2** : Présenter la BDD et montrer comment utiliser vos fonctions Python
3. **Pendant Phase 4** : Réunions régulières (2-3 fois/semaine) pour l'intégration
4. **Phase 5** : Tests croisés (tester l'UI de B)
5. **Phase 6** : Relecture croisée du rapport
6. **Phase 7** : Validation finale

---

## 💡 CONSEILS SPÉCIFIQUES POUR VOUS

1. **Documentation** : Commentez TOUT votre code SQL et Python
2. **Exemples** : Créez des exemples d'utilisation de vos fonctions pour B
3. **Communication** : Si B a besoin d'une nouvelle requête, ajoutez-la rapidement
4. **Anticipation** : Pensez aux requêtes dont B aura besoin pour l'UI
5. **Performance** : Optimisez vos requêtes, B va les appeler souvent
6. **Sécurité** : Utilisez TOUJOURS des requêtes paramétrées
7. **Tests** : Testez chaque requête avant de la donner à B

---

## 📚 RESSOURCES UTILES

- [Documentation PostgreSQL](https://www.postgresql.org/docs/)
- [Normalisation BDD](https://en.wikipedia.org/wiki/Database_normalization)
- [psycopg2 documentation](https://www.psycopg.org/docs/)
- [pandas documentation](https://pandas.pydata.org/docs/)

---

## ✅ CHECKLIST AVANT DE PASSER À B

Avant de livrer quelque chose à B, vérifiez :
- [ ] Le code est commenté et documenté
- [ ] Les fonctions sont testées et fonctionnent
- [ ] Vous avez créé des exemples d'utilisation
- [ ] Les requêtes SQL sont optimisées
- [ ] Les erreurs sont gérées proprement
- [ ] Vous avez mis à jour le README si nécessaire

**Bon courage ! 🚀**
