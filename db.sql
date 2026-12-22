CREATE DATABASE youshop;

USE youshop;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nom VARCHAR (100)
);

CREATE TABLE produits (
    id INT AUTO_INCREMENT PRIMARY KEY UNIQUE NOT NULL,
    nom VARCHAR(100) UNIQUE,
    description VARCHAR(200) NOT NULL,
    prix DECIMAL (10,2),
    quantite INT NOT NULL,
    creation_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    categorie_id INT NOT NULL, 
    FOREIGN KEY (categorie_id) REFERENCES categories(id)
);


CREATE TABLE tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR (100)
);



CREATE TABLE contenir (
    produits_id INT NOT NULL,
    FOREIGN KEY (produits_id) REFERENCES produits(id),
    tags_id INT NOT NULL,
    FOREIGN KEY (tags_id) REFERENCES tags(id)
);


INSERT INTO categories (nom) VALUES
('Ordinateurs'),
('Accessoires'),
('Ecrans'),
('Smartphones')

INSERT INTO produits (nom, description, prix, quantite, categorie_id) VALUES
('Laptop HP', 'HP laptop with 16GB RAM', 7500.00, 10, 1),
('iPhone 15', 'Apple smartphone 128GB', 9500.00, 5, 2),
('Samsung TV', 'Samsung Smart TV 55 inches', 6200.00, 8, 3),
('Wireless Mouse', 'Bluetooth wireless mouse', 150.00, 25, 1),
('Mechanical Keyboard', 'RGB gaming keyboard', 450.00, 15, 1),
('Headphones', 'Wireless headphones with noise cancellation', 800.00, 12, 2),
('Office Chair', 'Comfortable ergonomic office chair', 1200.00, 7, 4),
('Desk Lamp', 'LED desk lamp', 180.00, 20, 4),
('USB Flash Drive', '64GB USB 3.0 flash drive', 90.00, 30, 2),
('Monitor Dell', 'Dell Full HD 24-inch monitor', 1800.00, 6, 3);


INSERT INTO tags (nom) VALUES
('HP'),
('Apple'),
('Samsung'),
('Dell'),
('Wireless'),
('Bluetooth'),
('Gaming'),
('RGB'),
('16GB RAM'),
('128GB'),
('55 inches'),
('Full HD'),
('Noise Cancellation'),
('Ergonomic'),
('LED'),
('64GB'),
('USB 3.0');

