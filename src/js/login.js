document.getElementById('loginForm').addEventListener('submit', async (e) => {
    e.preventDefault(); // Empêche le rechargement de la page

    const matricule = document.getElementById('matricule').value;
    const password = document.getElementById('password').value;
    const errorMessage = document.getElementById('error-message');
    const submitBtn = document.getElementById('submitBtn');

    // Petit effet de chargement
    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Vérification...';
    errorMessage.classList.add('hidden');

    try {
        const response = await fetch('http://127.0.0.1:8000/connexion', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                matricule: matricule,
                mot_de_passe: password
            })
        });

        const data = await response.json();

        if (response.ok) {
            // Vérification du statut étudiant (comme demandé)
            if (data.statut === "etudiant") {
                // Stockage des infos pour la session
                localStorage.setItem('user_name', data.nom_complet);
                // Redirection vers home.html (dans src/pages)
                window.location.href = "/home";
            } else {
                showError("Accès réservé aux étudiants.");
            }
        } else {
            showError(data.detail || "Matricule ou mot de passe incorrect.");
        }
    } catch (error) {
        showError("Erreur de connexion au serveur.");
    } finally {
        submitBtn.innerHTML = 'Se connecter';
    }
});

function showError(msg) {
    const errorDiv = document.getElementById('error-message');
    errorDiv.innerText = msg;
    errorDiv.classList.remove('hidden');
}