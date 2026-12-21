CREATE DATABASE youshop;


CREATE TABLE categorie (
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nom VARCHAR (100)
);
CREATE TABLE prodouit (
    id INT AUTO_INCREMENT UNIQUE NOT NULL,
    nom VARCHAR(100) UNIQUE,
    description VARCHAR(200) NOT NULL,
    prix DECIMAL (10.2),
    quantite INT NOT NULL,
    creation_date DATE NOT NULL,
    categorie_id INT NOT NULL, 
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
)

CREATE TABLE tag (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR (100)
)

CREATE TABLE contenir (
    id INT AUTO_INCREMENT UNIQUE PRIMARY KEY,
    prodouit_id INT NOT NULL,
    FOREIGN KEY (prodouit_id) REFERENCES prodouit(id),
    tag_id INT NOT NULL,
    FOREIGN KEY (tag_id) REFERENCES tag(id)
)
