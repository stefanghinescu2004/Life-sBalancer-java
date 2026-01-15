<%@ page pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="ro">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Servicii si preturi</title>
    <link rel="stylesheet" href="styles/pagina1.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="icon" href="assets/images/plant.png">
</head>


<body>


    <header class="header" id="header">
        <div class="container nav-container">
            <h1 class="logo">Life's <span class="highlight">Balancer</span></h1>
            <nav class="navbar">
                <ul>
                    <li><a href="index.jsp">Acasă</a></li>
                    <li><a href="webpages/pagina2.html">Despre Noi</a></li>
                    <li><a href="#page-header">Servicii</a></li>
                    <li><a href="#footer">Contact</a></li>
                </ul>
            </nav>
            <a href="#pricing" class="btn btn-primary nav-btn">Începe Acum</a>
        </div>
    </header>


    <section class="page-header" id="page-header">
        <div class="container">
            <h1>Servicii și Prețuri</h1>
            <p>Alege planul perfect pentru nevoile tale de sănătate și wellness</p>
        </div>
    </section>


    <section class="services-detailed" id="services">
        <div class="container">
            <div class="section-title">
                <h2>Serviciile Noastre Complete</h2>
                <p>Tot ce ai nevoie pentru o viață echilibrată</p>
            </div>

            <div class="service-detail">
                <div class="service-image">
                    <img src="assets/images/nutrition-plans2.png" alt="Nutriție">
                </div>
                <div class="service-info">
                    <h3>Planuri de Nutriție Personalizate</h3>
                    <p>Planurile noastre de nutriție sunt create special pentru tine, ținând cont de obiectivele tale,
                        stilul de viață și preferințele alimentare. Fiecare plan este dezvoltat de nutriționiști
                        certificați.</p>
                    <ul class="feature-list">
                        <li>Analiză completă a nevoilor nutriționale</li>
                        <li>Planuri de masă săptămânale personalizate</li>
                        <li>Liste de cumpărături generate automat</li>
                        <li>Rețete sănătoase și ușor de preparat</li>
                        <li>Ajustări lunare bazate pe progres</li>
                        <li>Suport continuu de la nutriționiști</li>
                    </ul>
                </div>
            </div>

            <div class="service-detail">
                <div class="service-image">
                    <img src="assets/images/workout-plans.png" alt="Workout">
                </div>
                <div class="service-info">
                    <h3>Programe de Antrenament</h3>
                    <p>Fie că ești începător sau avansat, programele noastre de antrenament sunt adaptate nivelului tău
                        de fitness și obiectivelor tale specifice.</p>
                    <ul class="feature-list">
                        <li>Evaluare inițială a fitness-ului</li>
                        <li>Rutine de antrenament personalizate</li>
                        <li>Video demonstrații pentru fiecare exercițiu</li>
                        <li>Programe pentru acasă sau sală</li>
                        <li>Tracking progres și statistici</li>
                        <li>Consultații cu antrenori certificați</li>
                    </ul>
                </div>
            </div>

            <div class="service-detail">
                <div class="service-image">
                    <img src="assets/images/mind-peace.png" alt="Mindfulness">
                </div>
                <div class="service-info">
                    <h3>Mindfulness și Meditație</h3>
                    <p>Învață să gestionezi stresul și să îți îmbunătățești sănătatea mintală prin tehnici dovedite de
                        mindfulness și meditație ghidată.</p>
                    <ul class="feature-list">
                        <li>Sesiuni de meditație ghidată zilnică</li>
                        <li>Tehnici de respirație și relaxare</li>
                        <li>Programe pentru reducerea stresului</li>
                        <li>Exerciții de mindfulness pentru somn</li>
                        <li>Jurnale de reflecție digitale</li>
                        <li>Comunitate de suport online</li>
                    </ul>
                </div>
            </div>

            <div class="service-detail">
                <div class="service-image">
                    <img src="assets/images/digital-detox.png" alt="Digital Detox">
                </div>
                <div class="service-info">
                    <h3>Digital Detox și Productivitate</h3>
                    <p>Recâștigă controlul asupra timpului tău și reduce dependența de tehnologie prin strategii
                        eficiente de digital detox.</p>
                    <ul class="feature-list">
                        <li>Monitorizare timp de ecran</li>
                        <li>Limitare aplicații și notificări</li>
                        <li>Programe de detox personalizate</li>
                        <li>Tehnici de creștere a productivității</li>
                        <li>Rapoarte săptămânale de progres</li>
                        <li>Challenge-uri comunitare</li>
                    </ul>
                </div>
            </div>
        </div>
    </section>


    <section class="pricing-section" id="pricing">
        <div class="container">
            <div class="section-title">
                <h2>Alege Planul Tău</h2>
                <p>Prețuri transparente, fără costuri ascunse</p>
            </div>

            <div class="pricing-grid">

                <div class="pricing-card">
                    <h3>Basic</h3>
                    <div class="price">49 RON<span>/lună</span></div>
                    <ul class="pricing-features">
                        <li>Plan de nutriție personalizat</li>
                        <li>3 rutine de workout/săptămână</li>
                        <li>5 sesiuni meditație/lună</li>
                        <li>Acces la rețete</li>
                        <li>Tracking progres</li>
                        <li>Suport email</li>
                    </ul>

                    <form action="cart" method="post">
                        <input type="hidden" name="action" value="add">

                        <input type="hidden" name="numePlan" value="Basic Plan">
                        <input type="hidden" name="pret" value="49.00">

                        <input type="hidden" name="perioada" value="1 Luna">

                        <button type="submit" class="btn-choose">Adaugă în Coș</button>
                    </form>
                </div>


                <div class="pricing-card">
                    <h3>Pro</h3>
                    <div class="price">99 RON<span>/lună</span></div>
                    <ul class="pricing-features">
                        <li>Tot din Basic +</li>
                        <li>Workout-uri zilnice personalizate</li>
                        <li>Meditație ghidată nelimitată</li>
                        <li>Digital detox tools</li>
                        <li>Consultații lunare cu experți</li>
                        <li>Comunitate privată</li>
                        <li>Suport prioritar 24/7</li>
                    </ul>

                    <form action="cart" method="post">
                        <input type="hidden" name="action" value="add">

                        <input type="hidden" name="numePlan" value="Pro Plan">
                        <input type="hidden" name="pret" value="99.00">

                        <input type="hidden" name="perioada" value="1 Luna">

                        <button type="submit" class="btn-choose">Adaugă în Coș</button>
                    </form>
                </div>

                <div class="pricing-card">
                    <h3>Premium</h3>
                    <div class="price">199 RON<span>/lună</span></div>
                    <ul class="pricing-features">
                        <li>Tot din Pro +</li>
                        <li>Nutriționist personal dedicat</li>
                        <li>Antrenor personal online</li>
                        <li>Psiholog wellness dedicat</li>
                        <li>Planuri de masă cu livrare</li>
                        <li>Sesiuni video 1-on-1 săptămânale</li>
                        <li>Acces la evenimente exclusive</li>
                        <li>Rapoarte detaliate lunare</li>
                    </ul>

                    <form action="cart" method="post">
                        <input type="hidden" name="action" value="add">

                        <input type="hidden" name="numePlan" value="Premium Plan">
                        <input type="hidden" name="pret" value="199.00">

                        <input type="hidden" name="perioada" value="1 Luna">

                        <button type="submit" class="btn-choose">Adaugă în Coș</button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <section class="surprise-discount-section">
        <section class="discount-section">
            <div class="container">
                <div class="discount-content">
                    <h2>Nu ai cumpărat încă?</h2>
                    <p>Apasă pe imaginea de mai jos pentru un <strong>discount de 25%</strong> la orice plan!</p>

                    <a href="#" class="discount-link">
                        <img src="assets/images/prize.png" id="imagine-animata" alt="Oferta Speciala"
                            id="iconita-discount">
                    </a>

                    <p class="small-text">Ofertă limitată</p>
                </div>
            </div>
        </section>
    </section>


    <section class="comparison-section">
        <div class="container">
            <div class="section-title">
                <h2>Comparație Planuri</h2>
                <p>Vezi ce include fiecare plan în detaliu</p>
            </div>

            <div class="comparison-table">
                <table>
                    <thead>
                        <tr>
                            <th>Caracteristici</th>
                            <th>Basic</th>
                            <th>Pro</th>
                            <th>Premium</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Plan de nutriție personalizat</td>
                            <td><span class="check-icon">✓</span></td>
                            <td><span class="check-icon">✓</span></td>
                            <td><span class="check-icon">✓</span></td>
                        </tr>
                        <tr>
                            <td>Rutine de workout</td>
                            <td>3/săptămână</td>
                            <td>Zilnic</td>
                            <td>Zilnic + Personal</td>
                        </tr>
                        <tr>
                            <td>Sesiuni de meditație</td>
                            <td>5/lună</td>
                            <td>Nelimitat</td>
                            <td>Nelimitat</td>
                        </tr>
                        <tr>
                            <td>Digital detox tools</td>
                            <td><span class="cross-icon">✗</span></td>
                            <td><span class="check-icon">✓</span></td>
                            <td><span class="check-icon">✓</span></td>
                        </tr>
                        <tr>
                            <td>Consultații cu experți</td>
                            <td><span class="cross-icon">✗</span></td>
                            <td>Lunar</td>
                            <td>Săptămânal</td>
                        </tr>
                        <tr>
                            <td>Specialist dedicat</td>
                            <td><span class="cross-icon">✗</span></td>
                            <td><span class="cross-icon">✗</span></td>
                            <td><span class="check-icon">✓</span></td>
                        </tr>
                        <tr>
                            <td>Comunitate privată</td>
                            <td><span class="cross-icon">✗</span></td>
                            <td><span class="check-icon">✓</span></td>
                            <td><span class="check-icon">✓</span></td>
                        </tr>
                        <tr>
                            <td>Suport</td>
                            <td>Email</td>
                            <td>24/7 Prioritar</td>
                            <td>24/7 VIP</td>
                        </tr>
                    </tbody>
                </table>
            </div>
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
                    <li><a href="index.html">Home</a></li>
                    <li><a href="webpages/pagina2.html">About</a></li>
                    <li><a href="#header">Services</a></li>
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






</body>

</html>