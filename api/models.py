from sqlalchemy import Column, Integer, String, Boolean, Date, ForeignKey
from database import Base
from datetime import datetime

class Utilisateur(Base):
    __tablename__ = "utilisateurs"
    id = Column(Integer, primary_key=True, index=True)
    matricule = Column(String(50), unique=True, index=True, nullable=False)
    nom_complet = Column(String(100))
    email = Column(String(100), unique=True, nullable=False)
    mot_de_passe = Column(String(255), nullable=False)
    est_actif = Column(Boolean, default=True)
    statut = Column(String(20), default="etudiant")

class Livre(Base):
    __tablename__ = "livres"
    id = Column(Integer, primary_key=True, index=True)
    id_inter = Column(String(50))
    titre = Column(String(255), nullable=False)
    auteur = Column(String(255))
    type = Column(String(50))
    image = Column(String(255))
    statut = Column(String(20), default="disponible")

class Emprunt(Base):
    __tablename__ = "emprunts"
    id = Column(Integer, primary_key=True, index=True)
    id_utilisateur = Column(Integer, ForeignKey("utilisateurs.id"))
    id_livre = Column(Integer, ForeignKey("livres.id"))
    date_emprunt = Column(Date, default=datetime.now)
    date_retour = Column(Date, nullable=True)
    statut_emprunt = Column(String, default="en cours")

class Utilisateur(Base):
    __tablename__ = "utilisateurs" # Nom exact de ta table

    __table_args__ = {'extend_existing': True}

    id = Column(Integer, primary_key=True, index=True)
    matricule = Column(String, unique=True, index=True)
    nom_complet = Column(String) # Corrigé (avant c'était nom/prenom)
    email = Column(String, unique=True)
    mot_de_passe = Column(String)
    est_actif = Column(Boolean, default=True)
    statut = Column(String)