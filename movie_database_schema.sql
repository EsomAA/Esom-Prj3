
-- Enable foreign key constraints
PRAGMA foreign_keys = ON;

-- Drop old tables if they exist
DROP TABLE IF EXISTS movie_actors;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS actors;
DROP TABLE IF EXISTS directors;
DROP TABLE IF EXISTS genres;

-- Genres table
CREATE TABLE genres (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

-- Directors table
CREATE TABLE directors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    birth_year INTEGER
);

-- Movies table
CREATE TABLE movies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    release_year INTEGER,
    rating REAL,
    genre_id INTEGER,
    director_id INTEGER,
    FOREIGN KEY (genre_id) REFERENCES genres(id),
    FOREIGN KEY (director_id) REFERENCES directors(id)
);

-- Actors table
CREATE TABLE actors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    birth_year INTEGER
);

-- Users table
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE
);

-- Reviews table
CREATE TABLE reviews (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    movie_id INTEGER,
    review_text TEXT,
    rating INTEGER CHECK(rating BETWEEN 1 AND 10),
    review_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (movie_id) REFERENCES movies(id)
);

-- Junction table: Movie_Actors (many-to-many)
CREATE TABLE movie_actors (
    movie_id INTEGER,
    actor_id INTEGER,
    PRIMARY KEY (movie_id, actor_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (actor_id) REFERENCES actors(id)
);

-- Insert data into genres
INSERT INTO genres (name) VALUES
('Action'),
('Comedy'),
('Drama'),
('Sci-Fi'),
('Horror');

-- Insert data into directors
INSERT INTO directors (name, birth_year) VALUES
('Christopher Nolan', 1970),
('Quentin Tarantino', 1963),
('Greta Gerwig', 1983);

-- Insert data into movies
INSERT INTO movies (title, release_year, rating, genre_id, director_id) VALUES
('Inception', 2010, 8.8, 4, 1),
('Pulp Fiction', 1994, 8.9, 1, 2),
('Lady Bird', 2017, 7.4, 3, 3);

-- Insert data into actors
INSERT INTO actors (name, birth_year) VALUES
('Leonardo DiCaprio', 1974),
('Samuel L. Jackson', 1948),
('Saoirse Ronan', 1994);

-- Insert data into users
INSERT INTO users (username, email) VALUES
('esomchukwu', 'esom@example.com'),
('moviebuff123', 'buff@example.com');

-- Insert data into reviews
INSERT INTO reviews (user_id, movie_id, review_text, rating) VALUES
(1, 1, 'Mind-blowing visuals and story!', 9),
(2, 2, 'Classic Tarantino masterpiece.', 10),
(1, 3, 'Touching and beautifully directed.', 8);

-- Insert data into movie_actors
INSERT INTO movie_actors (movie_id, actor_id) VALUES
(1, 1),
(2, 2),
(3, 3);
