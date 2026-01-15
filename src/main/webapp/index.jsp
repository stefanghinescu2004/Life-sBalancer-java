<%@ page pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="ro">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Life's Balancer</title>
    <link rel="icon" href="assets/images/plant.png">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="styles/index.css">
    <script src="js/index.js"></script>
</head>

<body>

    <header class="header" id="header">
        <div class="container nav-container">
            <h1 class="logo">Life's <span class="highlight">Balancer</span></h1>
            <nav class="navbar">
                <ul>
                    <li><a href="#" class="active">Acasă</a></li>
                    <li><a href="webpages/pagina2.html">Despre Noi</a></li>
                    <li><a href="pagina1.jsp">Servicii</a></li>
                    <li><a href="#footer">Contact</a></li>
                </ul>
            </nav>
            <a href="#" class="btn btn-primary nav-btn" onclick="openAuthModal(); return false;">Sign Up</a>
        </div>
    </header>

    <section class="hero-section">
        <div class="hero-overlay"></div>
        <div class="container hero-content">
            <span class="subheading">Iubește-te pe tine în primul rând</span>
            <h1>Găsește echilibrul între <br> minte, trup și suflet</h1>
            <p>Platforma ta dedicată pentru sănătate mintală și o viață organizată.</p>
            <div class="hero-buttons">
                <button class="btn btn-primary">Contactează-ne</button>
                <button class="btn btn-outline">Află mai multe</button>
            </div>
        </div>
    </section>

    <section class="features-section">
        <div class="container grid-3">
            <div class="feature-card">
                <div class="icon-placeholder">
                    <img src="assets/images/vegetable.png" class="icon-image" id="img-nutrition">
                </div>
                <h3>Nutriție</h3>
                <p>Planuri alimentare echilibrate pentru energie maximă.</p>
            </div>
            <div class="feature-card">
                <div class="icon-placeholder">
                    <img src="assets/images/mind.png" class="icon-image " id="img-mindfulness">
                </div>
                <h3>Mindfulness</h3>
                <p>Tehnici de meditație și relaxare zilnică.</p>
            </div>
            <div class="feature-card">
                <div class="icon-placeholder">
                    <img src="assets/images/running.png" class="icon-image" id="img-sport">
                </div>
                <h3>Sport</h3>
                <p>Exerciții fizice adaptate nivelului tău.</p>
            </div>
        </div>
    </section>

    <section class="about-section">
        <div class="container split-layout">
            <div class="about-image-wrapper">
                <div class="main-img-placeholder">
                </div>
                <div class="floating-badge">
                    <div class="badge-icon"></div>
                    <div>
                        <span class="count-users">1000+</span>
                        <span class="text-users">Utilizatori fericiți</span>
                    </div>
                </div>
            </div>

            <div class="about-text">
                <span class="subheading">Cine suntem?</span>
                <h2>Mănânci mai bine, trăiești mai bine</h2>
                <p class="lead">Dacă ai o nutriție mai bună și viața ta va fi mai bună.</p>
                <p>Misiunea noastră este să te punem pe o traiectorie bună, să ai o productivitate mai mare, o stare de
                    bine generală și să fii mai fericit în viața ta de zi cu zi.</p>

                <ul class="check-list">
                    <li>Planuri de nutriție personalizate</li>
                    <li>Consultații cu experți în nutriție</li>
                    <li>Resurse educaționale și articole</li>
                    <li>Comunitate activă de suport </li>
                </ul>
                <a href="#" class="btn btn-secondary">Află mai multe</a>
            </div>
        </div>
    </section>

    <section class="services-section">
        <div class="container">
            <div class="section-header center">
                <span class="subheading">Ce facem noi</span>
                <h2>Serviciile Noastre</h2>
            </div>

            <div class="grid-cards">
                <div class="service-item">
                    <div class="service-img-placeholder">
                        <img class="service-image" src="assets/images/workout-routines.png">
                    </div>
                    <div class="service-content">
                        <h3>Rutine de workout</h3>
                        <p>Rutine personalizate pentru fiecare nivel de fitness.</p>
                        <a href="#" class="read-more">Află mai multe &rarr;</a>
                    </div>
                </div>

                <div class="service-item">
                    <div class="service-img-placeholder">
                        <img class="service-image" src="assets/images/nutrition-plans.png">
                    </div>
                    <div class="service-content">
                        <h3>Plan de nutriție</h3>
                        <p>Meniuri personalizate pentru slăbire sau menținere.</p>
                        <a href="#" class="read-more">Află mai multe &rarr;</a>
                    </div>
                </div>

                <div class="service-item">
                    <div class="service-img-placeholder">
                        <img class="service-image" src="assets/images/digital-detox.png">
                    </div>
                    <div class="service-content">
                        <h3>Digital Detox</h3>
                        <p>Reducerea screen-time-ului prin setarea unui timp stabilit.</p>
                        <a href="#" class="read-more">Află mai multe &rarr;</a>
                    </div>
                </div>

                <div class="service-item">
                    <div class="service-img-placeholder">
                        <img class="service-image" src="assets/images/sport-nutrition.png">
                    </div>
                    <div class="service-content">
                        <h3>Nutriție sportivă</h3>
                        <p>Pentru cei care vor sa aibă rezultate semnificative în sport și performanță.</p>
                        <a href="#" class="read-more">Află mai multe &rarr;</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="cta-section">
        <div class="cta-overlay"></div>
        <div class="container cta-content">
            <h2>Începe acum să-ți construiești o viață echilibrată</h2>
            <p>Găsește echilibrul între mâncare, sănătate și starea de bine.</p>
            <a href="#" class="btn btn-primary btn-large">Încearcă acum</a>
        </div>
    </section>

    <footer class="footer" id="footer">
        <div class="container footer-grid">
            <div class="footer-col">
                <h2 class="logo">Life's <span class="highlight">Balancer</span></h2>
                <p>Echilibrul tău zilnic începe aici. O comunitate dedicată sănătății tale mintale și fizice.</p>
                <div class="social-links">
                    <a href="#" class="social-box"><img src="assets/images/facebook.png" alt="Facebook"></a>
                    <a href="#" class="social-box"><img src="assets/images/twitter.png" alt="Twitter"></a>
                    <a href="#" class="social-box"><img src="assets/images/instagram.png" alt="Instagram"></a>
                    <a href="#" class="social-box"><img src="assets/images/linkedin.png" alt="LinkedIn"></a>
                </div>
            </div>
            <div class="footer-col">
                <h3>Quick Links</h3>
                <ul>
                    <li><a href="#header">Home</a></li>
                    <li><a href="webpages/pagina2.html">About</a></li>
                    <li><a href="webpages/pagina1.html">Services</a></li>
                    <li><a href="#footer">Contact</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h3>Contact</h3>
                <p>Strada Exemplului Nr. 1, București</p>
                <p>contact@lifesbalancer.com</p>
                <p>+40 700 000 000</p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2025 Life's Balancer. Toate drepturile rezervate.</p>
        </div>
    </footer>


    <div id="auth-modal" class="modal-overlay">
        <div class="auth-container">
            <button class="close-modal" onclick="closeAuthModal()">&times;</button>

            <div class="auth-sidebar">
                <h1>Life's <span class="highlight">Balancer</span></h1>
                <p>Alătură-te comunității noastre și începe călătoria către o viață echilibrată. Creează-ți contul sau
                    autentifică-te pentru a accesa toate funcționalitățile platformei.</p>
            </div>

            <div class="auth-form-container">
                <div class="form-tabs">
                    <button class="tab" onclick="switchTab('login')">Login</button>
                    <button class="tab active" onclick="switchTab('register')">Register</button>
                </div>

                <div id="login-form" class="form-content">
                    <h2 style="margin-bottom: 30px; color: #333;">Bine ai revenit!</h2>
                    <div class="form-group">
                        <label for="login-username">Nume utilizator</label>
                        <input type="text" id="login-username" placeholder="Introdu numele de utilizator">
                    </div>
                    <div class="form-group">
                        <label for="login-password">Parolă</label>
                        <input type="password" id="login-password" placeholder="Introdu parola">
                    </div>
                    <button class="btn" onclick="handleLogin()">Login</button>
                    <div id="login-message" class="message"></div>
                </div>

                <div id="register-form" class="form-content active">
                    <h2 style="margin-bottom: 30px; color: #333;">Creează un cont nou</h2>
                    <div class="form-group">
                        <label for="register-username">Nume utilizator</label>
                        <input type="text" id="register-username" placeholder="Alege un nume de utilizator">
                    </div>
                    <div class="form-group">
                        <label for="register-password">Parolă</label>
                        <input type="password" id="register-password" placeholder="Alege o parolă">
                    </div>
                    <div class="form-group">
                        <label for="register-password-confirm">Confirmă parola</label>
                        <input type="password" id="register-password-confirm" placeholder="Confirmă parola">
                    </div>
                    <button class="btn" onclick="handleRegister()">Register</button>
                    <div id="register-message" class="message"></div>
                </div>
            </div>
        </div>
    </div>


</body>

</html>