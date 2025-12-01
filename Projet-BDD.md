Je travaille sur un projet universitaire de Bases de Données (niveau L3 informatique) et je veux obtenir la meilleure note possible. Voici les exigences du projet :

Objectif du projet :
Créer une mini-plateforme type Letterboxd : consulter films, noter, écrire critiques, créer listes, gérer un compte utilisateur, etc.
Base de données PostgreSQL + application Python (Qt6) + rapport final 10–15 pages.
BDD de milliers de lignes ! 

Données :
Dataset utilisé : https://huggingface.co/datasets/pkchwy/letterboxd-all-movie-data
(cleaning / parsing obligatoire avant import dans PostgreSQL)

Livrables obligatoires :
1. Base PostgreSQL complète
2. Script Python principal exécutable sur les postes de TP
3. Requêtes SQL propres et efficaces
4. Modèle relationnel normalisé (3NF/BCNF)
5. Rapport PDF de 10–15 pages contenant :
   - les tables et attributs
   - dépendances fonctionnelles
   - normalisation (avec justification)
   - clés primaires/candidates/étrangères
   - toutes les requêtes SQL utilisées
   - description de l’application Python
   - difficultés rencontrées
   - contribution de chaque membre
6. Projet Gitlab privé avec README soigné

Ce que je veux de toi (Claude) :
Je veux que tu m’accompagnes comme un expert en bases de données + Python + Qt6, et que tu produises à chaque étape du projet :
- un modèle conceptuel et relationnel optimal pour une plateforme type Letterboxd
- les dépendances fonctionnelles et la preuve de leur normalisation (3NF/BCNF)
- les scripts SQL complets (CREATE TABLE + FK + indexes)
- les requêtes SQL pour toutes les fonctionnalités
- le code Python pour l'application (connexion PostgreSQL, GUI Qt6, formulaires, affichage de films, recherches, notes, critiques, listes…)
- des scripts de nettoyage du dataset si nécessaire
- la structure complète du rapport PDF, avec sections prêtes à remplir
- un planning clair jusqu’au rendu final
- des améliorations pour viser la meilleure note possible
- des vérifications automatiques pour que tout fonctionne sur les postes de TP

Format souhaité de tes réponses :
- explique clairement chaque étape
- donne des exemples concrets
- propose ou corrige les schémas de tables
- teste la cohérence du modèle
- optimise mes choix techniques
- signale les erreurs potentielles ou oublis qui pourraient faire perdre des points
- propose des fonctionnalités simples mais qui font bonne impression
- rédige certains paragraphes déjà prêts pour le rapport

Commence par :
0. Créer un prompt / schema global, suivi du projet avec toutes les taches a faire etc
1. Proposer un schéma relationnel complet pour un clone minimal de Letterboxd
2. Donner les dépendances fonctionnelles
3. Proposer la normalisation en BCNF
4. Donner le script SQL complet (toutes tables + contraintes)

Ensuite, je te demanderai la partie Python, la partie rapport, puis les tests.