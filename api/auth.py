from fastapi import APIRouter, Depends, HTTPException, Request # Ajout de Request
from sqlalchemy.orm import Session
from pydantic import BaseModel
from database import get_db
from models import Utilisateur

router = APIRouter()

class LoginRequest(BaseModel):
    matricule: str
    mot_de_passe: str

@router.post("/connexion")
def login(request_data: LoginRequest, request: Request, db: Session = Depends(get_db)):
    # Recherche de l'utilisateur
    user = db.query(Utilisateur).filter(Utilisateur.matricule == request_data.matricule).first()
    
    if not user:
        raise HTTPException(status_code=404, detail="Utilisateur non trouvé")
    
    if not user.est_actif:
        raise HTTPException(status_code=403, detail="Votre compte est désactivé.")
    
    if user.mot_de_passe != request_data.mot_de_passe:
        raise HTTPException(status_code=401, detail="Mot de passe incorrect")
    
    # --- LA LIGNE MAGIQUE ICI ---
    # On stocke l'ID de la base Postgres dans la session du serveur
    request.session["user_id"] = user.id 
    
    return {
        "id": user.id, # Optionnel : envoyer l'ID au JS si besoin
        "nom_complet": user.nom_complet,
        "statut": user.statut,
        "message": "Connexion réussie"
    }

@router.post("/deconnexion")
async def logout(request: Request):
    # Supprime toutes les données de la session (dont le matricule)
    request.session.clear() 
    return {"status": "success", "message": "Session fermée"}