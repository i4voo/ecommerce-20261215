CREATE TABLE IF NOT EXISTS categorie (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL
);
INSERT INTO categorie (nom) VALUES ('Men''s'), ('Women''s'), ('Kid''s');
INSERT INTO categorie (nom) VALUES ('All');

CREATE TABLE IF NOT EXISTS produit (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    prix REAL NOT NULL,
    image TEXT,
    description TEXT,
    categorie_id INTEGER NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

INSERT INTO categorie (nom) VALUES ('Men'), ('Women'), ('Kids');

INSERT INTO produit (nom, prix, image, description, categorie_id) VALUES
('Classic Spring', 120.00, 'men-01.jpg', 'Description', 1),
('Air Force 1 X', 90.00, 'men-02.jpg', 'Description', 1),
('New Green Jacket', 75.00, 'women-01.jpg', 'Description', 2),
('School Collection', 80.00, 'kid-01.jpg', 'Description', 3);