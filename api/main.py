from fastapi import FastAPI, Depends
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles
from sqlalchemy.orm import Session
from typing import List

# On importe nos modules
from database import engine, Base, get_db
from models import Livre
import auth
import stats
import add_livre
import add_user
import delete_user
import get_livres
import emprunts

from starlette.middleware.sessions import SessionMiddleware

# Création des tables
Base.metadata.create_all(bind=engine)

app = FastAPI(title="UniLib API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

# Inclusion du routeur fichier python
app.include_router(auth.router)
app.include_router(stats.router)
app.include_router(add_livre.router)
app.include_router(add_user.router)
app.include_router(delete_user.router)
app.include_router(get_livres.router)
app.include_router(emprunts.router)

app.add_middleware(SessionMiddleware, secret_key="clé_session")

# Montage des dossiers
app.mount("/pages", StaticFiles(directory="../src/pages"), name="pages")
app.mount("/src", StaticFiles(directory="../src"), name="src") # Pour accéder au JS

@app.get("/")
def read_root():
    return FileResponse("../index.html")

@app.get("/home")
def read_home():
    return FileResponse("../src/pages/home.html")

@app.get("/livres")
def read_livres():
    return FileResponse("../src/pages/livres.html")

@app.get("/ajouter-livre")
def read_add_livre():
    # Assure-toi que le nom du fichier est bien ajouter_livre.html
    return FileResponse("../src/pages/ajouter_livre.html")

@app.get("/ajouter-etudiant")
def read_add_user():
    # Assure-toi que le nom du fichier est bien ajouter_etudiant.html
    return FileResponse("../src/pages/ajouter_etudiant.html")

# Tes routes de recherche restent ici pour l'instant
@app.get("/types-livres", response_model=List[str])
def get_types_livres(db: Session = Depends(get_db)):
    types = db.query(Livre.type).distinct().all()
    return [t[0] for t in types if t[0] is not None]

@app.get("/livres-recherche")
def search_livres(q: str = "", type_filtre: str = None, db: Session = Depends(get_db)):
    query = db.query(Livre)
    if q:
        query = query.filter((Livre.titre.ilike(f"%{q}%")) | (Livre.auteur.ilike(f"%{q}%")))
    if type_filtre and type_filtre != "Tous":
        query = query.filter(Livre.type == type_filtre)
    return query.all()

app.add_middleware(
    SessionMiddleware, 
    secret_key="ton_secret_gabonnais",
    session_cookie="unilib_session",
    max_age=None  # La session meurt quand on ferme le navigateur
)