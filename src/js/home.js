document.addEventListener('DOMContentLoaded', async () => {
    // Affichage du nom de l'utilisateur stocké au login
    const userName = localStorage.getItem('user_name');
    if (userName) {
        document.getElementById('user-display').innerText = userName;
    }

    try {
        const response = await fetch('http://127.0.0.1:8000/stats/dashboard');
        const data = await response.json();

        // Mise à jour des chiffres principaux
        document.getElementById('stat-total').innerText = data.total;
        document.getElementById('stat-dispo').innerText = data.disponibles;

        // Génération dynamique des cartes par type
        const containerTypes = document.getElementById('container-types');
        data.par_type.forEach(item => {
            const card = document.createElement('div');
            card.className = 'neu-card p-6 rounded-2xl text-center transition-transform hover:scale-105';
            card.innerHTML = `
                <p class="text-gray-500 text-xs font-bold mb-1 italic uppercase">${item.type}</p>
                <p class="text-3xl font-black text-gray-800">${item.count}</p>
            `;
            containerTypes.appendChild(card);
        });

    } catch (error) {
        console.error("Erreur lors du chargement des stats:", error);
    }
});