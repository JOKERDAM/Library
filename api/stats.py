from fastapi import APIRouter, Depends
from sqlalchemy import func
from sqlalchemy.orm import Session
from database import get_db
from models import Livre

router = APIRouter(prefix="/stats")

@router.get("/dashboard")
def get_dashboard_stats(db: Session = Depends(get_db)):
    # 1. Nombre total de livres
    total_livres = db.query(Livre).count()
    
    # 2. Nombre de livres disponibles
    disponibles = db.query(Livre).filter(Livre.statut == "disponible").count()
    
    # 3. Nombre de livres par type
    # Retourne une liste de tuples : [('Informatique', 5), ('Roman', 3)]
    par_type = db.query(Livre.type, func.count(Livre.id)).group_by(Livre.type).all()
    
    return {
        "total": total_livres,
        "disponibles": disponibles,
        "par_type": [{"type": t[0], "count": t[1]} for t in par_type if t[0] is not None]
    }