-- Création de la base de données

DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tifosi;


-- Création de l'utilisateur

CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'motdepasse';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;


-- Création des tables :

-- Table "marque"
CREATE TABLE marque (
    id_marque INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nom_marque VARCHAR(100) NOT NULL
);


-- Table "boisson"
CREATE TABLE boisson (
    id_boisson INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nom_boisson VARCHAR(100) NOT NULL,
    id_marque INT NOT NULL,
    CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

-- Table "ingredient"
CREATE TABLE ingredient (
    id_ingredient INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nom_ingredient VARCHAR(100) NOT NULL
);


-- Table "focaccia"
CREATE TABLE focaccia (
    id_focaccia INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nom_focaccia VARCHAR(100) UNIQUE NOT NULL,
    prix DECIMAL(5,2) NOT NULL CHECK(prix>=0)
);


-- Table d'association "focaccia_ingredient"
CREATE TABLE focaccia_ingredient (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite INT NOT NULL,

    PRIMARY KEY (id_focaccia, id_ingredient),

    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);



