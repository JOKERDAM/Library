from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from database import get_db
from models import Livre

router = APIRouter()

@router.get("/api/livres")
def get_all_books(db: Session = Depends(get_db)):
    # On récupère tous les livres
    return db.query(Livre).all()