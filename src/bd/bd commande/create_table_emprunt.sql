-- Création de la table des emprunts (Version simplifiée)
CREATE TABLE emprunts (
    id SERIAL PRIMARY KEY,
    id_utilisateur INTEGER REFERENCES utilisateurs(id), -- Qui emprunte
    id_livre INTEGER REFERENCES livres(id),             -- Quel livre
    date_emprunt DATE DEFAULT CURRENT_DATE,             -- Date de sortie
    date_retour DATE,                                   -- Date de retour effective
    statut_emprunt VARCHAR(20) DEFAULT 'en cours'       -- 'en cours' ou 'rendu'
);
