from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from database import get_db
from models import Utilisateur
from pydantic import BaseModel

router = APIRouter()

# Schéma pour l'ajout
class UserCreate(BaseModel):
    matricule: str
    nom_complet: str
    email: str
    mot_de_passe: str

@router.post("/ajouter-etudiant")
def create_student(user_data: UserCreate, db: Session = Depends(get_db)):
    # Vérifier si le matricule existe déjà
    existing = db.query(Utilisateur).filter(Utilisateur.matricule == user_data.matricule).first()
    if existing:
        raise HTTPException(status_code=400, detail="Ce matricule est déjà utilisé.")
    
    new_user = Utilisateur(
        matricule=user_data.matricule,
        nom_complet=user_data.nom_complet,
        email=user_data.email,
        mot_de_passe=user_data.mot_de_passe,
        est_actif=True,    # Forcé à True
        statut="etudiant"  # Forcé à etudiant
    )
    db.add(new_user)
    db.commit()
    return {"message": "Étudiant ajouté avec succès !"}

@router.put("/desactiver-etudiant/{matricule}")
def deactivate_student(matricule: str, db: Session = Depends(get_db)):
    user = db.query(Utilisateur).filter(Utilisateur.matricule == matricule).first()
    if not user:
        raise HTTPException(status_code=404, detail="Étudiant non trouvé avec ce matricule.")
    
    user.est_actif = False  # Mise à jour du champ
    db.commit()
    return {"message": f"Le compte de l'étudiant {user.nom_complet} a été désactivé."}