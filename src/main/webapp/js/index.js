function openAuthModal() {
    document.getElementById('auth-modal').classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeAuthModal() {
    document.getElementById('auth-modal').classList.remove('active');
    document.body.style.overflow = 'auto';
    clearMessage('login-message');
    clearMessage('register-message');
}


document.getElementById('auth-modal').addEventListener('click', function (e) {
    if (e.target === this) {
        closeAuthModal();
    }
});

// Close modal with Escape key
document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeAuthModal();
    }
});

function switchTab(tab) {
    const tabs = document.querySelectorAll('.tab');
    const forms = document.querySelectorAll('.form-content');

    tabs.forEach(t => t.classList.remove('active'));
    forms.forEach(f => f.classList.remove('active'));

    if (tab === 'login') {
        tabs[0].classList.add('active');
        document.getElementById('login-form').classList.add('active');
        clearMessage('register-message');
    } else {
        tabs[1].classList.add('active');
        document.getElementById('register-form').classList.add('active');
        clearMessage('login-message');
    }
}

function showMessage(elementId, message, type) {
    const messageEl = document.getElementById(elementId);
    messageEl.textContent = message;
    messageEl.className = `message ${type}`;
}

function clearMessage(elementId) {
    const messageEl = document.getElementById(elementId);
    messageEl.className = 'message';
    messageEl.textContent = '';
}

function handleRegister() {
    const username = document.getElementById('register-username').value.trim();
    const password = document.getElementById('register-password').value;
    const confirmPassword = document.getElementById('register-password-confirm').value;

    if (!username || !password || !confirmPassword) {
        showMessage('register-message', 'Te rugăm să completezi toate câmpurile!', 'error');
        return;
    }

    if (username.length < 3) {
        showMessage('register-message', 'Numele de utilizator trebuie să aibă cel puțin 3 caractere!', 'error');
        return;
    }

    if (password.length < 6) {
        showMessage('register-message', 'Parola trebuie să aibă cel puțin 6 caractere!', 'error');
        return;
    }

    if (password !== confirmPassword) {
        showMessage('register-message', 'Parolele nu se potrivesc!', 'error');
        return;
    }

    const users = JSON.parse(localStorage.getItem('lifesbalancer_users')) || {};

    if (users[username]) {
        showMessage('register-message', 'Acest nume de utilizator există deja!', 'error');
        return;
    }

    users[username] = {
        password: password,
        registeredAt: new Date().toISOString()
    };

    localStorage.setItem('lifesbalancer_users', JSON.stringify(users));

    showMessage('register-message', `Cont creat cu succes! Bine ai venit, ${username}!`, 'success');

    document.getElementById('register-username').value = '';
    document.getElementById('register-password').value = '';
    document.getElementById('register-password-confirm').value = '';

    setTimeout(() => {
        localStorage.setItem('lifesbalancer_current_user', username);
        closeAuthModal();
        location.reload();
    }, 2000);
}

function handleLogin() {
    const username = document.getElementById('login-username').value.trim();
    const password = document.getElementById('login-password').value;

    if (!username || !password) {
        showMessage('login-message', 'Te rugăm să completezi toate câmpurile!', 'error');
        return;
    }

    const users = JSON.parse(localStorage.getItem('lifesbalancer_users')) || {};

    if (!users[username]) {
        showMessage('login-message', 'Ne pare rău, dar acest utilizator nu există. Te rugăm să te înregistrezi mai întâi.', 'error');
        return;
    }

    if (users[username].password !== password) {
        showMessage('login-message', 'Ne pare rău, dar parola este incorectă. Te rugăm să încerci din nou.', 'error');
        return;
    }

    localStorage.setItem('lifesbalancer_current_user', username);

    showMessage('login-message', `Bine ai revenit, ${username}!`, 'success');

    setTimeout(() => {
        closeAuthModal();
        location.reload();
    }, 1500);
}

document.getElementById('login-password').addEventListener('keypress', function (e) {
    if (e.key === 'Enter') {
        handleLogin();
    }
});

document.getElementById('register-password-confirm').addEventListener('keypress', function (e) {
    if (e.key === 'Enter') {
        handleRegister();
    }
});