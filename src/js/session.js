/**
 * UniLib - Système de Gestion de Session Renforcé
 * Empêche le flash visuel et bloque le retour arrière après déconnexion.
 */

(function() {
    // 1. Vérification immédiate avant même le rendu de la page
    const user = localStorage.getItem('user_name');
    const path = window.location.pathname;
    
    // On définit si on est sur la page de login (racine / ou index.html)
    const isLoginPage = path === '/' || path.includes('index.html');

    if (!user && !isLoginPage) {
        // Redirection instantanée vers la racine si non connecté
        window.location.replace("/");
    } else {
        // Si connecté ou sur login, on autorise l'affichage
        document.documentElement.style.visibility = 'visible';
        
        // Une fois que le DOM est prêt, on s'assure que le body est visible
        document.addEventListener('DOMContentLoaded', () => {
            if (document.body) {
                document.body.style.visibility = 'visible';
                document.body.style.opacity = '1';
            }
        });
    }
})();

/**
 * Surveillance des événements de navigation (Anti-Cache)
 */
window.addEventListener('pageshow', (event) => {
    // Si l'utilisateur revient en arrière, le navigateur peut charger une version "persitée"
    // On force la re-vérification du localStorage
    if (event.persisted || !localStorage.getItem('user_name')) {
        const path = window.location.pathname;
        if (path !== '/' && !path.includes('index.html')) {
            window.location.replace("/");
        }
    }
});

/**
 * Fonction de déconnexion globale
 */
async function deconnexion() {
    try {
        // Appel au serveur pour vider la session Python (request.session.clear())
        await fetch('/deconnexion', { 
            method: 'POST',
            headers: { 'Content-Type': 'application/json' }
        });
    } catch (error) {
        console.error("Erreur lors de la fermeture de session serveur:", error);
    } finally {
        // Nettoyage complet des données locales
        localStorage.clear();
        
        // Redirection vers l'index en remplaçant l'historique
        window.location.replace("/");
    }
}

// Exportation de la fonction pour le bouton HTML
window.deconnexion = deconnexion;