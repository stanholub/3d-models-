// Zaślepka do złącza mimośrodowego Ø15 mm (np. IKEA / Minifix)
// Kołnierz zakrywa otwór razem z poszarpaną krawędzią płyty,
// krzyżowy kołek wciska się w gniazdo krzyżakowe mimośrodu.
// Druk: kołnierzem (licem) do stołu, bez podpór.

/* [Co wygenerować] */
part = "zaslepka"; // [zaslepka, plyta, test_pasowania, na_tasme]
ilosc = 8;         // liczba zaślepek na płycie (part = "plyta")

/* [Kołnierz] */
otwor_d    = 14.8; // zmierzony otwór w płycie
kolnierz_d = 18.0; // średnica widocznej części (zakład 1,6 mm na krawędź)
kolnierz_h = 1.2;  // grubość kołnierza
zaokr      = 0.6;  // zaokrąglenie krawędzi lica

/* [Krzyżowy kołek] */
krzyz_l   = 5.6;  // rozpiętość krzyża u nasady
krzyz_w   = 1.3;  // szerokość ramienia u nasady
krzyz_h   = 3.0;  // wysokość kołka (od spodu kołnierza)
zbieg     = 0.8;  // o ile krzyż zwęża się na końcu (rozpiętość)
skala     = 1.0;  // korekta pasowania kołka: 0.95 luźniej, 1.05 ciaśniej

/* [Opcjonalny wpust centrujący] */
wpust_h = 0.0;    // >0 jeśli łeb jest wyraźnie zagłębiony (np. 0.6)
wpust_d = 14.3;

$fn = 64;

module kolnierz() {
    // lico na z=0 (do stołu), zaokrąglona krawędź lica
    hull() {
        translate([0, 0, zaokr])
            rotate_extrude() translate([kolnierz_d/2 - zaokr, 0]) circle(r = zaokr);
        translate([0, 0, kolnierz_h - 0.01])
            cylinder(d = kolnierz_d, h = 0.01);
        cylinder(d = kolnierz_d - 2*zaokr, h = kolnierz_h);
    }
}

module krzyz(s = 1) {
    l = krzyz_l * s; w = krzyz_w * s;
    l2 = (krzyz_l - zbieg) * s; w2 = (krzyz_w - 0.2) * s;
    for (a = [0, 90]) rotate(a)
        hull() {
            translate([-l/2, -w/2, 0]) cube([l, w, 0.01]);
            translate([-l2/2 + 0.2, -w2/2, krzyz_h - 0.4]) cube([l2 - 0.4, w2, 0.01]);
            // ścięty czubek ułatwia trafienie w gniazdo
            translate([-l2/2 + 0.6, -w2/2 + 0.1, krzyz_h - 0.01]) cube([l2 - 1.2, w2 - 0.2, 0.01]);
        }
}

module zaslepka(s = skala, kropki = 0) {
    kolnierz();
    if (wpust_h > 0)
        translate([0, 0, kolnierz_h - 0.01]) cylinder(d = wpust_d, h = wpust_h + 0.01);
    translate([0, 0, kolnierz_h + max(wpust_h, 0) - 0.01]) krzyz(s);
    // znaczniki rozmiaru na spodzie (niewidoczne po montażu)
    if (kropki > 0) for (i = [0 : kropki - 1])
        rotate(45 + i * 20) translate([5.2, 0, kolnierz_h - 0.01]) cylinder(d = 1.2, h = 0.4, $fn = 24);
}

module na_tasme() {
    // płaski krążek pod taśmę dwustronną (gdy kołek nie trzyma)
    kolnierz();
}

if (part == "zaslepka") zaslepka();
else if (part == "na_tasme") na_tasme();
else if (part == "plyta") {
    kol = ceil(sqrt(ilosc));
    for (i = [0 : ilosc - 1])
        translate([(i % kol) * (kolnierz_d + 4), floor(i / kol) * (kolnierz_d + 4), 0]) zaslepka();
}
else if (part == "test_pasowania") {
    // 1 kropka = 0.94 (luźna), 2 = 1.00, 3 = 1.06 (ciasna)
    for (i = [0 : 2])
        translate([i * (kolnierz_d + 4), 0, 0]) zaslepka(0.94 + i * 0.06, i + 1);
}
