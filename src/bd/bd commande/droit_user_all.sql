-- Donne tous les droits sur la table à ivan
GRANT ALL PRIVILEGES ON TABLE utilisateurs TO ivan;

-- Si tu as d'autres tables (livres, emprunts), fais de même
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ivan;
