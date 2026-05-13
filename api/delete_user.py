from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from database import get_db
from models import Utilisateur

router = APIRouter()

@router.delete("/api/supprimer-etudiant/{matricule}")
def delete_student(matricule: str, db: Session = Depends(get_db)):
    # 1. Rechercher l'étudiant par son matricule
    student = db.query(Utilisateur).filter(
        Utilisateur.matricule == matricule, 
        Utilisateur.statut == "etudiant"
    ).first()

    if not student:
        raise HTTPException(status_code=404, detail="Étudiant non trouvé")

    # 2. Désactivation (Suppression logique)
    student.est_actif = False
    db.commit()
    
    return {"message": f"L'étudiant {student.nom_complet} a été désactivé."}