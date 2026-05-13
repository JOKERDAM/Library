/**
 * Gestion du Catalogue UniLib
 */
window.tousLesLivres = [];
window.typeSelectionne = 'Tous';

document.addEventListener('DOMContentLoaded', () => {
    initialiserCatalogue();
});

async function initialiserCatalogue() {
    try {
        const response = await fetch('/api/livres');
        if (!response.ok) throw new Error("Erreur réseau");
        
        window.tousLesLivres = await response.json();
        
        genererFiltresTypes();
        configurerRecherche();
        filtrerEtAfficher();
    } catch (error) {
        console.error("Erreur chargement livres:", error);
    }
}

// Nettoyage pour recherche (ignore casses et accents)
function normaliser(str) {
    return str.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
}

function genererFiltresTypes() {
    const container = document.getElementById('categories-container');
    if (!container) return;

    const types = ['Tous', ...new Set(window.tousLesLivres.map(l => l.type))];

    container.innerHTML = types.map(t => `
        <button onclick="window.changerType('${t}')" 
            class="px-5 py-2 rounded-xl font-bold text-[10px] transition-all 
            ${window.typeSelectionne === t ? 'bg-olive text-white shadow-md' : 'bg-white text-gray-600 shadow-sm'}">
            ${t.toUpperCase()}
        </button>
    `).join('');
}

window.changerType = function(t) {
    window.typeSelectionne = t;
    genererFiltresTypes();
    filtrerEtAfficher();
};

function configurerRecherche() {
    const input = document.getElementById('search-input');
    if (input) {
        input.addEventListener('input', () => filtrerEtAfficher());
    }
}

function filtrerEtAfficher() {
    const recherche = normaliser(document.getElementById('search-input')?.value || "");
    
    const resultats = window.tousLesLivres.filter(livre => {
        const matchType = (window.typeSelectionne === 'Tous' || livre.type === window.typeSelectionne);
        const matchTexte = normaliser(livre.titre).includes(recherche) || 
                           normaliser(livre.auteur).includes(recherche);
        return matchType && matchTexte;
    });

    const grille = document.getElementById('grid-livres');
    if (!grille) return;

    grille.innerHTML = resultats.map(l => `
        <div class="neu-card p-4 rounded-2xl cursor-pointer hover:scale-105 transition-transform" 
             onclick='window.ouvrirModale(${JSON.stringify(l).replace(/'/g, "&apos;")})'>
            <img src="${l.image}" class="w-full h-44 object-cover rounded-xl mb-3">
            <h3 class="font-bold text-gray-800 text-sm truncate">${l.titre}</h3>
            <p class="text-[10px] text-olive font-bold uppercase">${l.type}</p>
        </div>
    `).join('');
}

window.ouvrirModale = function(livre) {
    const modale = document.getElementById('modal-details');
    
    document.getElementById('modal-content').innerHTML = `
        <div class="text-center">
            <img src="${livre.image}" class="w-32 h-44 mx-auto rounded-lg shadow-md mb-4 object-cover">
            <h2 class="text-lg font-black text-gray-800">${livre.titre}</h2>
            <p class="text-olive text-xs mb-4 italic">${livre.auteur}</p>
            <div class="p-3 bg-gray-50 rounded-xl border border-gray-100">
                <span class="text-[10px] text-gray-400 font-bold uppercase block mb-1">Catégorie</span>
                <span class="text-sm font-bold text-gray-700">${livre.type}</span>
            </div>
        </div>
    `;

    document.getElementById('modal-footer').innerHTML = `
        <button id="btn-action-emprunt" onclick="window.executerAction(${livre.id})" 
            class="w-full py-4 rounded-2xl font-bold bg-olive text-white shadow-lg uppercase text-[10px] transition-colors">
            Confirmer l'emprunt
        </button>
    `;

    modale.classList.replace('hidden', 'flex');
};

window.executerAction = async function(idLivre) {
    const btn = document.getElementById('btn-action-emprunt');
    
    try {
        const res = await fetch('/api/emprunts/action', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ id_livre: idLivre })
        });

        const data = await res.json();

        if (res.ok) {
            btn.innerText = data.bouton_texte;
            if (data.status === "encours") {
                btn.classList.replace('bg-olive', 'bg-orange-500');
            } else {
                btn.classList.replace('bg-orange-500', 'bg-olive');
                setTimeout(() => window.fermerModale(), 800);
            }
        } else {
            alert(data.detail || "Erreur lors de l'action.");
        }
    } catch (err) {
        console.error("Erreur serveur:", err);
    }
};

window.fermerModale = () => {
    document.getElementById('modal-details')?.classList.replace('flex', 'hidden');
};