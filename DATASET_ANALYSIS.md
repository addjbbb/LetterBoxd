# Analyse du Dataset Letterboxd

**Tâche 1.1 - Phase 1 : Analyse et Conception**

## 📊 Informations générales

- **Source** : https://huggingface.co/datasets/pkchwy/letterboxd-all-movie-data
- **Date d'analyse** : 2025-12-01
- **Nombre de lignes** : 847 209 films
- **Nombre de colonnes** : 10
- **Taille du fichier** : ~1.12 GB

---

## 🗂️ Structure des données

### Colonnes disponibles

| # | Colonne | Type | Description |
|---|---------|------|-------------|
| 1 | `url` | object (texte) | URL Letterboxd du film |
| 2 | `title` | object (texte) | Titre du film |
| 3 | `year` | object (texte) | Année de sortie (à convertir en INT) |
| 4 | `directors` | object (liste) | Liste des réalisateurs |
| 5 | `genres` | object (liste) | Liste des genres |
| 6 | `cast` | object (liste) | Liste des acteurs |
| 7 | `synopsis` | object (texte) | Synopsis du film |
| 8 | `rating` | object (texte) | Note moyenne format "X.XX out of 5" |
| 9 | `reviews` | object (liste) | Liste des critiques |
| 10 | `poster_url` | object (texte) | URL de l'affiche du film |

### Types de données détectés

**⚠️ IMPORTANT** : Toutes les colonnes sont de type `object` (texte), il faudra convertir :
- `year` → `INTEGER`
- `rating` → `FLOAT` (extraire le nombre)
- `directors`, `genres`, `cast`, `reviews` → **LISTES** (nécessitent décomposition en tables séparées)

---

## ⚠️ Problèmes identifiés

### 1. Valeurs manquantes (CRITIQUE)

| Colonne | Nb manquant | Pourcentage | Impact |
|---------|-------------|-------------|--------|
| `rating` | 738 375 | **87.15%** | ⚠️ MAJEUR - Presque tous les films sans note |
| `reviews` | 480 609 | **56.73%** | Haute - Plus de la moitié sans critiques |
| `cast` | 251 995 | **29.74%** | Moyen - Beaucoup de films sans acteurs |
| `genres` | 208 352 | **24.59%** | Moyen - 1/4 des films sans genre |
| `synopsis` | 119 310 | **14.08%** | Bas - Synopsis manquants acceptables |
| `directors` | 114 766 | **13.55%** | Bas - Quelques réalisateurs manquants |
| `year` | 76 417 | **9.02%** | Bas - Années manquantes gérables |

### 2. Doublons détectés

| Critère | Nombre de doublons | Impact |
|---------|-------------------|--------|
| URL | **29 838** | ⚠️ CRITIQUE - URLs dupliquées à supprimer |
| Title | **152 693** | Normal - Films homonymes (remakes, versions) |
| Title + Year | **46 726** | Moyen - Probablement versions différentes |

**Décision** : Utiliser `url` comme identifiant unique et dédupliquer.

### 3. Incohérences de format

- **`year`** : Stocké en texte au lieu d'entier
- **`rating`** : Format "4.62 out of 5" nécessite parsing
- **Colonnes listes** : `directors`, `genres`, `cast`, `reviews` sont des arrays numpy → nécessitent décomposition

### 4. Statistiques

- **Films uniques (par URL)** : 817 371
- **Titres uniques** : 694 516
- **Années disponibles** : 149 années différentes
- **Notes uniques** : 358 valeurs de rating différentes
- **Synopsis uniques** : 691 490

---

## 📋 Observations importantes pour la conception BDD

### 1. Relations Many-to-Many identifiées

Les colonnes suivantes sont des **listes** et nécessitent des tables de liaison :

- **`directors`** → Tables `Director` + `Film_Director`
- **`genres`** → Tables `Genre` + `Film_Genre`
- **`cast`** → Tables `Actor` + `Film_Actor`
- **`reviews`** → Table `Review` (avec relation vers User et Film)

### 2. Clé primaire

- **URL** semble être l'identifiant unique le plus fiable
- Créer un `film_id` auto-incrémenté comme clé primaire
- Ajouter contrainte `UNIQUE` sur `url`

### 3. Données à nettoyer

**Priorité HAUTE** :
- ✅ Dédupliquer les URLs (supprimer 29 838 doublons)
- ✅ Convertir `year` en INTEGER
- ✅ Extraire le nombre de `rating` (ex: "4.62 out of 5" → 4.62)
- ✅ Décomposer les listes (`directors`, `genres`, `cast`)

**Priorité MOYENNE** :
- ✅ Gérer les valeurs NULL (décider politique : garder ou supprimer)
- ✅ Normaliser les noms (majuscules, espaces)
- ✅ Valider les années (entre 1800 et 2025)

**Priorité BASSE** :
- ⚪ Parser les reviews (structure complexe)
- ⚪ Télécharger les posters (optionnel)

---

## 🔧 Nettoyage nécessaire (Phase 3)

### Script `data_cleaning.py` devra :

1. **Charger le dataset**
   ```python
   df = pd.read_csv('letterboxd_raw_data.csv')
   ```

2. **Dédupliquer par URL**
   ```python
   df = df.drop_duplicates(subset='url', keep='first')
   ```

3. **Convertir year en INT**
   ```python
   df['year'] = pd.to_numeric(df['year'], errors='coerce')
   ```

4. **Extraire rating**
   ```python
   df['rating'] = df['rating'].str.extract(r'(\d+\.\d+)').astype(float)
   ```

5. **Décomposer les listes**
   - Créer tables séparées pour directors, genres, actors
   - Créer tables de liaison

6. **Gérer les NULL**
   - Décider politique : garder films sans rating ou non ?

---

## 🎯 Impact sur le Modèle Conceptuel

### Entités principales identifiées

1. **Film** (entité centrale)
2. **Director** (relation many-to-many avec Film)
3. **Genre** (relation many-to-many avec Film)
4. **Actor** (relation many-to-many avec Film)
5. **Review** (relation many-to-one avec Film)
6. **User** (pour les reviews et notes)
7. **MovieList** (listes personnalisées utilisateur)

### Cardinalités

- Un Film peut avoir **plusieurs** Directors (et inversement) → **N:M**
- Un Film peut avoir **plusieurs** Genres (et inversement) → **N:M**
- Un Film peut avoir **plusieurs** Actors (et inversement) → **N:M**
- Un Film peut avoir **plusieurs** Reviews → **1:N**
- Un User peut créer **plusieurs** Reviews → **1:N**

---

## ✅ Conclusion

Le dataset est **exploitable** mais nécessite un **nettoyage important** :

**Points positifs** ✅ :
- Grande quantité de données (847k films)
- Structure cohérente
- URL comme identifiant unique

**Points négatifs** ⚠️ :
- 87% de ratings manquants (problématique pour notation)
- ~30k doublons à nettoyer
- Format des données à transformer (year, rating, listes)

**Prochaines étapes** :
1. ✅ Conception du MCD (Tâche 1.3)
2. ✅ Définition des DF (Tâche 1.4)
3. ✅ Normalisation BCNF (Tâche 1.5)
4. ✅ Scripts de nettoyage (Phase 3)

---

**Analysé par** : Personne A (Expert BDD & Backend)
**Date** : 2025-12-01
