# 👤 Tâches - Personne B (Expert Frontend & UI/UX)

**Rôle** : Responsable de l'application Qt6, des interfaces graphiques et de l'expérience utilisateur

---

## 📋 VOS RESPONSABILITÉS PRINCIPALES

1. **Application Python Qt6** (toutes les interfaces graphiques)
2. **Expérience utilisateur** (ergonomie, design, navigation)
3. **Documentation utilisateur** (README, INSTALL, guides)
4. **Partie Application du rapport** (50% du rapport)
5. **Tests de l'interface** et validation utilisateur

---

## ✅ VOS TÂCHES PAR PHASE

### PHASE 1 : Analyse et Conception

- [ ] **1.2** : Définir les fonctionnalités (AVEC A)
  - Réunion commune pour lister les fonctionnalités
  - Prioriser MVP vs Nice-to-have
  - Penser à l'expérience utilisateur

- [ ] **Valider le MCD de A**
  - Comprendre le modèle de données
  - Vérifier qu'il correspond aux besoins UI
  - Suggérer des ajustements si nécessaire

---

### PHASE 2 : Base de Données PostgreSQL

- [ ] **2.4** : Développer requêtes SQL (VOTRE PART - 50%)
  - Requêtes de **tri** (films par titre, date, note)
  - Requêtes de **filtrage** (par genre, décennie, durée)
  - **Statistiques utilisateurs** (nombre de critiques, films vus)
  - **Requêtes listes** (afficher listes, films d'une liste)
  - Ajouter vos requêtes dans `queries.sql`
  - Documenter chaque requête

**📥 RECEVOIR** : Présentation de la BDD par A

---

### PHASE 3 : Nettoyage et Import des Données

- [ ] **3.4** : Valider l'import (AVEC A)
  - Tester les requêtes sur les vraies données
  - Vérifier que tout fonctionne pour l'UI
  - Signaler les problèmes à A

---

### PHASE 4 : Application Python Qt6 (VOTRE PHASE PRINCIPALE)

- [ ] **4.1** : Configuration du projet Python
  - Créer environnement virtuel Python
  - Installer dépendances (PyQt6, psycopg2, python-dotenv)
  - Créer `requirements.txt`
  - Créer structure de dossiers :
    ```
    /src
      /gui         (VOS interfaces)
      /database    (fait par A)
      /models      (fait par A)
      /utils
    ```

- [ ] **4.4** : Créer l'interface principale (Main Window)
  - Créer `gui/main_window.py`
  - Fenêtre principale avec :
    - Menu de navigation (Films, Critiques, Listes, Profil)
    - Barre de recherche globale
    - Zone d'affichage principale (central widget)
    - Barre de statut
  - Appliquer un style cohérent (QSS ou thème Qt)
  - Design épuré et moderne

- [ ] **4.5** : Interface de consultation des films
  - Créer `gui/movies_browser.py`
  - Liste/grille de films avec pagination
  - Filtres (genre, année, note)
  - Tri (titre, date, note moyenne)
  - Barre de recherche en temps réel
  - Affichage :
    - Titre, année, durée, genres
    - Note moyenne + nombre de critiques
    - Affiche/poster si disponible

- [ ] **4.6** : Interface de détails d'un film
  - Créer `gui/movie_detail.py`
  - Afficher toutes les infos du film
  - Liste des critiques
  - Bouton "Noter le film"
  - Bouton "Écrire une critique"
  - Bouton "Ajouter à une liste"
  - Design attrayant et lisible

- [ ] **4.7** : Système de notation
  - Créer `gui/rating_widget.py`
  - Widget d'étoiles cliquable (0-5 étoiles)
  - Enregistrer note via fonctions de A
  - Mise à jour en temps réel de la note moyenne

- [ ] **4.8** : Système de critiques
  - Créer `gui/review_dialog.py`
  - Formulaire de rédaction :
    - Zone de texte multiligne
    - Note associée (optionnel)
    - Date automatique
  - Enregistrer via fonctions de A
  - Afficher critiques avec mise en forme

- [ ] **4.9** : Système de listes personnalisées
  - Créer `gui/lists_manager.py`
  - Fonctionnalités :
    - Créer nouvelle liste (nom, description)
    - Afficher toutes les listes de l'utilisateur
    - Ajouter/retirer films d'une liste
    - Supprimer une liste
    - Design attrayant pour les listes

- [ ] **4.10** : Gestion utilisateur (VOTRE PART - UI)
  - Créer `gui/login_dialog.py`
    - Formulaire de connexion
    - Validation des champs
    - Appel à l'authentification de A
  - Créer `gui/register_dialog.py`
    - Formulaire d'inscription
    - Validation (email, password strength)
    - Appel aux fonctions de A
  - Créer `gui/profile_page.py`
    - Afficher statistiques utilisateur
    - Historique des notes et critiques
    - Listes créées
    - **Coordonner avec A pour les données**

- [ ] **4.11** : Fonctionnalités avancées (VOTRE PART - UI)
  - Interface de recherche avancée multi-critères
  - Affichage graphiques avec matplotlib (stats users)
  - Export de listes (CSV/PDF)
  - Design des graphiques
  - **Coordonner avec A pour les requêtes**

- [ ] **4.12** : Fichier principal d'exécution
  - Créer `main.py`
    - Point d'entrée de l'application
    - Initialisation Qt6
    - Vérification connexion BDD
    - Lancement fenêtre principale
    - Gestion erreurs au démarrage
  - Splash screen (optionnel)

---

### PHASE 5 : Tests et Validation

- [ ] **5.2** : Tests de l'application Python
  - Tester TOUTES les fonctionnalités :
    - Connexion/Inscription
    - Recherche de films
    - Notation et critiques
    - Création et gestion de listes
  - Tester gestion d'erreurs :
    - Connexion BDD perdue
    - Entrées utilisateur invalides
    - Champs vides, formats incorrects
  - Tester sur poste de TP
  - **Faire des captures d'écran pour le rapport**

- [ ] **5.3** : Tests d'intégration (AVEC A)
  - Scénario utilisateur complet
  - Vérifier cohérence GUI ↔ BDD
  - Tester avec A l'expérience complète

- [ ] **5.4** : Validation académique (AVEC A)
  - Vérifier tous les livrables
  - Relire les consignes

---

### PHASE 6 : Rapport Académique

- [ ] **6.1** : Structure rapport (AVEC A)
  - Définir structure commune
  - Répartir les sections

- [ ] **6.2** : Rédiger Introduction (1 page)
  - Contexte du projet
  - Objectifs visés
  - Fonctionnalités implémentées
  - Technologies utilisées
  - Organisation du rapport

- [ ] **6.8** : Décrire l'Application Python (2 pages)
  - Architecture de l'application
  - Diagramme de classes (si pertinent)
  - Description des modules principaux
  - **Captures d'écran de l'interface** (important!)
  - Exemples de code significatifs
  - Expliquer les choix d'UX/UI

- [ ] **6.9** : Difficultés et Solutions (AVEC A)
  - Vos difficultés Frontend/UI
  - Solutions apportées

- [ ] **6.10** : Contribution des Membres (AVEC A)
  - Tableau de répartition
  - Pourcentages

- [ ] **6.11** : Rédiger Conclusion (0.5 page)
  - Synthèse du travail
  - Compétences acquises
  - Résultats
  - Perspectives

- [ ] **6.12** : Finalisation rapport (AVEC A)
  - Relecture complète
  - Vérification cohérence
  - Qualité des captures d'écran

---

### PHASE 7 : Livraison et Documentation

- [ ] **7.1** : Créer le README.md complet
  - Titre et description
  - Prérequis (PostgreSQL, Python 3.x)
  - Instructions d'installation détaillées
  - Configuration BDD et application
  - Guide d'utilisation
  - **Captures d'écran de l'interface**
  - Architecture du projet
  - Crédits et auteurs

- [ ] **7.2** : Créer INSTALL.md
  - Guide d'installation pour postes de TP
  - Commandes exactes à exécuter
  - Configuration PostgreSQL
  - Création environnement virtuel
  - Installation dépendances
  - Import des données
  - Lancement de l'application

- [ ] **7.3** : Arborescence projet (AVEC A)
  - Vérifier organisation
  - Nettoyer fichiers inutiles

- [ ] **7.5** : Préparer dépôt GitLab
  - Initialiser dépôt Git
  - Créer `.gitignore` (venv, __pycache__, .env, etc.)
  - Commits atomiques et bien nommés
  - Pousser sur GitLab
  - Configurer en privé
  - Ajouter membres
  - Vérifier accessibilité

- [ ] **7.6** : Vérification finale (AVEC A)
  - Cloner projet dans nouveau dossier
  - Suivre README et tester
  - Vérifier que tout fonctionne

- [ ] **7.7** : Préparer démonstration (AVEC A)
  - Préparer scénario de démo
  - Préparer données de démo intéressantes
  - Anticiper questions

---

### PHASE 8 : Améliorations (OPTIONNEL)

- [ ] **8.1** : Fonctionnalités bonus
  - Système de recommandation (UI)
  - Statistiques avancées avec graphiques
  - Export de données
  - Mode sombre pour l'interface
  - Internationalisation (FR/EN)

- [ ] **8.3** : Documentation avancée
  - Diagrammes UML
  - Documentation du code (docstrings)
  - Guide de contribution

---

## 🎯 PRIORITÉS ET DEADLINES

| Phase | Votre deadline | Critique |
|-------|----------------|----------|
| Phase 1 | Fin Semaine 1 | Haute |
| Phase 2 | Fin Semaine 2 | Haute |
| Phase 4 | Fin Semaine 3-4 | ⚠️ CRITIQUE |
| Phase 5 | Semaine 4 | ⚠️ CRITIQUE |
| Phase 6 | Semaine 4-5 | ⚠️ CRITIQUE |
| Phase 7 | Fin Semaine 5 | ⚠️ CRITIQUE |

---

## 📞 POINTS DE SYNCHRONISATION AVEC A

1. **Après Phase 1** : Comprendre et valider le MCD de A
2. **Après Phase 2** : Recevoir présentation de la BDD et apprendre à utiliser les fonctions
3. **Pendant Phase 4** : Réunions régulières (2-3 fois/semaine) pour l'intégration
4. **Phase 5** : Tests croisés (tester la BDD de A)
5. **Phase 6** : Relecture croisée du rapport
6. **Phase 7** : Validation finale

---

## 💡 CONSEILS SPÉCIFIQUES POUR VOUS

1. **Captures d'écran** : Prenez des captures RÉGULIÈREMENT pour le rapport
2. **Ergonomie** : Pensez toujours à l'expérience utilisateur
3. **Communication** : Si vous avez besoin d'une requête SQL, demandez à A
4. **Tests** : Testez TOUT, même les cas limites
5. **Design cohérent** : Utilisez un thème Qt ou QSS pour une apparence pro
6. **Feedback visuel** : Ajoutez des messages de confirmation, loading spinners
7. **Gestion d'erreurs** : Affichez des messages d'erreur clairs pour l'utilisateur
8. **Documentation** : Commentez votre code pour le rapport

---

## 📚 RESSOURCES UTILES

- [Documentation PyQt6](https://www.riverbankcomputing.com/static/Docs/PyQt6/)
- [Qt6 Examples](https://doc.qt.io/qt-6/qtexamples.html)
- [Qt Style Sheets](https://doc.qt.io/qt-6/stylesheet.html)
- [Matplotlib pour graphiques](https://matplotlib.org/stable/contents.html)

---

## 🎨 CHECKLIST DESIGN

Pour chaque interface, vérifiez :
- [ ] Design cohérent avec le reste de l'app
- [ ] Lisibilité (polices, couleurs, contrastes)
- [ ] Responsive (s'adapte à différentes tailles)
- [ ] Feedback visuel (boutons, hover, loading)
- [ ] Messages d'erreur clairs
- [ ] Navigation intuitive
- [ ] Accessibilité (tooltips, labels clairs)

---

## ✅ CHECKLIST AVANT DE LIVRER

Avant de considérer l'app terminée :
- [ ] Toutes les fonctionnalités marchent
- [ ] Pas de bugs critiques
- [ ] Gestion d'erreurs implémentée
- [ ] Code commenté
- [ ] Captures d'écran prises
- [ ] README/INSTALL écrits et testés
- [ ] Tests réalisés sur poste de TP
- [ ] A a validé l'intégration backend

**Bon courage ! 🚀**
