// Affiche la modal
function ouvrirModalSuppression() {
    const modal = document.getElementById('modal-delete');
    modal.classList.remove('hidden');
    modal.classList.add('flex');
    document.getElementById('delete-matricule-input').focus();
}

// Ferme la modal
function fermerModalSuppression() {
    const modal = document.getElementById('modal-delete');
    modal.classList.add('hidden');
    modal.classList.remove('flex');
    document.getElementById('delete-matricule-input').value = ""; // Reset l'input
}

// Action de suppression
async function confirmerSuppression() {
    const matricule = document.getElementById('delete-matricule-input').value;
    
    if (!matricule) {
        alert("Veuillez entrer un matricule.");
        return;
    }

    try {
        const res = await fetch(`/api/supprimer-etudiant/${matricule}`, {
            method: 'DELETE',
            headers: { 'Content-Type': 'application/json' }
        });

        const data = await res.json();

        if (res.ok) {
            alert("Succès : " + data.message);
            window.location.reload();
        } else {
            alert("Erreur : " + data.detail);
        }
    } catch (error) {
        console.error("Erreur:", error);
        alert("Impossible de contacter le serveur.");
    } finally {
        fermerModalSuppression();
    }
}

// Rendre les fonctions accessibles au bouton HTML
window.ouvrirModalSuppression = ouvrirModalSuppression;
window.fermerModalSuppression = fermerModalSuppression;
window.confirmerSuppression = confirmerSuppression;