-- ============================================================
-- TRIGGERS SIMPLIFIÉS - VERSION L3
-- ============================================================
-- Projet: Mini-plateforme type Letterboxd
-- PostgreSQL 12+
-- ============================================================
-- Seulement 2 triggers essentiels pour la soutenance
-- ============================================================

-- ============================================================
-- TRIGGER 1: Mise à jour automatique de Film.average_rating
-- ============================================================
-- Objectif: Recalculer la note moyenne quand un rating change

CREATE OR REPLACE FUNCTION update_film_rating()
RETURNS TRIGGER AS $$
DECLARE
    target_film_id INTEGER;
BEGIN
    -- Déterminer quel film est concerné
    IF TG_OP = 'DELETE' THEN
        target_film_id := OLD.film_id;
    ELSE
        target_film_id := NEW.film_id;
    END IF;

    -- Recalculer la moyenne
    UPDATE Film
    SET average_rating = (
        SELECT AVG(score)
        FROM Rating
        WHERE film_id = target_film_id
    )
    WHERE film_id = target_film_id;

    -- Retourner
    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Appliquer le trigger
CREATE TRIGGER trg_rating_update_average
AFTER INSERT OR UPDATE OR DELETE ON Rating
FOR EACH ROW
EXECUTE FUNCTION update_film_rating();

-- ============================================================
-- TRIGGER 2: Mise à jour automatique de Film.review_count
-- ============================================================
-- Objectif: Compter le nombre de critiques quand une review change

CREATE OR REPLACE FUNCTION update_review_count()
RETURNS TRIGGER AS $$
DECLARE
    target_film_id INTEGER;
BEGIN
    -- Déterminer quel film est concerné
    IF TG_OP = 'DELETE' THEN
        target_film_id := OLD.film_id;
    ELSE
        target_film_id := NEW.film_id;
    END IF;

    -- Compter les critiques
    UPDATE Film
    SET review_count = (
        SELECT COUNT(*)
        FROM Review
        WHERE film_id = target_film_id
    )
    WHERE film_id = target_film_id;

    -- Retourner
    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Appliquer le trigger
CREATE TRIGGER trg_review_update_count
AFTER INSERT OR DELETE ON Review
FOR EACH ROW
EXECUTE FUNCTION update_review_count();

-- ============================================================
-- FIN DES TRIGGERS SIMPLIFIÉS
-- ============================================================
-- 2 triggers essentiels qui montrent que vous maîtrisez le concept
-- ============================================================

-- Pour la soutenance, vous pouvez expliquer:
--
-- 1. POURQUOI ces triggers ?
--    → Maintenir automatiquement average_rating et review_count
--    → Éviter les incohérences de données
--
-- 2. COMMENT ils fonctionnent ?
--    → Déclenchés AFTER INSERT/UPDATE/DELETE sur Rating/Review
--    → Recalculent automatiquement les valeurs dans Film
--
-- 3. AVANTAGES ?
--    → Cohérence garantie
--    → Performance (pas besoin de recalculer à chaque SELECT)
--    → Centralisation de la logique métier dans la BDD
-- ============================================================
