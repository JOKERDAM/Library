from fastapi import APIRouter, HTTPException, Depends, Request
from sqlalchemy.orm import Session
from database import get_db
from models import Emprunt, Livre, Utilisateur
from datetime import datetime

router = APIRouter()

@router.post("/api/emprunts/action")
async def gerer_action_emprunt(request: Request, data: dict, db: Session = Depends(get_db)):
    # 1. Vérification de la session utilisateur
    user_id = request.session.get("user_id")
    if not user_id:
        raise HTTPException(status_code=401, detail="Veuillez vous connecter pour effectuer cette action.")

    id_livre = data.get("id_livre")
    if not id_livre:
        raise HTTPException(status_code=400, detail="ID du livre manquant.")

    # 2. Vérification de l'existence de l'utilisateur dans Postgres
    user = db.query(Utilisateur).filter(Utilisateur.id == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="Utilisateur non trouvé dans la base de données.")

    # 3. Recherche d'un emprunt "en cours" pour ce livre par cet utilisateur
    emprunt_actif = db.query(Emprunt).filter(
        Emprunt.id_utilisateur == user_id,
        Emprunt.id_livre == id_livre,
        Emprunt.statut_emprunt == "encours"
    ).first()

    try:
        if emprunt_actif:
            # --- LOGIQUE DE RETOUR ---
            emprunt_actif.date_retour = datetime.now()
            emprunt_actif.statut_emprunt = "rendu"
            db.commit()
            return {
                "status": "rendu", 
                "message": "Livre rendu avec succès", 
                "bouton_texte": "Confirmer l'emprunt"
            }
        else:
            # --- LOGIQUE D'EMPRUNT ---
            nouvel_emprunt = Emprunt(
                id_utilisateur=user_id,
                id_livre=id_livre,
                date_emprunt=datetime.now(),
                statut_emprunt="encours"
            )
            db.add(nouvel_emprunt)
            db.commit()
            return {
                "status": "encours", 
                "message": "Emprunt enregistré", 
                "bouton_texte": "En cours (Cliquer pour rendre)"
            }
    except Exception as e:
        db.rollback()
        raise HTTPException(status_code=500, detail=f"Erreur base de données : {str(e)}")