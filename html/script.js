let isCardVisible = false;

window.addEventListener('message', function(event) {
    const data = event.data;
    
    if (data.action === 'showID') {
        showID(data.data);
    } else if (data.action === 'hideID') {
        hideID();
    }
});

function showID(info) {
    const idCard = document.getElementById('id-card');
    if (!idCard) {
        console.error('[LSV_LSPD_ID] id-card element not found!');
        return;
    }

    document.getElementById('name').textContent = `${info.firstName} ${info.lastName}`;
    document.getElementById('rank').textContent = info.rank.toUpperCase();
    document.getElementById('badge-number').textContent = info.badgeNumber;
    document.getElementById('citizen-id').textContent = info.citizenId;
    document.getElementById('birth-date').textContent = formatDate(info.birthDate);

    idCard.classList.remove('active');

    setTimeout(() => {
        idCard.classList.add('active');
        isCardVisible = true;
    }, 10);
}

function hideID() {
    const idCard = document.getElementById('id-card');
    idCard.classList.remove('active');
    isCardVisible = false;

    fetch('https://lsv_lspd_id/closeID', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({})
    }).catch(() => {});
}

function formatDate(dateString) {
    if (!dateString) return '-';
    const date = new Date(dateString);
    return date.toLocaleDateString('de-DE');
}

document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape' && isCardVisible) {
        hideID();
    }
});