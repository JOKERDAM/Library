document.addEventListener('DOMContentLoaded', async () => {
    const typeSelect = document.getElementById('type-select');
    const containerNouveauType = document.getElementById('container-nouveau-type');
    const nouveauTypeInput = document.getElementById('nouveau-type');
    const form = document.getElementById('form-livre');

    /**
     * 1. CHARGEMENT DYNAMIQUE DES TYPES EXISTANTS
     */
    try {
        const response = await fetch('/get-types');
        if (response.ok) {
            const types = await response.json();
            
            // On ajoute chaque type trouvé avant l'option "NEW"
            types.forEach(type => {
                const opt = document.createElement('option');
                opt.value = type;
                opt.textContent = type;
                // L'index lastElementChild est l'option "+ Nouveau Type..."
                typeSelect.insertBefore(opt, typeSelect.lastElementChild);
            });
        }
    } catch (e) { 
        console.error("Erreur lors du chargement des types:", e); 
    }

    /**
     * 2. GESTION DE L'AFFICHAGE DU CHAMP "NOUVEAU TYPE"
     * On utilise le conteneur dédié dans ton HTML
     */
    typeSelect.addEventListener('change', () => {
        if (typeSelect.value === "NEW") {
            containerNouveauType.classList.remove('hidden');
            nouveauTypeInput.required = true;
            nouveauTypeInput.focus();
        } else {
            containerNouveauType.classList.add('hidden');
            nouveauTypeInput.required = false;
            nouveauTypeInput.value = ""; 
        }
    });

    /**
     * 3. ENREGISTREMENT DU LIVRE
     */
    form.addEventListener('submit', async (e) => {
        e.preventDefault();

        // Récupération de la valeur (soit le select, soit l'input si NEW)
        const typeFinal = typeSelect.value === "NEW" 
            ? nouveauTypeInput.value.trim() 
            : typeSelect.value;

        if (!typeFinal) {
            alert("Veuillez sélectionner ou saisir une catégorie.");
            return;
        }

        const payload = {
            id_inter: document.getElementById('id_inter').value,
            titre: document.getElementById('titre').value,
            auteur: document.getElementById('auteur').value,
            type: typeFinal,
            image: document.getElementById('image').value || null // Null si vide
        };

        try {
            const res = await fetch('/api/ajouter-livre', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            });

            if (res.ok) {
                alert(`Succès : Le livre "${payload.titre}" a été ajouté.`);
                window.location.href = "/home"; 
            } else {
                const err = await res.json();
                alert("Erreur du serveur : " + (err.detail || "Impossible d'enregistrer"));
            }
        } catch (error) {
            console.error("Erreur réseau:", error);
            alert("Erreur de connexion au serveur.");
        }
    });
});