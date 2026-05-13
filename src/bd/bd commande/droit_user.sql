-- Donner l'accès à la base
GRANT CONNECT ON DATABASE mabase TO ivan;

-- Donner tous les droits sur le schéma public
GRANT ALL ON SCHEMA public TO ivan;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ivan;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO ivan;
GRANT CREATE ON SCHEMA public TO ivan;

-- Rendre ivan propriétaire du schéma public (optionnel mais recommandé)
ALTER SCHEMA public OWNER TO ivan;