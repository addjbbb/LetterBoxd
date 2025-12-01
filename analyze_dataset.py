"""
Script d'analyse du dataset Letterboxd
Tâche 1.1 : Télécharger et analyser le dataset

Ce script :
- Télécharge le dataset depuis HuggingFace
- Analyse la structure des données
- Identifie les problèmes (valeurs manquantes, doublons, incohérences)
- Génère un rapport d'analyse
"""

from datasets import load_dataset
import pandas as pd
from datetime import datetime

def download_dataset():
    """Télécharge le dataset depuis HuggingFace"""
    print("=" * 60)
    print("TÉLÉCHARGEMENT DU DATASET")
    print("=" * 60)
    print("Source: https://huggingface.co/datasets/pkchwy/letterboxd-all-movie-data")
    print("Téléchargement en cours...")

    try:
        dataset = load_dataset("pkchwy/letterboxd-all-movie-data")
        df = dataset['train'].to_pandas()
        print(f"✓ Dataset téléchargé avec succès ! {len(df)} lignes")
        return df
    except Exception as e:
        print(f"✗ Erreur lors du téléchargement: {e}")
        return None

def analyze_structure(df):
    """Analyse la structure du dataset"""
    print("\n" + "=" * 60)
    print("STRUCTURE DES DONNÉES")
    print("=" * 60)

    print(f"\nDimensions: {df.shape[0]} lignes × {df.shape[1]} colonnes")

    print("\n--- Colonnes disponibles ---")
    for i, col in enumerate(df.columns, 1):
        print(f"{i:2d}. {col}")

    print("\n--- Types de données ---")
    print(df.dtypes)

    print("\n--- Aperçu des 5 premières lignes ---")
    print(df.head())

    return df.columns.tolist(), df.dtypes

def check_missing_values(df):
    """Identifie les valeurs manquantes"""
    print("\n" + "=" * 60)
    print("VALEURS MANQUANTES")
    print("=" * 60)

    missing = df.isnull().sum()
    missing_percent = (missing / len(df) * 100).round(2)

    missing_df = pd.DataFrame({
        'Colonne': missing.index,
        'Nb_manquant': missing.values,
        'Pourcentage': missing_percent.values
    })

    # Filtrer seulement les colonnes avec des valeurs manquantes
    missing_df = missing_df[missing_df['Nb_manquant'] > 0].sort_values('Nb_manquant', ascending=False)

    if len(missing_df) > 0:
        print("\n⚠️  Colonnes avec valeurs manquantes:")
        print(missing_df.to_string(index=False))
    else:
        print("\n✓ Aucune valeur manquante détectée")

    return missing_df

def check_duplicates(df):
    """Vérifie les doublons"""
    print("\n" + "=" * 60)
    print("DOUBLONS")
    print("=" * 60)

    try:
        # Vérifier les doublons sur les colonnes simples (url et title)
        # Car certaines colonnes contiennent des listes
        if 'url' in df.columns:
            duplicates_url = df['url'].duplicated().sum()
            print(f"\nDoublons sur la colonne 'url': {duplicates_url}")

        if 'title' in df.columns:
            duplicates_title = df['title'].duplicated().sum()
            print(f"Doublons sur la colonne 'title': {duplicates_title}")

        # Vérifier doublons sur combinaison title + year
        if 'title' in df.columns and 'year' in df.columns:
            duplicates_combo = df[['title', 'year']].duplicated().sum()
            print(f"Doublons sur 'title + year': {duplicates_combo}")

        total_duplicates = duplicates_url if 'url' in df.columns else 0

        if total_duplicates > 0:
            print("\n⚠️  Des doublons ont été détectés")
        else:
            print("\n✓ Aucun doublon détecté sur les URLs")

        return total_duplicates
    except Exception as e:
        print(f"\n⚠️  Erreur lors de la vérification des doublons: {e}")
        return 0

def analyze_statistics(df):
    """Affiche les statistiques sur les colonnes numériques"""
    print("\n" + "=" * 60)
    print("STATISTIQUES NUMÉRIQUES")
    print("=" * 60)

    numeric_cols = df.select_dtypes(include=['int64', 'float64']).columns

    if len(numeric_cols) > 0:
        print(df[numeric_cols].describe())
    else:
        print("Aucune colonne numérique détectée")

def analyze_text_columns(df):
    """Analyse les colonnes textuelles"""
    print("\n" + "=" * 60)
    print("ANALYSE DES COLONNES TEXTUELLES")
    print("=" * 60)

    text_cols = df.select_dtypes(include=['object']).columns

    for col in text_cols:
        try:
            unique_count = df[col].nunique()
            print(f"\n{col}:")
            print(f"  - Valeurs uniques: {unique_count}")

            # Afficher quelques exemples non-null
            non_null_values = df[col].dropna()
            if len(non_null_values) > 0:
                # Prendre les 3 premiers exemples
                examples = non_null_values.iloc[:3].tolist()
                print(f"  - Exemples: {examples[:3]}")
        except Exception as e:
            print(f"\n{col}:")
            print(f"  - Erreur lors de l'analyse: {e}")

def save_to_csv(df):
    """Sauvegarde le dataset en CSV"""
    print("\n" + "=" * 60)
    print("SAUVEGARDE")
    print("=" * 60)

    filename = 'letterboxd_raw_data.csv'
    df.to_csv(filename, index=False)
    print(f"✓ Dataset sauvegardé dans '{filename}'")

def main():
    """Fonction principale"""
    print("\n" + "=" * 60)
    print("ANALYSE DU DATASET LETTERBOXD")
    print("Tâche 1.1")
    print("=" * 60)
    print(f"Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")

    # 1. Télécharger le dataset
    df = download_dataset()
    if df is None:
        return

    # 2. Analyser la structure
    columns, dtypes = analyze_structure(df)

    # 3. Vérifier valeurs manquantes
    missing_df = check_missing_values(df)

    # 4. Vérifier doublons
    duplicates = check_duplicates(df)

    # 5. Statistiques
    analyze_statistics(df)

    # 6. Analyse colonnes textuelles
    analyze_text_columns(df)

    # 7. Sauvegarder en CSV
    save_to_csv(df)

    print("\n" + "=" * 60)
    print("ANALYSE TERMINÉE")
    print("=" * 60)
    print("\nProchaîne étape:")
    print("→ Ouvre 'letterboxd_raw_data.csv' pour inspecter les données")
    print("→ Crée 'DATASET_ANALYSIS.md' avec tes observations")
    print("=" * 60 + "\n")

if __name__ == "__main__":
    main()
