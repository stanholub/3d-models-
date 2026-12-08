// =====================================================================
//  Chassis PCC (konwersja na karabinek) do Walther PDP Full Size 4,5"
//  v2.1 (skrzynka) - druk FDM bez podpór, OpenSCAD 2021.01+
//  Wartości domyślne: PETG na Bambu Lab P2S (stół 256 x 256 mm).
//
//  Koncepcja:
//    * dwie połówki (lewa/prawa) skręcane śrubami M5 zaciskają się na
//      szynie Picatinny pod lufą; dwie śruby przechodzą przez rowki
//      szyny i przenoszą odrzut,
//    * od v2.0 połówki tworzą zamkniętą skrzynkę wokół zamka: ściany na
//      pełną wysokość i strop nad zamkiem. Stropy obu połówek spina
//      szyna górna (Picatinny pod celownik), wsunięta jaskółczym ogonem
//      na całej długości. Zamknięty przekrój jest wielokrotnie
//      sztywniejszy od dwóch otwartych pasów z v1,
//    * okna: do przeładowania (z obu stron, przy tylnych nacięciach
//      zamka), wyrzutowe (z prawej) oraz pod dźwignie zwalniacza zamka i
//      zaczepy rozkładania (z obu stron, nad spustem),
//    * celownik przenosi się z zamka na szynę górną,
//    * v2.1: niewspółbieżna rączka przeładowania po lewej: suwak w rowku
//      lewej ściany z widełkami przed czołem zamka. Odciągnięcie gałki
//      pcha zamek do tyłu; przy strzale zamek odchodzi od widełek,
//      a wracając dopycha je z powrotem do przodu,
//    * kolba ma pióro wchodzące między połówki (4 śruby M5),
//    * w narożnikach stropu są 2 pręty gwintowane M5.
//
//  Każda część leży na stole płaską powierzchnią i jest "polem
//  wysokości" (brak nawisów), więc drukuje się bez podpór.
//
//  UKŁAD WSPÓŁRZĘDNYCH (pistolet):
//    X = 0 na tylnej płaszczyźnie zamka (zamek w przednim położeniu),
//        +X w stronę wylotu lufy,
//    Z = 0 na dolnej krawędzi zamka (linia podziału zamek/szkielet),
//        +Z do góry,
//    Y = 0 w płaszczyźnie symetrii, +Y = lewa strona strzelca.
//
//  UWAGA: wymiary pistoletu są odczytane ze zdjęć egzemplarza z
//  przyłożonymi szablonami i linijką (dokładność ok. +-1 mm), nie z
//  suwmiarki. Wysokość zamka i przyrządów (slide_h, sight_h) jest z
//  jednego zdjęcia: przed drukiem połówek wydrukuj sprawdzian przekroju
//  (part = "section_gauge") i oba szablony boku.
// =====================================================================

/* [Wybór części] */
// Co wygenerować. Części inne niż "assembly" i "pistol" są ustawione do druku.
part = "assembly"; // [assembly, chassis_L, chassis_R, top_rail, charger, knob, stock, acc_rail, section_gauge, rail_gauge, profile_gauge, profile_gauge_L, pistol]
// Pokaż makietę pistoletu na podglądzie złożenia
show_pistol = true;
// Położenie zamka na podglądzie: 0 = z przodu, 1 = pełny odrzut
slide_pos = 0; // [0:0.1:1]
// Rączka przeładowania na podglądzie: 0 = z przodu, 1 = odciągnięta
charge_pos = 0; // [0:0.1:1]
// Rozsunięcie połówek na podglądzie (mm)
explode = 0; // [0:1:60]
// Obrót połówek chassis na stole (45 = po przekątnej stołu 256 mm)
print_rot = 45; // [0:45:90]

/* [ZMIERZ: zamek] */
// Długość zamka
slide_len = 186;
// Szerokość zamka (najszersze miejsce)
slide_w = 29.5;
// Wysokość zamka nad jego dolną krawędzią, bez przyrządów (zdjęcie: ok. 22-23)
slide_h = 23;
// Wysokość najwyższego przyrządu celowniczego (szczerbinki) nad zamkiem
sight_h = 7;
// Oś lufy nad dolną krawędzią zamka (zdjęcia czoła: ok. 12-14)
z_bore = 13;
// Droga zamka do tyłu przy pełnym odrzucie
slide_travel = 55;
// O ile zamek wystaje do przodu poza czoło szyny (zmierzone: szyna kończy się ok. 1 mm za czołem zamka)
dc_overhang = 1;

/* [ZMIERZ: szkielet i szyna] */
// Szerokość szkieletu nad szyną (osłona sprężyny)
frame_w = 31.0;
// Największa szerokość pistoletu (po dźwigniach zwalniacza zamka)
ctrl_w = 34.5;
// Od dolnej krawędzi zamka do dolnej płaszczyzny szyny Picatinny
rail_drop = 15.2;
// Długość szyny (jaskółczego ogona) licząc od czoła szkieletu
rail_len = 52;
// Od czoła szkieletu do środka pierwszego rowka szyny
slot_first = 11;
// Podziałka rowków (Picatinny = 10,0)
slot_pitch = 10.0;
// Którymi rowkami idą śruby ryglujące (0 = pierwszy od czoła)
lock_slots = [0, 2];
// Luz otworów śrub ryglujących wzdłuż X (otwory podłużne +-): śruba "znajduje" rowek szyny
lock_play = 1.5;
// Od tylnej płaszczyzny zamka do końca "ogona" szkieletu (beavertail).
// v1.3: z przymiarki szablonu v1.2 ogon wchodził ok. 15 mm pod ścianę tylną.
bt_over = 17;

/* [ZMIERZ: położenia okien (X od tyłu zamka)] */
// Początek płyt na wysokości szkieletu (obie strony). Przed nim są
// odsłonięte dźwignie zwalniacza zamka (X ok. 40-89) i zaczepy
// rozkładania (X ok. 91-102, Z 0..-13)
win_x1 = 106;
// Okno wyrzutowe łusek: tylna krawędź - 3 mm (zmierzone: okno X ok. 79-109)
ej_x0 = 76;
// Okno wyrzutowe łusek: przednia krawędź
ej_x1 = 124;
// O ile przed oknem wyrzutowym (do tyłu) zaczyna się okno w prawej
// ścianie: łuska wylatuje, gdy zamek jest już cofnięty o ok. 25-30 mm
ej_back = 36;
// Okna do przeładowania (obie strony): przód okna (tylne nacięcia
// zamka są w X ok. 3-25). Tył okna wynika z tunelu.
chg_x1 = 25;
// Dolna krawędź okien do przeładowania i wyrzutowego nad linią zamka
win_z0 = 6;
// Położenie spustu (tylko do wyliczenia długości kolby)
trig_x = 75;


/* [Luzy] */
// Luz zamka w tunelu na stronę
tun_clr = 1.75;
// Luz płyt od dźwigni i szkieletu na stronę
ctrl_clr = 1.75;
// Luz szkieletu w gnieździe na stronę
frame_clr = 0.45;
// Luz na skosach szyny (mniejszy = ciaśniej)
rail_clr = 0.2;
// Szczelina między połówkami pod szyną (docisk zacisku)
clamp_gap = 0.5;
// Luz między ogonem szkieletu a oporą tylną (do podklejenia gumą)
bt_gap = 1.5;
// Luz zamka nad podłogą tunelu i nad nosem
floor_gap = 2.5;
// Luz pióra kolby w gnieździe na stronę
tongue_clr = 0.25;

/* [Chassis] */
// Grubość pasa obok zamka (PETG: 11; PA-CF wystarczy 9)
strip_t = 11;
// Luz nad najwyższym przyrządem zamka (pod stropem)
top_clr = 2.5;
// Grubość stropu nad zamkiem
top_t = 11;
// Jaskółczy ogon szyny górnej: szerokość u góry (= podstawa Picatinny),
// u dołu, głębokość, luz
dt_wn = 15.67;
dt_wb = 21;
dt_h = 6;
dt_clr = 0.25;
// Górna krawędź okien pod stropem
win_band = 3;

/* [Rączka przeładowania (lewa)] */
// Daszek przed czołem zamka, w którym stoją widełki
hood_len = 10;
// Rowek suwaka w lewej ścianie: dół / góra, głębokość (prawa: rowek
// prowadzący widełek)
cg_z0 = 22;
cg_z1 = 32;
cg_d = 6;
cg_dr = 2.75;
// Luz suwaka w rowkach
cg_clr = 0.25;
// Widełki: grubość, promień otworu wokół lufy, dolna krawędź
fork_t = 6;
fork_r = 10.5;
fork_z0 = 2.5;
// Suwak: tył (zamek z przodu); położenie gałki; występ gałki w szczelinie
// (długość wzdłuż X) - jego przód opiera się o przód szczeliny = ogranicznik
cb_x0 = 140;
x_knob = 170;
boss_l = 10;
// Skok rączki (zamek cofa się o slide_travel)
cg_travel = 58;
// Gałka: średnica, długość, gniazdo łba M5 x 16
knob_d = 18;
knob_l = 14;
knob_cb = 9;
// Dolna krawędź pasów
z_s0 = 1.5;
// Dolna krawędź płyt na wysokości szkieletu (nad palcem spustowym)
z_f0 = -14;
// Wysokość bloku zacisku pod szyną
blk_h = 17;
// Dolna krawędź podłogi tunelu
z_floor0 = -14.5;
// Dolna krawędź bloku tylnego
z_rb0 = -27;
// Długość bloku tylnego (gniazdo kolby)
rb_len = 30;
// Zapas tunelu za zamkiem w pełnym odrzucie (v1.3: większy, bo długość
// zamka ze zdjęć jest niepewna o kilka mm)
tun_margin = 10;
// Fazka krawędzi zewnętrznych
edge_c = 1.2;

/* [Zbrojenie i śruby] */
// Średnica pręta zbrojącego (M5 gwintowany, wklejany na epoksyd)
rod_d = 5;
// Luz kanału pręta na średnicy
rod_clr = 0.6;
// Wysokości osi prętów nad dolną krawędzią zamka
// (oś prętów: w narożniku ściany i stropu, patrz rod_z niżej)
// Otwór przelotowy M5
bolt_d = 5.5;
// Gniazdo łba M5 DIN 912 z podkładką DIN 125 (10 x 1 mm): średnica / głębokość.
// Podkładka rozkłada nacisk łba - PETG pod samym łbem pełznie.
head_d = 10.6;
head_h = 6.5;
// Nakrętka M5: rozmiar pod klucz + luz / głębokość gniazda (nyloc 5 mm)
nut_af = 8.4;
nut_h = 5.5;
// Wysokość warstwy (do mostków nad gniazdami łbów i nakrętek)
layer = 0.2;

/* [Kolba] */
// Długość kolby: spust -> stopka (LOP)
lop = 340;
// Grubość kolby
stock_t = 24;
// Wysokość stopki
butt_h = 110;
// Szerokość ramion szkieletu kolby
stock_web = 14;

/* [Szyna akcesoryjna] */
acc_len = 44;
acc_x0 = 140;
acc_bolt_x = [147, 177];

/* [Ukryte] */
$fn = 48;
eps = 0.01;

// ---------------- wielkości pochodne ----------------
ys_in = slide_w / 2 + tun_clr;          // wewn. płaszczyzna pasów
yf_in = ctrl_w / 2 + ctrl_clr;          // wewn. płaszczyzna płyt
yo = ys_in + strip_t;                   // zewn. płaszczyzna (stół)
x_dc = slide_len - dc_overhang;         // czoło szkieletu
x_rr = x_dc - rail_len;                 // tylny koniec szyny
x_nose = slide_len;                     // przód chassis
z_rail = -rail_drop;                    // dolna płaszczyzna szyny
z_blk0 = z_rail - blk_h;                // spód bloku zacisku
z_blk1 = -1;                            // góra bloku (pod zamkiem)
x_tun = -(slide_travel + tun_margin);   // tylna ściana tunelu
x_rear = x_tun - rb_len;                // tył chassis
x_bt = -(bt_over + bt_gap);             // opora za ogonem szkieletu
z_in = slide_h + sight_h + top_clr;     // spód stropu
z_top = z_in + top_t;                   // wierzch połówek
z_w1 = z_in - win_band;                 // górna krawędź okien
x_chg0 = x_tun + 8;                     // tył okien do przeładowania
x_ej1 = ej_x1 + 4;                      // przód okna wyrzutowego
x_rb = x_rear + 8;                      // śruba szyny górnej
x_hood = x_nose + hood_len;             // przód daszka
x_f0 = x_nose + 0.5;                    // tył widełek (rączka z przodu)
x_f1 = x_f0 + fork_t;
z_knob = (cg_z0 + cg_z1) / 2;
boss_h = yo + 0.3 - (ys_in + cg_d - cg_clr);   // występ gałki = grubość skóry
rod_z = [z_in + top_t / 2];
slot_x = [for (i = [0:3]) x_dc - slot_first - i * slot_pitch];
lock_x = [for (i = lock_slots) slot_x[i]];
z_lock = z_rail + 3 - bolt_d / 2 + 0.2; // oś śrub ryglujących (w rowku)
z_clamp = z_rail - 9;                   // oś śrub zacisku
ych = (ys_in + yo) / 2;                 // oś prętów w grubości pasa
x_ejc = ej_x0 - ej_back;               // początek obniżenia prawej ścianki
rod_x1 = x_nose - 6;                    // przedni koniec prętów
tongue_t = stock_t;
tng_x0 = x_tun - 4;                     // przód gniazda pióra
tng_z0 = z_rb0 + 4;
tng_z1 = 13.5;
x_butt = trig_x - lop;

// śruby poprzeczne [x, z]
rear_bolts = [[x_rear + 8, -5], [x_rear + 21.5, -5],
              [x_rear + 8, -19], [x_rear + 21.5, -19]];
floor_bolts = [[(x_tun + x_bt) / 2 - 2, (z_floor0 - floor_gap) / 2 + 1.5]];
clamp_bolts = [[x_rr + 4.5, z_clamp], [(lock_x[0] + lock_x[1]) / 2, z_clamp]];
all_bolts = concat(rear_bolts, floor_bolts, clamp_bolts);

// profil szyny MIL-STD-1913
pic_w = 21.2;      // największa szerokość
pic_top = 15.67;   // szerokość płaszczyzny
pic_v = (pic_w - pic_top) / 2;  // 2,765: wysokość skosu 45°
pic_slot = 5.35;
pic_slot_d = 3.0;

// ---------------- narzędzia ----------------
// wyciągnięcie wielokąta z płaszczyzny XZ między y0 i y1
module xz(pts, y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0])
        linear_extrude(y1 - y0) polygon(pts);
}
// wyciągnięcie wielokąta z płaszczyzny YZ między x0 i x1
module yz(pts, x0, x1) {
    translate([x0, 0, 0]) rotate([90, 0, 90])
        linear_extrude(x1 - x0) polygon(pts);
}
module cyl_y(d, y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0]) cylinder(d = d, h = y1 - y0);
}

// Otwór poprzeczny z gniazdem od strony stołu (y = yo) i mostkami
// drukowanymi w powietrzu: warstwa ze szczeliną, warstwa z kwadratem,
// dalej okrągły otwór. hex = gniazdo nakrętki zamiast łba.
// play > 0: otwór podłużny wzdłuż X (+-play), gniazdo też.
module bolt_hole(hex = false, play = 0) {
    d1 = hex ? nut_af / cos(30) : head_d;
    h1 = hex ? nut_h : head_h;
    w = bolt_d + 0.3;   // mostki odrobinę szersze niż otwór
    module px() { hull() for (s = [-1, 1]) translate([s * play, 0, 0]) children(); }
    px() cyl_y(bolt_d, -1, yo + 1);
    px() translate([0, yo - h1, 0]) rotate([-90, 0, 0])
        cylinder(d = d1, h = h1 + 1, $fn = hex ? 6 : $fn);
    intersection() {
        px() cyl_y(d1 - 0.2, yo - h1 - layer, yo - h1 + eps);
        translate([-w / 2 - play, yo - h1 - layer - 1, -d1])
            cube([w + 2 * play, layer + 2, 2 * d1]);
    }
    translate([-w / 2 - play, yo - h1 - 2 * layer, -w / 2])
        cube([w + 2 * play, layer + eps, w]);
}

// Kanał pręta wzdłuż X. W druku "do góry" to -Y (obie połówki).
module rod_channel(z, x1 = rod_x1) {
    r = (rod_d + rod_clr) / 2;
    translate([x_rear - 1, 0, 0]) rotate([90, 0, 90])
        linear_extrude(x1 - x_rear + 1) intersection() {
            hull() {
                translate([ych, z]) circle(r = r);
                translate([ych - r * sqrt(2), z]) square(0.02, center = true);
            }
            translate([ych - r - 0.6, z - r - 1]) square([2 * r + 2, 2 * r + 2]);
        }
}

// ---------------- połówka chassis (lewa, y >= 0) ----------------
// Przekrój gniazda szyny i szkieletu (do wycięcia), płaszczyzna YZ
function rail_cavity() = let (
    a = pic_top / 2 + rail_clr, b = pic_w / 2 + rail_clr,
    z0 = z_rail, r = 0.4) [
    [-1, z0 - 0.3], [a, z0 - 0.3], [a, z0],
    [b - r, z0 + pic_v - r], [b + 0.2, z0 + pic_v - r],
    [b + 0.2, z0 + pic_v + r], [b - r, z0 + pic_v + r],
    [a, z0 + 2 * pic_v], [a, z0 + 2 * pic_v + 0.6],
    [frame_w / 2 + frame_clr, z0 + 2 * pic_v + 0.6],
    [frame_w / 2 + frame_clr, 40], [-1, 40]];

// obrysy boczne (płaszczyzna XZ)
function p_strip() = [[x_rear, z_s0 - 0.1], [x_rear, z_top], [x_nose, z_top],
    [x_nose, z_blk1 - 1], [x_rr + 5, z_blk1 - 1], [x_rr + 5, z_s0 - 0.1]];
function p_plate() = [[win_x1, z_s0], [win_x1, z_f0 + 4], [win_x1 + 4, z_f0],
    [x_rr - 18, z_f0], [x_rr + 1, z_blk0], [x_rr + 5, z_blk0],
    [x_rr + 5, z_blk1], [x_nose, z_blk1], [x_nose, z_s0]];
function p_wall() = [[x_rear, z_rb0], [x_rear, z_s0], [x_bt, z_s0],
    [x_bt, z_floor0 + 5], [x_bt - 5, z_floor0],
    [x_tun + (z_floor0 - z_rb0), z_floor0], [x_tun, z_rb0]];
function p_core() = [[x_rear, z_rb0], [x_rear, z_top], [x_tun, z_top],
    [x_tun, -floor_gap], [x_bt, -floor_gap], [x_bt, z_floor0 + 5],
    [x_bt - 5, z_floor0], [x_tun + (z_floor0 - z_rb0), z_floor0],
    [x_tun, z_rb0]];
function p_block() = [[x_rr, z_blk0], [x_rr, z_blk1], [x_nose, z_blk1],
    [x_nose, z_blk0 + 4], [x_nose - 4, z_blk0]];
// daszek przed czołem zamka (ściany i strop), górny narożnik ścięty
hood_c = hood_len - 2;
function p_hood() = [[x_nose - 1, z_s0 - 0.1], [x_nose - 1, z_top],
    [x_nose + 2, z_top], [x_hood, z_top - hood_c], [x_hood, z_s0 - 0.1]];
function p_hood_top() = [[x_nose - 1, z_in], [x_nose - 1, z_top],
    [x_nose + 2, z_top], [x_hood, z_top - hood_c], [x_hood, z_in]];
// gniazdo jaskółczego ogona szyny górnej (płaszczyzna YZ, y >= 0)
function p_dt_slot() = [[-1, z_top - dt_h - dt_clr],
    [dt_wb / 2 + dt_clr, z_top - dt_h - dt_clr],
    [dt_wn / 2 + dt_clr, z_top], [dt_wn / 2 + dt_clr, z_top + 1],
    [-1, z_top + 1]];

module half_solid(right = false) {
    // ściana obok zamka + zejście do bloku zacisku
    xz(p_strip(), ys_in, yo);
    // strop nad zamkiem (do płaszczyzny podziału)
    xz([[x_rear, z_in], [x_rear, z_top], [x_nose, z_top], [x_nose, z_in]],
       0, ys_in + 0.1);
    // daszek przed zamkiem (prowadzi widełki rączki przeładowania)
    xz(p_hood(), ys_in, yo);
    xz(p_hood_top(), 0, ys_in + 0.1);
    // płyta na wysokości szkieletu
    xz(p_plate(), yf_in, yo);
    // ściany boczne tunelu i bloku tylnego
    xz(p_wall(), ys_in, yo);
    // blok tylny + podłoga tunelu (do płaszczyzny podziału)
    xz(p_core(), 0, ys_in + 0.1);
    // blok zacisku z gniazdem szyny + nos przed czołem szkieletu
    difference() {
        xz(p_block(), clamp_gap / 2, yo);
        yz(rail_cavity(), x_rr - 1, x_nose + 1);
    }
}

// Bryła ograniczająca ze schodkową fazką krawędzi od strony stołu
// (krawędzie pod palcami nie są ostre, a pierwsza warstwa jest węższa).
module outline_2d(right = false) {
    polygon(p_strip()); polygon(p_plate()); polygon(p_wall());
    polygon(p_block()); polygon(p_hood());
}
module envelope(right = false) {
    n = 4;
    translate([0, yo - edge_c, 0]) rotate([90, 0, 0])
        linear_extrude(yo - edge_c + 1) outline_2d(right);
    for (i = [1:n]) translate([0, yo - edge_c + i * edge_c / n, 0])
        rotate([90, 0, 0]) linear_extrude(edge_c / n + eps)
            offset(delta = -i * edge_c / n) outline_2d(right);
}

module half(right = false) {
    intersection() {
    envelope(right);
    difference() {
        half_solid(right);

        // fazka dolnej wewnętrznej krawędzi pasa (ruch dźwigni zwalniacza)
        translate([x_bt - eps, 0, 0]) rotate([90, 0, 90])
            linear_extrude(win_x1 - x_bt)
                polygon([[ys_in - 0.1, z_s0 - 0.2], [ys_in + 3.2, z_s0 - 0.2],
                         [ys_in - 0.1, z_s0 + 3.1]]);

        // kanały prętów zbrojących: kropla szpicem do góry w druku (-Y),
        // ścięta 0,6 mm nad okręgiem - bez zwisającego sklepienia
        for (z = rod_z) rod_channel(z, rod_x1);

        // gniazdo jaskółczego ogona szyny górnej (na całej długości)
        yz(p_dt_slot(), x_rear - 1, x_hood + 1);
        // śruba szyny górnej: pół otworu i pół gniazda nakrętki w każdej
        // połówce (nakrętkę wkładasz przy składaniu)
        translate([x_rb, 0, z_top - 18]) cylinder(d = bolt_d, h = 20);
        translate([x_rb, 0, z_top - 15.5]) cylinder(d = nut_af / cos(30), h = nut_h, $fn = 6);

        // okna do przeładowania (obie strony) i wyrzutowe (prawa)
        xz([[x_chg0, win_z0], [x_chg0, z_w1], [chg_x1, z_w1], [chg_x1, win_z0]],
           ys_in - 1, yo + 1);
        if (right)
            xz([[x_ejc, win_z0], [x_ejc, z_w1], [x_ej1, z_w1], [x_ej1, win_z0]],
               ys_in - 1, yo + 1);

        // rączka przeładowania: rowek suwaka i szczelina występu gałki
        // (lewa), rowek prowadzący widełek (prawa). Rowki są otwarte z
        // przodu (suwak wychodzi do przodu po zdjęciu gałki); ogranicznikiem
        // przednim jest przód szczeliny, o który opiera się występ gałki.
        if (!right) {
            translate([cb_x0 - cg_travel - 0.5, ys_in - 1, cg_z0])
                cube([x_hood + 1 - (cb_x0 - cg_travel - 0.5), cg_d + 1, cg_z1 - cg_z0]);
            translate([x_knob - boss_l / 2 - cg_travel - 0.5, ys_in + cg_d - 0.1, cg_z0 + 0.5])
                cube([boss_l + cg_travel + 0.5, yo, cg_z1 - cg_z0 - 1]);
        } else {
            translate([x_f0 - cg_travel - 0.5, ys_in - 1, cg_z0])
                cube([x_hood + 1 - (x_f0 - cg_travel - 0.5), cg_dr + 1, cg_z1 - cg_z0]);
        }

        // gniazdo pióra kolby
        translate([x_rear - 1, -1, tng_z0])
            cube([tng_x0 - x_rear + 1, tongue_t / 2 + tongue_clr + 1,
                  tng_z1 - tng_z0]);

        // śruby poprzeczne: łby po lewej, nakrętki po prawej
        for (p = all_bolts) translate([p[0], 0, p[1]]) bolt_hole(hex = right);
        for (x = lock_x) translate([x, 0, z_lock])
            bolt_hole(hex = right, play = lock_play);

        // śruby szyny akcesoryjnej: pół otworu i pół gniazda nakrętki
        for (x = acc_bolt_x) translate([x, 0, 0]) {
            translate([0, 0, z_blk0 - 1]) cylinder(d = bolt_d, h = 12);
            translate([0, 0, z_blk0 + 4.5]) rotate([0, 0, 30])
                cylinder(d = nut_af / cos(30), h = 4.4, $fn = 6);
        }

    }
    }
}

module chassis_L() { half(false); }
module chassis_R() { mirror([0, 1, 0]) half(true); }

// ---------------- kolba ----------------
module stock_2d() {
    zt = z_top; zb = z_top - butt_h;
    tri = [[x_rear - 0.3, zt], [x_butt, zt], [x_butt, zb],
           [x_butt + 16, zb], [x_rear - 0.3, z_rb0]];
    difference() {
        union() {
            offset(r = 3) offset(delta = -3) polygon(tri);
            // pióro
            translate([x_rear - 6, tng_z0 + 0.3])
                square([tng_x0 - x_rear + 6 - 0.3, tng_z1 - tng_z0 - 0.6]);
        }
        offset(r = 6) offset(delta = -6 - stock_web) polygon(tri);
    }
}
module stock() {
    c = edge_c; n = 4;
    difference() {
        rotate([90, 0, 0]) union() {
            translate([0, 0, -stock_t / 2 + c])
                linear_extrude(stock_t - 2 * c) stock_2d();
            // schodkowe fazki krawędzi (od stołu i od góry)
            for (s = [0, 1]) mirror([0, 0, s]) for (i = [1:n])
                translate([0, 0, stock_t / 2 - c + (i - 1) * c / n - eps])
                    linear_extrude(c / n + eps)
                        offset(delta = -i * c / n) stock_2d();
        }
        for (p = rear_bolts) translate([p[0], 0, p[1]])
            cyl_y(bolt_d, -stock_t, stock_t);
    }
}

// ---------------- szyna akcesoryjna (Picatinny) ----------------
// Modelowana w pozycji do druku: płaszczyzna montażowa na stole.
module acc_rail() {
    h = 9.4;
    difference() {
        rotate([90, 0, 90]) linear_extrude(acc_len) polygon([
            [-pic_top / 2, 0], [-pic_top / 2, h - 2 * pic_v],
            [-pic_w / 2, h - pic_v], [-pic_top / 2, h],
            [pic_top / 2, h], [pic_w / 2, h - pic_v],
            [pic_top / 2, h - 2 * pic_v], [pic_top / 2, 0]]);
        // rowki
        for (x = [acc_bolt_x[0] - acc_x0 - slot_pitch : slot_pitch : acc_len + 5])
            translate([x - pic_slot / 2, -pic_w, h - pic_slot_d])
                cube([pic_slot, 2 * pic_w, pic_slot_d + 1]);
        // śruby M5 w rowkach
        for (x = acc_bolt_x) translate([x - acc_x0, 0, -1]) {
            cylinder(d = bolt_d, h = h + 2);
            translate([0, 0, 1 + 3.4]) cylinder(d = head_d, h = h);
        }
    }
}

// ---------------- rączka przeładowania ----------------
// Suwak z widełkami, w położeniu "z przodu" (zamek w przednim położeniu).
// Lewa strona = +Y. Gałka z występem przechodzi przez szczelinę w ścianie
// i jest przykręcona do suwaka śrubą M5 x 16 (imbus, DIN 912); nakrętka M5
// (zwykła, DIN 934) w gnieździe od wewnątrz suwaka.
module charger() {
    c = cg_clr;
    yb0 = ys_in + c; yb1 = ys_in + cg_d - c;
    zb0 = cg_z0 + c; zb1 = cg_z1 - c;
    difference() {
        union() {
            // suwak w rowku lewej ściany
            translate([cb_x0, yb0, zb0]) cube([x_f0 - cb_x0 + eps, yb1 - yb0, zb1 - zb0]);
            // widełki przed czołem zamka
            translate([x_f0, 0, 0]) rotate([90, 0, 90]) linear_extrude(fork_t)
                difference() {
                    union() {
                        translate([-(ys_in - c), fork_z0]) square([2 * (ys_in - c), zb1 - fork_z0]);
                        translate([-(ys_in + cg_dr - c), zb0]) square([cg_dr + cg_d + 2 * ys_in - 2 * c, zb1 - zb0]);
                    }
                    hull() {
                        translate([0, z_bore]) circle(r = fork_r);
                        translate([-fork_r, fork_z0 - 1]) square([2 * fork_r, 1]);
                    }
                }
        }
        // otwór śruby gałki i gniazdo nakrętki od środka (w druku płaska
        // ściana u góry = krótki mostek)
        translate([x_knob, 0, z_knob]) {
            cyl_y(bolt_d, ys_in - 1, yo + 1);
            translate([0, yb0 - eps, 0]) rotate([-90, 0, 0]) rotate([0, 0, 30])
                cylinder(d = (8 + 0.3) / cos(30), h = 4.2, $fn = 6);
        }
    }
}
// Gałka (oś Z = na zewnątrz; podstawa z = 0, występ w z < 0)
module knob() {
    difference() {
        union() { hull() {
            cylinder(d = knob_d - 2, h = 0.6, $fn = 24);
            translate([0, 0, 0.6]) cylinder(d = knob_d, h = knob_l - 1.6, $fn = 24);
            translate([0, 0, knob_l - 1]) cylinder(d = knob_d - 2, h = 1, $fn = 24);
        }
        translate([-boss_l / 2, -(cg_z1 - cg_z0 - 1.5) / 2, -boss_h])
            cube([boss_l, cg_z1 - cg_z0 - 1.5, boss_h + 0.1]); }
        translate([0, 0, -boss_h - 1]) cylinder(d = bolt_d, h = knob_l + boss_h + 2);
        translate([0, 0, knob_l - knob_cb]) cylinder(d = 9.2, h = knob_cb + 1);
        // rowki na palce
        for (a = [0:30:330]) rotate([0, 0, a]) translate([knob_d / 2 + 0.6, 0, 0])
            cylinder(d = 2.4, h = knob_l + 1, $fn = 12);
    }
}
module knob_placed() {
    translate([x_knob, yo + 0.3, z_knob]) rotate([-90, 0, 0]) knob();
}

// ---------------- szyna górna (Picatinny pod celownik) ----------------
// Na całej długości chassis; od spodu jaskółczy ogon wsuwany od tyłu w
// gniazdo utworzone przez stropy obu połówek. Z tyłu jedna śruba M5
// z łbem stożkowym (DIN 7991) z nakrętką w bloku tylnym.
// Modelowana w położeniu na chassis; do druku obrócona ogonem na stół.
module top_rail() {
    h = 9.4; zt = z_top;
    difference() {
        yz([[-dt_wb / 2, zt - dt_h], [dt_wb / 2, zt - dt_h], [dt_wn / 2, zt],
            [pic_top / 2, zt + h - 2 * pic_v], [pic_w / 2, zt + h - pic_v],
            [pic_top / 2, zt + h], [-pic_top / 2, zt + h],
            [-pic_w / 2, zt + h - pic_v], [-pic_top / 2, zt + h - 2 * pic_v],
            [-dt_wn / 2, zt]], x_rear, x_nose);
        // rowki co 10 mm (z tyłu płaska podkładka pod śrubę)
        for (x = [x_rb + 10 : slot_pitch : x_nose - 4])
            translate([x - pic_slot / 2, -pic_w, zt + h - pic_slot_d])
                cube([pic_slot, 2 * pic_w, pic_slot_d + 1]);
        // śruba z łbem stożkowym
        translate([x_rb, 0, zt - dt_h - 1]) cylinder(d = bolt_d, h = 20);
        translate([x_rb, 0, zt + h - 0.6 - (10.4 - bolt_d) / 2])
            cylinder(d1 = bolt_d, d2 = 10.4, h = (10.4 - bolt_d) / 2 + eps);
        translate([x_rb, 0, zt + h - 0.6]) cylinder(d = 10.4, h = 1);
        // fazki końców (wsuwanie)
        for (x = [x_rear, x_nose]) translate([x, 0, zt - dt_h])
            rotate([0, 45, 0]) cube([1.4, 2 * dt_wb, 1.4], center = true);
    }
}

// ---------------- makieta pistoletu (tylko podgląd) ----------------
module pdp_slide() {
    ch = 4;
    yz([[-slide_w / 2, 0], [-slide_w / 2, slide_h - ch],
        [-slide_w / 2 + ch, slide_h], [slide_w / 2 - ch, slide_h],
        [slide_w / 2, slide_h - ch], [slide_w / 2, 0]], 0, slide_len);
    // lufa
    translate([slide_len - 20, 0, 12]) rotate([0, 90, 0])
        cylinder(d = 14.5, h = 22);
    // przyrządy: szczerbinka i muszka (celownik zdjęty z zamka)
    translate([3, -11, slide_h]) cube([9, 22, sight_h]);
    translate([slide_len - 14, -2, slide_h]) cube([7, 4, 4]);
}
module pdp_frame() {
    fw = frame_w;
    // szkielet pod zamkiem
    xz([[-2, 0], [-bt_over, -2], [-bt_over, -6], [-2, -13], [4, -22],
        [20, -20], [x_dc - 63, -18], [x_dc - 63, z_rail + 2 * pic_v + 0.6],
        [x_dc, z_rail + 2 * pic_v + 0.6], [x_dc, 0]], -fw / 2, fw / 2);
    // szyna Picatinny z rowkami
    difference() {
        yz([[-pic_top / 2, z_rail], [-pic_w / 2, z_rail + pic_v],
            [-pic_top / 2, z_rail + 2 * pic_v], [-pic_top / 2, z_rail + 7],
            [pic_top / 2, z_rail + 7], [pic_top / 2, z_rail + 2 * pic_v],
            [pic_w / 2, z_rail + pic_v], [pic_top / 2, z_rail]], x_rr, x_dc);
        for (i = [0:3]) translate([slot_x[i] - 2.6, -15, z_rail - 1])
            cube([5.2, 30, 4]);
    }
    // kabłąk spustu
    difference() {
        xz([[x_dc - 63, -16], [x_dc - 58, -40], [x_dc - 68, -50], [48, -50],
            [40, -22]], -9, 9);
        xz([[x_dc - 70, -20], [x_dc - 66, -38], [x_dc - 73, -44], [52, -44],
            [47, -20]], -10, 10);
    }
    // spust
    xz([[trig_x - 2, -18], [trig_x + 3, -30], [trig_x + 1, -40],
        [trig_x - 3, -30]], -4, 4);
    // chwyt
    xz([[4, -20], [-6, -40], [-30, -112], [22, -118], [46, -50], [40, -18]],
       -fw / 2 - 0.5, fw / 2 + 0.5);
    // dźwignie zwalniacza zamka
    xz([[40, -1], [40, -9], [89, -9], [89, -3]], -ctrl_w / 2, ctrl_w / 2);
}
module pistol() {
    color([0.32, 0.33, 0.36]) translate([-slide_pos * slide_travel, 0, 0])
        render() pdp_slide();
    color([0.2, 0.2, 0.22]) render() pdp_frame();
}

// ---------------- układanie do druku i sprawdziany ----------------
module to_bed_L() { translate([0, 0, yo]) rotate([-90, 0, 0]) children(); }
module to_bed_R() { translate([0, 0, yo]) rotate([90, 0, 0]) children(); }

// Sprawdzian szyny: cały przedni blok zacisku (obie połówki) z otworami
// ryglującymi. Przód bloku = czoło zamka. Górna płaszczyzna podniesiona
// do z = 0: przy dobrze dobranym rail_drop jest równo z dolną krawędzią
// zamka (patrzysz z boku, ok. 1 mm na zewnątrz od zamka).
module rail_gauge_half(right) {
    intersection() {
        if (right) chassis_R(); else chassis_L();
        translate([x_rr - 4, -100, -100]) cube([x_nose - x_rr + 5, 200, 100 + z_blk1 + eps]);
    }
    mirror([0, right ? 1 : 0, 0]) difference() {
        xz([[x_rr + 6, z_blk1 - 0.2], [x_rr + 6, 0], [x_nose, 0],
            [x_nose, z_blk1 - 0.2]], frame_w / 2 + frame_clr + 0.05, yo);
        for (x = lock_x) translate([x, 0, z_lock]) bolt_hole(play = lock_play);
    }
}
module rail_gauge() {
    translate([-x_rr + 4, 0, 0]) to_bed_L() rail_gauge_half(false);
    translate([-x_rr + 4, 45, 0]) to_bed_R() rail_gauge_half(true);
}
// Sprawdzian przekroju: plaster obu połówek w X = 32 (ściany na pełną
// wysokość). Nakładasz go z góry na zamek: sprawdzasz szerokość tunelu i
// luz nad przyrządami (slide_h, sight_h).
module section_gauge() {
    linear_extrude(8) projection(cut = true)
        rotate([0, 90, 0]) translate([-32, 0, 0])
            intersection() {
                union() { chassis_L(); chassis_R(); }
                translate([20, -50, z_s0 - 0.5]) cube([25, 100, 100]);
            }
}
module profile_gauge(right = true) {
    rotate([0, 0, print_rot]) linear_extrude(1.2) offset(delta = 0.01)
        projection() rotate([90, 0, 0])
            if (right) chassis_R(); else chassis_L();
}

// ---------------- wybór ----------------
if (part == "assembly") {
    color([0.85, 0.45, 0.1]) translate([0, explode, 0]) render() chassis_L();
    color([0.9, 0.55, 0.15]) translate([0, -explode, 0]) render() chassis_R();
    color([0.3, 0.32, 0.3]) translate([-explode, 0, 0]) render() stock();
    color([0.22, 0.23, 0.22]) translate([-explode * 2, 0, explode]) render() top_rail();
    color([0.15, 0.4, 0.75]) translate([explode - charge_pos * slide_travel, 0, 0]) {
        render() charger(); translate([0, explode, 0]) render() knob_placed();
    }
    color([0.3, 0.32, 0.3]) translate([acc_x0, 0, z_blk0 - explode])
        mirror([0, 0, 1]) render() acc_rail();
    if (show_pistol) pistol();
} else if (part == "chassis_L") {
    rotate([0, 0, print_rot]) to_bed_L() chassis_L();
} else if (part == "chassis_R") {
    rotate([0, 0, -print_rot]) to_bed_R() chassis_R();
} else if (part == "stock") {
    translate([0, 0, stock_t / 2]) rotate([90, 0, 0]) stock();
} else if (part == "top_rail") {
    rotate([0, 0, print_rot]) translate([-(x_rear + x_nose) / 2, 0, -(z_top - dt_h)])
        top_rail();
} else if (part == "charger") {
    // na stole przednią ścianą widełek
    translate([0, 0, 0]) rotate([0, 90, 0]) translate([-x_f1, -(ys_in) / 2, 0]) charger();
} else if (part == "knob") {
    // do druku: zewnętrzna ściana gałki na stole, występ do góry
    translate([0, 0, knob_l]) rotate([180, 0, 0]) knob();
} else if (part == "section_gauge") {
    section_gauge();
} else if (part == "acc_rail") {
    acc_rail();
} else if (part == "rail_gauge") {
    rail_gauge();
} else if (part == "profile_gauge") {
    profile_gauge(true);
} else if (part == "profile_gauge_L") {
    profile_gauge(false);
} else if (part == "pistol") {
    pistol();
}
