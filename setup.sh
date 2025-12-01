#!/bin/bash

# ============================================================
# INSTALLATION SIMPLIFIÉE - VERSION L3
# ============================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

DB_NAME="letterboxd_db"
DB_USER="postgres"

echo -e "${BLUE}============================================================${NC}"
echo -e "${BLUE}INSTALLATION SIMPLIFIÉE - VERSION L3${NC}"
echo -e "${BLUE}============================================================${NC}"
echo ""

# Vérifier PostgreSQL
if ! command -v psql &> /dev/null; then
    echo "❌ PostgreSQL non installé"
    exit 1
fi

echo "✓ PostgreSQL installé"

# Demander confirmation
echo ""
echo "Base de données: $DB_NAME"
echo "Utilisateur: $DB_USER"
echo ""
read -p "Continuer ? [Y/n]: " response

if [[ "$response" =~ ^([nN][oO]|[nN])$ ]]; then
    exit 0
fi

# Supprimer base existante
echo ""
echo "→ Suppression de la base existante (si elle existe)..."
psql -U $DB_USER -c "DROP DATABASE IF EXISTS $DB_NAME;" 2>/dev/null || true

# Créer la base
echo "→ Création de la base '$DB_NAME'..."
psql -U $DB_USER -c "CREATE DATABASE $DB_NAME;"
echo -e "${GREEN}✓ Base créée${NC}"

# Exécuter les scripts
echo ""
echo "→ Installation du schéma..."
psql -U $DB_USER -d $DB_NAME -f schema.sql > /dev/null
echo -e "${GREEN}✓ Tables créées${NC}"

echo "→ Installation des triggers..."
psql -U $DB_USER -d $DB_NAME -f triggers.sql > /dev/null
echo -e "${GREEN}✓ Triggers installés${NC}"

echo "→ Chargement des données de test..."
psql -U $DB_USER -d $DB_NAME -f seed_data.sql > /dev/null
echo -e "${GREEN}✓ Données chargées${NC}"

# Vérification
echo ""
echo "→ Vérification..."
FILMS=$(psql -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM Film;" | xargs)
USERS=$(psql -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM \"User\";" | xargs)

echo ""
echo -e "${GREEN}============================================================${NC}"
echo -e "${GREEN}✓ INSTALLATION TERMINÉE${NC}"
echo -e "${GREEN}============================================================${NC}"
echo ""
echo "Statistiques:"
echo "  Films: $FILMS"
echo "  Utilisateurs: $USERS"
echo ""
echo "Pour tester:"
echo "  psql -U $DB_USER -d $DB_NAME"
echo ""
echo "Documentation:"
echo "  SOUTENANCE.md → Guide de présentation"
echo ""
