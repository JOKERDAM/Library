CREATE TABLE livres (
    id SERIAL PRIMARY KEY,
    id_inter VARCHAR(50),
    titre VARCHAR(255) NOT NULL,
    auteur VARCHAR(255),
    type VARCHAR(50),
    image VARCHAR(255),                    -- Champ pour l'URL de l'image
    statut VARCHAR(20) DEFAULT 'disponible' -- Toujours en dernière position
);