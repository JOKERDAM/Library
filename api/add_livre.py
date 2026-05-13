from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from database import get_db
from models import Livre
from pydantic import BaseModel

router = APIRouter()

# Schéma de validation pour l'entrée des données
class LivreCreate(BaseModel):
    id_inter: str
    titre: str
    auteur: str
    type: str
    image: str | None = None

@router.get("/get-types")
def get_existing_types(db: Session = Depends(get_db)):
    # Récupère les types uniques pour remplir le menu déroulant
    types = db.query(Livre.type).distinct().all()
    return [t[0] for t in types if t[0] is not None]

@router.post("/api/ajouter-livre")
def add_new_book(book: LivreCreate, db: Session = Depends(get_db)):
    # Vérification d'unicité
    existing = db.query(Livre).filter(Livre.id_inter == book.id_inter).first()
    if existing:
        raise HTTPException(status_code=400, detail="Cet ID interne existe déjà.")
    
    new_book = Livre(
        id_inter=book.id_inter,
        titre=book.titre,
        auteur=book.auteur,
        type=book.type,
        image=book.image,
        statut="disponible" # Valeur forcée par défaut
    )
    db.add(new_book)
    db.commit()
    return {"message": "Livre ajouté avec succès !"}