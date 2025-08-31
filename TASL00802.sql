CREATE DATABASE TASK008
GO

USE TASK008
GO

CREATE SCHEMA TASK00801
GO

CREATE TABLE actor (
    actor_id INT PRIMARY KEY,
    actor_fname VARCHAR(50),
    actor_lname VARCHAR(50),
    actor_gender VARCHAR(1)
)

CREATE TABLE director (
    director_id INT PRIMARY KEY,
    director_fname VARCHAR(50),
    director_lname VARCHAR(50)
)

CREATE TABLE movie (
    movie_id INT PRIMARY KEY,
    movie_title VARCHAR(50),
    movie_year INT,
    movie_time INT,
    movie_lang VARCHAR(50),
    movie_date_release DATE,
    movie_release_country VARCHAR(50)
)

CREATE TABLE reviewer (
    reviewer_id INT PRIMARY KEY,
    reviewer_name VARCHAR(50)
)

CREATE TABLE genres (
    genres_id INT PRIMARY KEY,
    genres_title VARCHAR(50)
)

CREATE TABLE movie_cast (
    actor_id INT,
    movie_id INT,
    role   VARCHAR(50),
    PRIMARY KEY (actor_id, movie_id),
    FOREIGN KEY (actor_id) REFERENCES actor(actor_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
)

CREATE TABLE movie_direction (
    dirctor_id INT,
    movie_id INT,
    PRIMARY KEY (dirctor_id, movie_id),
    FOREIGN KEY (dirctor_id) REFERENCES director(director_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
)

CREATE TABLE rating (
    movie_id INT,
    rev_id INT,
    rev_stars INT,
    numberof_ratings INT,
    PRIMARY KEY (movie_id, rev_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (rev_id) REFERENCES reviewer(rev_id)
)

CREATE TABLE movie_genres (
    movie_id INT,
    gen_id INT,
    PRIMARY KEY (movie_id, gen_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (gen_id) REFERENCES genres(gen_id)
)



