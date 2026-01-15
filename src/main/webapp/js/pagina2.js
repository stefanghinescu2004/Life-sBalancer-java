const btnCuloare = document.getElementById('btn-schimba-culoare');
const sectiuneTinta = document.querySelector('.about-story');

btnCuloare.addEventListener('click', function () {

    if (sectiuneTinta.style.backgroundColor === '#ffffff') {
        sectiuneTinta.style.backgroundColor = '#40ad2a';
    } else {
        sectiuneTinta.style.backgroundColor = '#264653';
    }
});



const imgAlbNegru = document.getElementById('imagine-alb-negru');


imgAlbNegru.addEventListener('mouseover', function () {
    this.style.filter = 'grayscale(100%)';
});


imgAlbNegru.addEventListener('mouseout', function () {
    this.style.filter = 'none';
});



document.addEventListener('DOMContentLoaded', function () {

    const tabel = document.querySelector('.schedule-table');

    const parinteTabel = tabel.parentNode;


    const pBefore = document.createElement('p');
    pBefore.textContent = "« Paragraf adaugat cu js inainte de tabel »";
    pBefore.style.fontWeight = "bold";
    pBefore.style.color = "#57b846";
    pBefore.style.marginBottom = "10px";
    pBefore.style.textAlign = "center";


    parinteTabel.insertBefore(pBefore, tabel);


    const pAfter = document.createElement('p');
    pAfter.textContent = "« Paragraf adaugat cu js dupa de tabel »";
    pAfter.style.fontWeight = "bold";
    pAfter.style.color = "#57b846";
    pAfter.style.marginTop = "10px";
    pAfter.style.textAlign = "center";


    parinteTabel.insertBefore(pAfter, tabel.nextSibling);
});