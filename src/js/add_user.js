document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('form-etudiant');

    if (form) {
        form.addEventListener('submit', async (e) => {
            e.preventDefault();

            const payload = {
                matricule: document.getElementById('matricule').value,
                nom_complet: document.getElementById('nom_complet').value,
                email: document.getElementById('email').value,
                mot_de_passe: document.getElementById('password').value
            };

            const res = await fetch('/ajouter-etudiant', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            });

            if (res.ok) {
                alert("Étudiant créé !");
                window.location.href = "/home";
            } else {
                const err = await res.json();
                alert("Erreur : " + err.detail);
            }
        });
    }
});

// Cette fonction est appelée par le bouton "Supprimer" de ta Navbar
async function ouvrirModalSuppression() {
    const matricule = prompt("Entrez le matricule de l'étudiant à désactiver :");
    
    if (matricule) {
        const confirmation = confirm(`Êtes-vous sûr de vouloir désactiver le matricule ${matricule} ?`);
        
        if (confirmation) {
            try {
                const res = await fetch(`/desactiver-etudiant/${matricule}`, {
                    method: 'PUT'
                });
                const data = await res.json();
                
                if (res.ok) {
                    alert(data.message);
                } else {
                    alert("Erreur : " + data.detail);
                }
            } catch (error) {
                alert("Impossible de contacter le serveur.");
            }
        }
    }
}