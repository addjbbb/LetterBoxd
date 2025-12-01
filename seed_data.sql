-- ============================================================
-- DONNÉES DE TEST (SEED DATA)
-- ============================================================
-- Projet: Mini-plateforme type Letterboxd
-- Auteur: Personne A (Expert BDD & Backend)
-- Date: 2025-12-01
-- PostgreSQL 12+
-- ============================================================
-- Ce fichier contient des données de test pour valider
-- le fonctionnement de la base de données
-- ============================================================

-- ============================================================
-- SECTION 1: Utilisateurs de test
-- ============================================================

INSERT INTO "User" (username, email, password_hash, bio) VALUES
('alice_martin', 'alice@example.com', '$2b$12$example_hash_1', 'Passionnée de cinéma depuis toujours. Fan de Kurosawa.'),
('bob_dupont', 'bob@example.com', '$2b$12$example_hash_2', 'Critique de cinéma amateur. J''adore les films noirs.'),
('charlie_bernard', 'charlie@example.com', '$2b$12$example_hash_3', 'Cinéphile et collectionneur de DVD.'),
('diana_rousseau', 'diana@example.com', '$2b$12$example_hash_4', 'Amatrice de films d''horreur et de thrillers.'),
('emma_petit', 'emma@example.com', '$2b$12$example_hash_5', 'Documentaires et films indépendants uniquement!');

-- ============================================================
-- SECTION 2: Genres de films
-- ============================================================

INSERT INTO Genre (name) VALUES
('Action'),
('Drama'),
('Comedy'),
('Horror'),
('Thriller'),
('Science Fiction'),
('Romance'),
('Documentary'),
('Animation'),
('War'),
('Crime'),
('Mystery'),
('Fantasy'),
('Adventure'),
('Western');

-- ============================================================
-- SECTION 3: Réalisateurs
-- ============================================================

INSERT INTO Director (name) VALUES
('Akira Kurosawa'),
('Elem Klimov'),
('Sidney Lumet'),
('Masaki Kobayashi'),
('Christopher Nolan'),
('Quentin Tarantino'),
('Martin Scorsese'),
('Francis Ford Coppola'),
('Steven Spielberg'),
('Hayao Miyazaki');

-- ============================================================
-- SECTION 4: Acteurs
-- ============================================================

INSERT INTO Actor (name) VALUES
('Toshiro Mifune'),
('Aleksey Kravchenko'),
('Henry Fonda'),
('Tatsuya Nakadai'),
('Leonardo DiCaprio'),
('Brad Pitt'),
('Al Pacino'),
('Robert De Niro'),
('Tom Hanks'),
('Meryl Streep');

-- ============================================================
-- SECTION 5: Films de test
-- ============================================================

INSERT INTO Film (title, year, synopsis, url, poster_url) VALUES
(
    'Seven Samurai',
    1954,
    'A samurai answers a village''s request for protection after he falls on hard times. The town needs protection from bandits, so the samurai gathers six others to help him teach the people how to defend themselves, and the villagers provide the soldiers with food.',
    'https://letterboxd.com/film/seven-samurai/',
    'https://a.ltrbxd.com/resized/film-poster/5/1/7/1/6/51716-seven-samurai-0-230-0-345-crop.jpg'
),
(
    'Come and See',
    1985,
    'The invasion of a village in Byelorussia by German forces sends young Florya into the forest to join the weary Resistance fighters. There he meets a girl, Glasha, who accompanies him back to his village.',
    'https://letterboxd.com/film/come-and-see/',
    'https://a.ltrbxd.com/resized/film-poster/3/6/1/9/2/36192-come-and-see-0-230-0-345-crop.jpg'
),
(
    '12 Angry Men',
    1957,
    'The defense and the prosecution have rested and the jury is filing into the jury room to decide if a young Spanish-American is guilty or innocent of murdering his father.',
    'https://letterboxd.com/film/12-angry-men/',
    'https://a.ltrbxd.com/resized/film-poster/5/1/7/1/8/51718-12-angry-men-0-230-0-345-crop.jpg'
),
(
    'Harakiri',
    1962,
    'Down-on-his-luck veteran Tsugumo Hanshirō enters the courtyard of the prosperous House of Iyi. Seeking shelter, he requests to commit ritual suicide (harakiri) on their property.',
    'https://letterboxd.com/film/harakiri/',
    'https://a.ltrbxd.com/resized/film-poster/4/3/0/7/4/43074-harakiri-0-230-0-345-crop.jpg'
),
(
    'The Dark Knight',
    2008,
    'Batman raises the stakes in his war on crime with the help of Lieutenant Jim Gordon and District Attorney Harvey Dent. But when a twisted criminal mastermind known as the Joker emerges, Batman must confront one of his greatest psychological and physical tests.',
    'https://letterboxd.com/film/the-dark-knight/',
    'https://a.ltrbxd.com/resized/film-poster/3/8/3/8/3838-the-dark-knight-0-230-0-345-crop.jpg'
),
(
    'Pulp Fiction',
    1994,
    'A burger-loving hit man, his philosophical partner, a drug-addled gangster''s moll and a washed-up boxer converge in this sprawling, comedic crime caper.',
    'https://letterboxd.com/film/pulp-fiction/',
    'https://a.ltrbxd.com/resized/film-poster/5/1/6/8/3/51683-pulp-fiction-0-230-0-345-crop.jpg'
),
(
    'The Godfather',
    1972,
    'Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch Vito Corleone barely survives an attempt on his life, his youngest son Michael steps in to take care of the would-be killers.',
    'https://letterboxd.com/film/the-godfather/',
    'https://a.ltrbxd.com/resized/film-poster/5/1/4/2/8/51428-the-godfather-0-230-0-345-crop.jpg'
),
(
    'Spirited Away',
    2001,
    'A young girl, Chihiro, becomes trapped in a strange new world of spirits. When her parents undergo a mysterious transformation, she must call upon the courage she never knew she had to free her family.',
    'https://letterboxd.com/film/spirited-away/',
    'https://a.ltrbxd.com/resized/film-poster/5/1/6/1/5/51615-spirited-away-0-230-0-345-crop.jpg'
);

-- ============================================================
-- SECTION 6: Liaisons Film-Director
-- ============================================================

INSERT INTO Film_Director (film_id, director_id) VALUES
(1, 1),  -- Seven Samurai - Akira Kurosawa
(2, 2),  -- Come and See - Elem Klimov
(3, 3),  -- 12 Angry Men - Sidney Lumet
(4, 4),  -- Harakiri - Masaki Kobayashi
(5, 5),  -- The Dark Knight - Christopher Nolan
(6, 6),  -- Pulp Fiction - Quentin Tarantino
(7, 8),  -- The Godfather - Francis Ford Coppola
(8, 10); -- Spirited Away - Hayao Miyazaki

-- ============================================================
-- SECTION 7: Liaisons Film-Genre
-- ============================================================

INSERT INTO Film_Genre (film_id, genre_id) VALUES
-- Seven Samurai
(1, 1),  -- Action
(1, 2),  -- Drama
(1, 14), -- Adventure

-- Come and See
(2, 2),  -- Drama
(2, 10), -- War

-- 12 Angry Men
(3, 2),  -- Drama
(3, 11), -- Crime

-- Harakiri
(4, 2),  -- Drama
(4, 12), -- Mystery

-- The Dark Knight
(5, 1),  -- Action
(5, 11), -- Crime
(5, 2),  -- Drama

-- Pulp Fiction
(6, 11), -- Crime
(6, 5),  -- Thriller

-- The Godfather
(7, 2),  -- Drama
(7, 11), -- Crime

-- Spirited Away
(8, 9),  -- Animation
(8, 14), -- Adventure
(8, 13); -- Fantasy

-- ============================================================
-- SECTION 8: Liaisons Film-Actor
-- ============================================================

INSERT INTO Film_Actor (film_id, actor_id, role, "order") VALUES
(1, 1, 'Kambei Shimada', 1),  -- Seven Samurai - Toshiro Mifune
(2, 2, 'Flyora', 1),           -- Come and See - Aleksey Kravchenko
(3, 3, 'Juror 8', 1),          -- 12 Angry Men - Henry Fonda
(4, 4, 'Hanshirō Tsugumo', 1), -- Harakiri - Tatsuya Nakadai
(7, 7, 'Michael Corleone', 1), -- The Godfather - Al Pacino
(7, 8, 'Vito Corleone', 2);    -- The Godfather - Robert De Niro (jeune)

-- ============================================================
-- SECTION 9: Notes (Ratings)
-- ============================================================

INSERT INTO Rating (user_id, film_id, score) VALUES
-- Alice aime les films de Kurosawa
(1, 1, 5.0),  -- Seven Samurai
(1, 4, 4.5),  -- Harakiri
(1, 8, 5.0),  -- Spirited Away

-- Bob aime les films noirs et crime
(2, 6, 5.0),  -- Pulp Fiction
(2, 7, 5.0),  -- The Godfather
(2, 5, 4.5),  -- The Dark Knight
(2, 3, 4.0),  -- 12 Angry Men

-- Charlie est un grand cinéphile
(3, 1, 5.0),  -- Seven Samurai
(3, 2, 5.0),  -- Come and See
(3, 3, 5.0),  -- 12 Angry Men
(3, 7, 5.0),  -- The Godfather

-- Diana aime les thrillers
(4, 5, 4.5),  -- The Dark Knight
(4, 6, 4.0),  -- Pulp Fiction

-- Emma aime l'animation
(5, 8, 5.0);  -- Spirited Away

-- ============================================================
-- SECTION 10: Critiques (Reviews)
-- ============================================================

INSERT INTO Review (user_id, film_id, content) VALUES
(
    1, 1,
    'Seven Samurai est un chef-d''œuvre absolu. Kurosawa maîtrise parfaitement l''art de la narration épique tout en créant des personnages profondément humains. Chaque scène est mémorable, de la formation de l''équipe jusqu''à la bataille finale sous la pluie. Un film qui a influencé des générations de cinéastes.'
),
(
    1, 8,
    'Spirited Away est une merveille visuelle et émotionnelle. Miyazaki crée un univers fantastique riche et cohérent, tout en racontant une histoire de passage à l''âge adulte universelle. L''animation est somptueuse et la musique de Joe Hisaishi parfaite.'
),
(
    2, 7,
    'The Godfather n''est pas seulement un film sur la mafia, c''est une saga familiale shakespearienne. Coppola et Puzo ont créé un monde immersif avec des personnages inoubliables. La performance d''Al Pacino comme Michael est subtile et dévastatrice. Un classique intemporel.'
),
(
    2, 6,
    'Pulp Fiction a révolutionné le cinéma des années 90. La structure narrative non-linéaire, les dialogues ciselés et la bande-son iconique font de ce film une expérience unique. Tarantino au sommet de son art.'
),
(
    3, 1,
    'Impossible de ne pas être émerveillé par Seven Samurai. C''est un film d''action, un drame social, une méditation sur l''héroïsme et la mortalité. Les 3h30 passent comme 30 minutes. Le cinéma à son plus haut niveau.'
),
(
    3, 2,
    'Come and See est l''un des films les plus durs que j''ai jamais vus. Klimov ne cache rien de l''horreur de la guerre. Le visage d''Aleksey Kravchenko raconte à lui seul toute la tragédie. Un film nécessaire mais difficile.'
),
(
    4, 5,
    'The Dark Knight transcende le genre des films de super-héros. Nolan crée un thriller psychologique intense avec des questions morales complexes. Heath Ledger livre une performance légendaire en Joker. Le meilleur film Batman, sans contest e.'
);

-- ============================================================
-- SECTION 11: Listes personnalisées
-- ============================================================

INSERT INTO MovieList (user_id, name, description, is_public) VALUES
(1, 'Mes films de Kurosawa préférés', 'Les chefs-d''œuvre du maître japonais', true),
(2, 'Top Films Noirs', 'Ma sélection personnelle de films noirs et crime', true),
(3, 'Films 5 étoiles', 'Tous les films que je considère comme parfaits', true),
(4, 'À regarder absolument', 'Watchlist pour mes amis', true),
(5, 'Animation japonaise', 'Les meilleurs films d''animation du Japon', true);

-- ============================================================
-- SECTION 12: Contenu des listes
-- ============================================================

INSERT INTO List_Film (list_id, film_id, position) VALUES
-- Liste 1: Kurosawa (Alice)
(1, 1, 1),  -- Seven Samurai

-- Liste 2: Films Noirs (Bob)
(2, 6, 1),  -- Pulp Fiction
(2, 7, 2),  -- The Godfather
(2, 5, 3),  -- The Dark Knight

-- Liste 3: Films 5 étoiles (Charlie)
(3, 1, 1),  -- Seven Samurai
(3, 2, 2),  -- Come and See
(3, 3, 3),  -- 12 Angry Men
(3, 7, 4),  -- The Godfather

-- Liste 4: À regarder (Diana)
(4, 1, 1),  -- Seven Samurai
(4, 2, 2),  -- Come and See
(4, 8, 3),  -- Spirited Away

-- Liste 5: Animation japonaise (Emma)
(5, 8, 1);  -- Spirited Away

-- ============================================================
-- VÉRIFICATION DES DONNÉES INSÉRÉES
-- ============================================================

-- Afficher le nombre d'enregistrements par table
SELECT 'Users' as table_name, COUNT(*) as count FROM "User"
UNION ALL
SELECT 'Films', COUNT(*) FROM Film
UNION ALL
SELECT 'Directors', COUNT(*) FROM Director
UNION ALL
SELECT 'Genres', COUNT(*) FROM Genre
UNION ALL
SELECT 'Actors', COUNT(*) FROM Actor
UNION ALL
SELECT 'Ratings', COUNT(*) FROM Rating
UNION ALL
SELECT 'Reviews', COUNT(*) FROM Review
UNION ALL
SELECT 'MovieLists', COUNT(*) FROM MovieList
UNION ALL
SELECT 'Film_Directors', COUNT(*) FROM Film_Director
UNION ALL
SELECT 'Film_Genres', COUNT(*) FROM Film_Genre
UNION ALL
SELECT 'Film_Actors', COUNT(*) FROM Film_Actor
UNION ALL
SELECT 'List_Films', COUNT(*) FROM List_Film;

-- ============================================================
-- RÉSUMÉ DES DONNÉES DE TEST
-- ============================================================
-- - 5 utilisateurs
-- - 8 films célèbres
-- - 10 réalisateurs
-- - 15 genres
-- - 10 acteurs
-- - 12 notes (ratings)
-- - 7 critiques (reviews)
-- - 5 listes personnalisées
-- - Relations Many-to-Many peuplées
--
-- Ces données permettent de tester:
-- ✅ Toutes les tables
-- ✅ Toutes les relations
-- ✅ Les triggers (average_rating, review_count)
-- ✅ Les contraintes
-- ✅ Les requêtes complexes
-- ============================================================
