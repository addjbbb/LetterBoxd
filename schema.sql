-- ============================================================
-- SCHÉMA SIMPLIFIÉ - VERSION L3
-- ============================================================
-- Projet: Mini-plateforme type Letterboxd
-- PostgreSQL 12+
-- ============================================================

-- Suppression des tables existantes
DROP TABLE IF EXISTS List_Film CASCADE;
DROP TABLE IF EXISTS Film_Actor CASCADE;
DROP TABLE IF EXISTS Film_Genre CASCADE;
DROP TABLE IF EXISTS Film_Director CASCADE;
DROP TABLE IF EXISTS Review CASCADE;
DROP TABLE IF EXISTS Rating CASCADE;
DROP TABLE IF EXISTS MovieList CASCADE;
DROP TABLE IF EXISTS Actor CASCADE;
DROP TABLE IF EXISTS Genre CASCADE;
DROP TABLE IF EXISTS Director CASCADE;
DROP TABLE IF EXISTS Film CASCADE;
DROP TABLE IF EXISTS "User" CASCADE;

-- ============================================================
-- TABLE: User
-- ============================================================
CREATE TABLE "User" (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    bio TEXT
);

-- ============================================================
-- TABLE: Film
-- ============================================================
CREATE TABLE Film (
    film_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    year INTEGER,
    synopsis TEXT,
    url VARCHAR(500) NOT NULL UNIQUE,
    poster_url VARCHAR(500),
    average_rating NUMERIC(3, 2),
    review_count INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT chk_year CHECK (year >= 1800 AND year <= 2030)
);

-- ============================================================
-- TABLE: Director
-- ============================================================
CREATE TABLE Director (
    director_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

-- ============================================================
-- TABLE: Genre
-- ============================================================
CREATE TABLE Genre (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- ============================================================
-- TABLE: Actor
-- ============================================================
CREATE TABLE Actor (
    actor_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

-- ============================================================
-- TABLE: MovieList
-- ============================================================
CREATE TABLE MovieList (
    list_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN NOT NULL DEFAULT TRUE,

    FOREIGN KEY (user_id) REFERENCES "User"(user_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE: Rating
-- ============================================================
CREATE TABLE Rating (
    rating_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    film_id INTEGER NOT NULL,
    score NUMERIC(2, 1) NOT NULL,
    rated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_score CHECK (score >= 0.5 AND score <= 5.0),
    CONSTRAINT uk_rating_user_film UNIQUE (user_id, film_id),

    FOREIGN KEY (user_id) REFERENCES "User"(user_id) ON DELETE CASCADE,
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE: Review
-- ============================================================
CREATE TABLE Review (
    review_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    film_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    likes_count INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT chk_content CHECK (LENGTH(content) >= 10),

    FOREIGN KEY (user_id) REFERENCES "User"(user_id) ON DELETE CASCADE,
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLES DE LIAISON (Many-to-Many)
-- ============================================================

CREATE TABLE Film_Director (
    film_id INTEGER NOT NULL,
    director_id INTEGER NOT NULL,
    PRIMARY KEY (film_id, director_id),
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE,
    FOREIGN KEY (director_id) REFERENCES Director(director_id) ON DELETE CASCADE
);

CREATE TABLE Film_Genre (
    film_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    PRIMARY KEY (film_id, genre_id),
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id) ON DELETE CASCADE
);

CREATE TABLE Film_Actor (
    film_id INTEGER NOT NULL,
    actor_id INTEGER NOT NULL,
    role VARCHAR(255),
    PRIMARY KEY (film_id, actor_id),
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE,
    FOREIGN KEY (actor_id) REFERENCES Actor(actor_id) ON DELETE CASCADE
);

CREATE TABLE List_Film (
    list_id INTEGER NOT NULL,
    film_id INTEGER NOT NULL,
    position INTEGER,
    added_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (list_id, film_id),
    FOREIGN KEY (list_id) REFERENCES MovieList(list_id) ON DELETE CASCADE,
    FOREIGN KEY (film_id) REFERENCES Film(film_id) ON DELETE CASCADE
);

-- ============================================================
-- INDEX DE BASE (sur FK pour optimiser les JOINs)
-- ============================================================

CREATE INDEX idx_rating_user ON Rating(user_id);
CREATE INDEX idx_rating_film ON Rating(film_id);
CREATE INDEX idx_review_user ON Review(user_id);
CREATE INDEX idx_review_film ON Review(film_id);
CREATE INDEX idx_movielist_user ON MovieList(user_id);
CREATE INDEX idx_film_director_film ON Film_Director(film_id);
CREATE INDEX idx_film_director_director ON Film_Director(director_id);
CREATE INDEX idx_film_genre_film ON Film_Genre(film_id);
CREATE INDEX idx_film_genre_genre ON Film_Genre(genre_id);
CREATE INDEX idx_film_actor_film ON Film_Actor(film_id);
CREATE INDEX idx_film_actor_actor ON Film_Actor(actor_id);
CREATE INDEX idx_list_film_list ON List_Film(list_id);
CREATE INDEX idx_list_film_film ON List_Film(film_id);

-- Index de recherche basiques
CREATE INDEX idx_film_title ON Film(title);
CREATE INDEX idx_film_year ON Film(year);

-- ============================================================
-- FIN DU SCHÉMA SIMPLIFIÉ
-- 12 tables + 15 index essentiels
-- ============================================================
