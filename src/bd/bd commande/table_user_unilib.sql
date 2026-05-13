-- Création de la table des utilisateurs
CREATE TABLE utilisateurs (
    id SERIAL PRIMARY KEY,
    matricule VARCHAR(50) UNIQUE NOT NULL, -- Champ matricule après ID
    nom_complet VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,    -- Champ mot de passe après Email
    est_actif BOOLEAN DEFAULT TRUE,
    statut VARCHAR(20) DEFAULT 'etudiant'  -- Champ statut après est_actif
);
