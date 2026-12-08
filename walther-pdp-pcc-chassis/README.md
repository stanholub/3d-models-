# Chassis PCC do Walther PDP Full Size (v2.1, PETG / Bambu Lab P2S)

Drukowana konwersja pistoletu na karabinek: zamknięta skrzynka wokół
zamka, zaciskana na szynie Picatinny pod lufą, z szyną górną pod
celownik, rączką przeładowania po lewej, kolbą stałą i szyną
akcesoryjną. Model parametryczny w
OpenSCAD, **wszystkie części drukują się bez podpór**. Pliki STL w `stl/`
są przygotowane pod **PETG na Bambu Lab P2S** (stół 256 × 256 mm).

| Lewa strona | Prawa strona (okno wyrzutowe) |
|---|---|
| ![](img/zlozenie_lewa.png) | ![](img/zlozenie_prawa.png) |

| Widok z boku | Części |
|---|---|
| ![](img/zlozenie_bok.png) | ![](img/rozstrzelone.png) |

> **Stan projektu: v2.1 (skrzynka + rączka przeładowania).** v2.1 dodaje
> do v2.0 niewspółbieżną rączkę przeładowania z lewej strony (gałka
> pod kciuk ręki podtrzymującej). Reszta skrzynki jest jak w v2.0.
>
> v1.3 z wydruku miało dwa problemy:
> płyta zasłaniała zaczepy rozkładania, a prawa połówka była cienką
> listwą, która się uginała. v2.0 to nowa konstrukcja: ściany na pełną
> wysokość, strop nad zamkiem i szyna górna spinająca obie połówki.
> Wymiary pistoletu są ze zdjęć (ok. ±1 mm); **wysokość zamka i
> przyrządów jest z jednego zdjęcia**, więc **najpierw wydrukuj
> sprawdzian przekroju i oba szablony boku (płyta 1)**. Dopiero gdy
> pasują, drukuj połówki.

## Jak to działa

- **Dwie połówki (lewa i prawa)** skręcane śrubami M5 obejmują szynę
  Picatinny pistoletu skosami 45°. **Dwie śruby przechodzą przez rowki
  szyny** i przenoszą odrzut, tak jak w montażach latarek i w fabrycznych
  zestawach.
- **Połówki tworzą zamkniętą skrzynkę wokół zamka**: ściany na pełną
  wysokość i strop 11 mm nad zamkiem. **Szyna górna** (Picatinny na całej
  długości) ma od spodu jaskółczy ogon, który wsuwasz od tyłu w gniazdo
  utworzone przez stropy obu połówek. Spina je na całej długości, więc
  przekrój jest zamknięty i wielokrotnie sztywniejszy niż dwa otwarte pasy
  z v1. Z tyłu szynę trzyma jedna śruba M5 z łbem stożkowym.
- **Celownik przenosisz z zamka na szynę górną.** Pod stropem jest
  miejsce na zamek z fabrycznymi przyrządami (szczerbinka do 7 mm) i 2,5 mm
  luzu.
- **Rączka przeładowania (lewa, niewspółbieżna):** suwak chodzi w rowku
  po wewnętrznej stronie lewej ściany, a z przodu ma widełki, które stoją
  tuż przed czołem zamka, po bokach lufy. Odciągasz gałkę: widełki pchają
  zamek do tyłu za jego czoło. Puszczasz: sprężyna zamka odpycha zamek i
  widełki z powrotem do przodu. Przy strzale zamek odchodzi od widełek do
  tyłu, a gałka stoi w miejscu. Działa też blokowanie zamka w tylnym
  położeniu: odciągnij do oporu i wciśnij zwalniacz do góry.
- **Okna:**
  - do przeładowania, z obu stron (X −57…25): zapasowo, gdyby rączka była
    zdjęta; chwytasz tylne nacięcia zamka przez oba okna,
  - wyrzutowe, z prawej (X 40…128): łuska wylatuje, gdy zamek jest już
    cofnięty o ok. 25–30 mm, więc okno zaczyna się 36 mm za oknem w zamku,
  - nad spustem, z obu stron (do X 106): **dźwignie zwalniacza zamka i
    zaczepy rozkładania są całe odsłonięte**, pistolet rozbierasz bez
    wyjmowania z chassis.
- Przy strzale zamek cofa się w zakryty tunel za pistoletem (zapas 10 mm
  za pełnym odrzutem).
- **Śruby ryglujące mają otwory podłużne (±1,5 mm wzdłuż szyny)**: śruba
  sama trafia w rowek szyny, nawet jeśli położenie rowków jest trochę inne
  niż w modelu.
- **2 pręty gwintowane M5** w narożnikach stropu, na całej długości.
- **Kolba** ma pióro, które wchodzi między połówki i jest ściśnięte 4
  śrubami M5. Górna krawędź kolby jest na wysokości stropu (wyżej niż w
  v1, bo celownik jest wyżej). Długość spust–stopka: 340 mm.
- **Szyna akcesoryjna** (Picatinny, 4 rowki) przykręcana od spodu, na
  chwyt przedni, ogranicznik dłoni albo latarkę.

| Przekrój skrzynki (X = 60, prawa strona z oknem wyrzutowym) | Zacisk na szynie (przekrój) |
|---|---|
| ![](img/przekroj_skrzynki.png) | ![](img/przekroj_zacisku.png) |

| Zamek w pełnym odrzucie (części rozsunięte) | Szyna górna do druku |
|---|---|
| ![](img/zamek_w_odrzucie.png) | ![](img/druk_szyna_gorna.png) |

| Rączka z przodu (zamek zamknięty) | Rączka odciągnięta (zamek w tyle) |
|---|---|
| ![](img/raczka_z_przodu.png) | ![](img/raczka_odciagnieta.png) |

| Widełki przed czołem zamka (od przodu) | Przekrój przez widełki (X = 189) |
|---|---|
| ![](img/raczka_widelki.png) | ![](img/przekroj_raczki.png) |

## Co dodałem w v2.1 (rączka przeładowania)

Przeładowanie przez okna w v2.0 było niewygodne: ściany mają 11 mm,
zamka widać ok. 17 mm, a sprężyna jest twarda. Dlatego v2.1 ma rączkę.

| Element | Jak |
|---|---|
| Daszek | ściany i strop obu połówek przedłużone o 10 mm przed czoło zamka (`hood_len`); górny przedni narożnik ścięty, połówki nadal mieszczą się po przekątnej stołu |
| Suwak (`raczka_suwak.stl`) | listwa 5,5 × 9,5 mm w rowku lewej ściany (6 mm głęboki, Z 22…32) + widełki 6 mm przed czołem zamka; z prawej strony widełki mają występ w płytkim rowku prawej ściany, więc się nie przekoszą |
| Widełki | wycięcie w kształcie U wokół lufy (promień 10,5 mm od osi, otwarte od dołu); pchają zamek dwoma pasami po bokach lufy (szer. ok. 4 mm, Z 2,5…23). W spoczynku stoją 0,5 mm przed czołem |
| Gałka (`raczka_galka.stl`) | ⌀ 18 mm, z występem, który wchodzi w szczelinę w lewej ścianie i dociska się do suwaka śrubą M5 × 16; przód szczeliny jest ogranicznikiem |
| Skok | 58 mm (zamek cofa się 55 mm, więc oporem jest zawsze zatrzymanie zamka w pistolecie) |
| Rozbieranie | odkręcasz gałkę (1 śruba), suwak wysuwasz do przodu z rowków, potem zamek zdejmujesz jak w v2.0 |

## Co zmieniłem w v2.0 (skrzynka)

| Problem w v1.3 | v2.0 |
|---|---|
| Płyta zasłaniała zaczepy rozkładania (X 91–102) | płyty zaczynają się w X 106 (`win_x1`), dźwignie zwalniacza i zaczepy są całe odsłonięte z obu stron |
| Prawa połówka między spustem a tunelem była listwą 4,5 × 11 mm i się uginała | ściany na pełną wysokość + strop 11 mm + szyna górna wsunięta na jaskółczy ogon; prawa połówka ma teraz na całej długości sztywny narożnik ze stropem i prętem |
| Celownik na zamku | celownik na szynie górnej (zamek pod stropem) |
| Przeładowanie za przednie nacięcia | okna do przeładowania z obu stron przy tylnych nacięciach |
| 4 pręty M5 w pasach | 2 pręty M5 w narożnikach stropu, na całą długość |

Nowe części: `szyna_gorna.stl` i `sprawdzian_przekroju.stl`. Wymiary
pistoletu, zacisk na szynie, ogon szkieletu, tunel i kolba (poza wysokością)
są takie jak w v1.3, która pasowała na szablonach.

## Pliki (`stl/`, ustawione do druku, nie obracaj)

| Plik | Co to | Na stole | PETG* |
|---|---|---|---|
| `sprawdzian_przekroju.stl` | plaster skrzynki 8 mm: tunel zamka, strop, gniazdo szyny górnej | 42 × 55 mm | 9 g |
| `sprawdzian_profilu.stl` | płaski szablon prawego boku 1,2 mm | 249 × 249 mm (po przekątnej) | 18 g |
| `sprawdzian_profilu_lewy.stl` | płaski szablon lewego boku 1,2 mm | 249 × 249 mm (po przekątnej) | 21 g |
| `sprawdzian_szyny.stl` | przedni blok zacisku (obie połówki) z otworami ryglującymi | 57 × 109 mm | 38 g** |
| `chassis_lewa.stl` | lewa połówka (gniazda łbów + podkładek) | 249 × 249 mm (po przekątnej) | 190 g |
| `chassis_prawa.stl` | prawa połówka (gniazda nakrętek, okno wyrzutowe) | 249 × 249 mm (po przekątnej) | 180 g |
| `szyna_gorna.stl` | szyna górna Picatinny z jaskółczym ogonem, 281 mm | 214 × 214 mm (po przekątnej) | 61 g |
| `kolba.stl` | kolba szkieletowa | 196 × 110 mm | 105 g |
| `szyna_akcesoryjna.stl` | szyna Picatinny pod blok przedni | 44 × 21 mm | 6 g |
| `raczka_suwak.stl` | suwak rączki z widełkami (stoi widełkami na stole) | 29 × 41 mm, 52 mm wysokości | 7 g*** |
| `raczka_galka.stl` | gałka rączki (występem do góry) | ⌀ 18 mm | 4 g*** |

\* Policzone w slicerze (PrusaSlicer, ustawienia jak niżej). Jeden
komplet (połówki, szyny, kolba, rączka) to ok. **550 g PETG**; sprawdziany
dodatkowo ok. 85 g. Ze szpuli 1 kg wyjdzie jeden komplet ze sprawdzianami,
z 2 kg trzy komplety.
\*\* Sprawdzian szyny drukuj z 3 ścianami i 15% wypełnienia (ok. 2,3 h).
Ten sam blok był w v1.3, więc jeśli już go masz, nie drukuj ponownie.
\*\*\* Suwak i gałkę drukuj **ze 100% wypełnienia** (są małe, a suwak
przenosi całą siłę sprężyny zamka). Wydrukuj od razu 2–3 suwaki na
zapas, widełki to część eksploatacyjna (patrz Ograniczenia).

Połówki chassis mają 281 × 76 mm i leżą **po przekątnej stołu**, już
obrócone w pliku: zajmują 249 × 249 mm, czyli zostaje ok. 3 mm od krawędzi
stołu. **Nie dodawaj brimu ani skirtu** do połówek i nie obracaj ich.
Szyna górna też leży po przekątnej, jaskółczym ogonem na stole.

## Druk na Bambu Lab P2S w PETG

### Płyty

| Płyta | Co | Uwagi |
|---|---|---|
| 1 | `sprawdzian_profilu` + `sprawdzian_przekroju` | **zawsze najpierw**; ok. 1 h |
| 1b | `sprawdzian_profilu_lewy` (+ ewentualnie `sprawdzian_szyny`) | 0,7 h (+2,3 h) |
| 2 | `chassis_lewa` | sama, po przekątnej, bez brimu; ok. 8 h |
| 3 | `chassis_prawa` | sama, po przekątnej, bez brimu; ok. 7,5 h |
| 4 | `szyna_gorna` + `szyna_akcesoryjna` | ok. 3 h |
| 5 | `kolba` | 4 ściany i 25% wypełnienia; ok. 4 h |
| 6 | `raczka_suwak` (2–3 szt.) + `raczka_galka` | **100% wypełnienia**; ok. 0,7 h na suwak, 0,5 h na gałkę |

### Ustawienia Bambu Studio

| Gdzie | Ustawienie | Wartość |
|---|---|---|
| Printer | | Bambu Lab P2S 0.4 nozzle |
| Plate type | | **Textured PEI Plate** (na gładkiej PEI daj klej w sztyfcie jako separator, PETG potrafi wyrwać kawałek powłoki) |
| Filament | | Bambu PETG HF (albo PETG Basic / Generic PETG), domyślny profil |
| Process | preset | 0.20mm Standard @BBL P2S |
| Quality | Layer height | **0,20 mm** (pod tę wysokość są zaprojektowane mostki nad gniazdami) |
| Strength | Wall loops | **6** (kolba: 4) |
| Strength | Top / Bottom shell layers | **5 / 5** |
| Strength | Sparse infill density | **40%** (kolba: 25%) |
| Strength | Sparse infill pattern | **Gyroid** |
| Support | Enable support | **wyłączone** |
| Others | Brim type | No-brim albo Auto |

Ustawienia dla kolby zmień tylko dla niej: prawy przycisk na obiekcie →
dodaj ustawienia (Wall loops, Sparse infill density).

Przy 6 ścianach strop, narożniki z prętami i bloki wychodzą prawie
pełne, a to one pracują. Większe wypełnienie dodaje głównie masę.

### Wskazówki do PETG

- **Wysusz filament** (65 °C, 6–8 h w suszarce lub w AMS 2 Pro / AMS HT,
  jeśli masz). Wilgotny PETG ciągnie nitki i ma słabsze połączenia warstw.
- Przed pierwszym wydrukiem przetrzyj płytę IPA. Nie dotykaj jej palcami.
- Po druku odczekaj, aż stół wystygnie, zanim zdejmiesz długie połówki.
  Wygięcie płyty na ciepło może je skrzywić.
- Kanały prętów nie potrzebują rozwiercania. Jeśli pręt nie wchodzi, przejedź
  kanał wiertłem 5,5 mm.
- Jaskółczy ogon szyny górnej ma 0,25 mm luzu. Jeśli szyna wchodzi
  ciężko, przejedź boki ogona papierem ściernym; nie smaruj olejem
  (PETG go nie lubi), najwyżej suchym grafitem lub PTFE.
- Jeśli drukujesz inną wysokością warstwy niż 0,2 mm, ustaw parametr `layer`
  i wygeneruj STL ponownie. Mostki nad gniazdami są liczone na warstwę.

### Sprawdziłem w slicerze

Wszystkie pliki pocięte w PrusaSlicer 2.7 na stole 256 × 256 mm z
ustawieniami jak wyżej: mieszczą się, tną się bez błędów i bez ostrzeżeń
o wiszących fragmentach. Dokładny czas pokaże Bambu Studio. PrusaSlicer
z prędkościami zbliżonymi do P2S liczył ok. 8 h na lewą połówkę, 7,5 h na
prawą, 3 h na szynę górną, 4 h na kolbę i ok. 1,2 h na rączkę, czyli
ok. 24 h na komplet. Na P2S będzie
raczej krócej.

## Krok 1: zmierz pistolet (jeśli sprawdziany nie pasują)

**Rozładuj pistolet, wyjmij magazynek, sprawdź komorę.** Mierz suwmiarką i
wpisz wartości w OpenSCAD (Okno → Customizer, sekcje „ZMIERZ”).
Współrzędna X liczy się od tylnej płaszczyzny zamka w stronę lufy.

| Parametr | Domyślnie | Co zmierzyć |
|---|---|---|
| `slide_len` | 186 | długość zamka |
| `slide_w` | 29,5 | szerokość zamka w najszerszym miejscu |
| `slide_h` | 23 | wysokość zamka nad jego dolną krawędzią, bez przyrządów |
| `sight_h` | 7 | o ile najwyższy przyrząd (szczerbinka) wystaje nad zamek |
| `slide_travel` | 55 | o ile zamek cofa się do tyłu (zmierz przy zamku odciągniętym do oporu) |
| `dc_overhang` | 1 | o ile zamek wystaje do przodu poza czoło szyny |
| `frame_w` | 31 | szerokość szkieletu tuż nad szyną |
| `ctrl_w` | 34,5 | największa szerokość pistoletu (po dźwigniach zwalniacza zamka) |
| `rail_drop` | 15,2 | od dolnej krawędzi zamka do dolnej płaszczyzny szyny |
| `rail_len` | 52 | długość szyny licząc od jej czoła |
| `slot_first` | 11 | od czoła szyny do środka pierwszego rowka |
| `lock_play` | 1,5 | luz otworów ryglujących wzdłuż szyny (na stronę) |
| `bt_over` | 17 | o ile ogon szkieletu (beavertail) wystaje za tył zamka |
| `win_x1` | 106 | X, od którego zaczynają się płyty (przed zaczepami rozkładania, X ok. 91–102) |
| `ej_x0` | 76 | tylna krawędź okna wyrzutowego w zamku − 3 |
| `ej_x1` | 124 | przód okna wyrzutowego w chassis − 4 |
| `ej_back` | 36 | o ile za oknem w zamku zaczyna się okno wyrzutowe chassis |
| `win_z0` | 6 | dolna krawędź okien (wyrzutowego i do przeładowania) nad linią zamka |
| `chg_x1` | 25 | przód okien do przeładowania (za tylnymi nacięciami zamka) |
| `trig_x` | 75 | X spustu (tylko do długości kolby) |

Pistolet ze zdjęć ma ok. 203 mm długości (zamek 186, ogon 17). Model używa teraz wymiarów zmierzonych, więc wersja
lufy nie ma znaczenia.

## Krok 2: sprawdziany (płyta 1)

**Pistolet rozładowany, magazynek wyjęty, komora sprawdzona.** Do
sprawdzianu szyny wystarczy wiertło albo gwóźdź 5 mm i linijka. Celownik
zdejmij z zamka (w v2.0 idzie na szynę górną).

Wszystkie wymiary X liczysz **od tylnej ściany zamka** (zamek w przednim
położeniu) w stronę lufy, a wysokości **od linii styku zamka ze
szkieletem**.

### Sprawdzian przekroju (`sprawdzian_przekroju`)

Plaster skrzynki w skali 1:1: ściany tunelu, strop z gniazdem szyny górnej
i kanały prętów. Sprawdza, czy zamek z przyrządami mieści się pod stropem.

1. Połóż pistolet na boku albo trzymaj go poziomo. Nałóż sprawdzian z góry
   na zamek jak odwrócone „U”, gniazdem szyny do góry.
2. Dolne końce ramion mają być **1,5 mm nad linią styku zamka ze
   szkieletem**. Sprawdzian nie może dotykać dźwigni zwalniacza zamka.
3. Przesuń go wzdłuż całego zamka, także nad szczerbinką i muszką.

| Co widzisz | Znaczy | Popraw |
|---|---|---|
| Przesuwa się po całym zamku, nad szczerbinką szczelina ok. 2–3 mm | dobrze | nic |
| Zahacza o szczerbinkę (albo muszkę) | przyrząd wyższy niż 7 mm | zmierz i wpisz `sight_h` |
| Nad szczerbinką szczelina większa niż 5 mm | zapas za duży, celownik wyjdzie niepotrzebnie wysoko | zmniejsz `sight_h` o (szczelina − 2,5) |
| Ramiona nie sięgają do 1,5 mm nad linię zamka, bo strop opiera się na zamku | zamek wyższy niż 23 mm | zmierz i wpisz `slide_h` |
| Ramiona ocierają o boki zamka | zamek szerszy | zmierz i wpisz `slide_w` |

### Sprawdzian szyny (`sprawdzian_szyny`)

Blok zacisku jest taki sam jak w v1.3. Jeśli sprawdzian v1.3 pasował,
pomiń ten punkt.

To cały przedni blok chassis (od tyłu szyny do czoła zamka): lewa
szczęka z okrągłymi gniazdami na łby i prawa z sześciokątnymi na
nakrętki. Dwa **podłużne** otwory to otwory śrub ryglujących. Górna
płaszczyzna szczęk jest podniesiona do wysokości linii zamek/szkielet
(tylko w sprawdzianie).

Śruby M5 nie są potrzebne. Wystarczy **wiertło 5 mm** (albo gwóźdź 5 mm).

1. Przyłóż szczęki do szyny z obu stron, zahaczając skosy o krawędzie
   szyny. **Przednia ściana sprawdzianu ma być równo z czołem zamka.**
   Ściśnij szczęki palcami albo gumką recepturką.
2. **Rowki:** przełóż wiertło przez oba podłużne otwory na wylot. Ma
   przejść przez rowek szyny bez siłowania. Zapamiętaj, w której części
   otworu leży: z przodu, na środku czy z tyłu.
3. **Wysokość (`rail_drop`):** patrz z boku. Górna płaszczyzna szczęk ma
   być na wysokości dolnej krawędzi zamka (ok. 1 mm obok niej, bo szczęki
   są szersze od zamka).
4. **Skosy:** szczęki trzymają szynę bez luzu, pod szyną zostaje szczelina
   między szczękami.

| Co widzisz | Znaczy | Popraw |
|---|---|---|
| Wiertło przechodzi przez oba otwory, gdzieś w środkowej części | dobrze | nic |
| Wiertło przechodzi tylko przy przedniej / tylnej krawędzi otworów | rowki są przesunięte | `slot_first` o tyle mniej / więcej (po 0,5 mm) |
| Wiertło przechodzi przez jeden otwór, przez drugi nie | rozstaw rowków inny niż 10 mm | zmierz odległość środków rowków 1 i 3 i napisz mi |
| Górna płaszczyzna szczęk **niżej** niż dół zamka o `d` | szyna dalej od zamka | `rail_drop` = 15,2 + `d` |
| Górna płaszczyzna szczęk **wyżej** niż dół zamka o `d` | szyna bliżej zamka | `rail_drop` = 15,2 − `d` |
| Szczęki stykają się ze sobą, a szyna nadal ma luz | szyna węższa niż norma | `rail_clr` mniej o 0,1 (np. 0,1) |
| Szczęk nie da się założyć | szyna szersza | `rail_clr` więcej o 0,05–0,1 |
| Szczęki odstają u góry, dociśnięte przez szkielet nad szyną | szkielet szerszy niż 31 mm | zmierz i wpisz `frame_w` |

`rail_drop` jest ważny: od niego zależy wysokość podłogi tunelu pod
cofającym się zamkiem (zapas 2,5 mm). Pomyłka o 2 mm i zamek ociera.

### Szablon boku (`sprawdzian_profilu`)

Płaski obrys prawej połówki chassis w skali 1:1, z otworami w miejscach
śrub i oknami. Przykładasz go do **prawego** boku pistoletu.
`sprawdzian_profilu_lewy` przykładasz tak samo do lewego boku (odwrócony
na drugą stronę). Na obu sprawdzasz przede wszystkim, czy **dźwignia
zwalniacza zamka i zaczep rozkładania są całe odkryte**, czy tylne
nacięcia zamka są w oknie do przeładowania i czy ogon szkieletu mieści się
przed ścianą tylną.

![](img/sprawdzian_profilu_jak_czytac.png)

1. Połóż pistolet na lewym boku. Połóż szablon na prawym boku tak, żeby
   głęboki blok z otworami był pod wylotem lufy. Jeśli kształt wygląda
   odwrotnie, odwróć szablon na drugą stronę.
2. **Ustaw szablon:** przednia krawędź równo z czołem zamka, dolna
   krawędź okien równolegle do linii styku zamka ze szkieletem. **Nie dosuwaj go do ogona
   szkieletu**: przy dobrych wymiarach między ogonem a ścianą tylną
   zostaje ok. 1,5 mm. Przyklej taśmą malarską.
3. Sprawdź punkty z rysunku. Gdzie się nie zgadza, zmierz na pistolecie i
   wpisz:

| Punkt | Warunek | Parametr do poprawy |
|---|---|---|
| 1 | w podłużnych otworach widać rowki 1 i 3 szyny | `slot_first` (dokładniej sprawdzisz sprawdzianem szyny) |
| 2 | okno wyrzutowe chassis zaczyna się ok. 36 mm za oknem w zamku, jego dolna krawędź jest niżej niż dolna krawędź okna w zamku | `ej_x0` = tylna krawędź okna w zamku − 3; `win_z0` |
| 3 | przód dolnego bloku szablonu równo z czołem szkieletu; daszek nad nim wystaje 10 mm przed czoło zamka | `slide_len`, `dc_overhang` |
| 4 | cała dźwignia zwalniacza i cały zaczep rozkładania (z obu stron) za tylną krawędzią płyty, z ok. 3 mm zapasu | `win_x1` = przód zaczepu + 3 |
| 4b | tylne nacięcia zamka widać w oknie do przeładowania | `chg_x1` = przód nacięć |
| 5 | koniec ogona szkieletu ok. 1,5 mm przed ścianą tylną | `bt_over` = o ile ogon wystaje za tylną ścianę zamka |
| 6 | szczerbinka wystaje nad górną krawędź okien najwyżej ok. 0,5 mm | `sight_h` (dokładnie: sprawdzian przekroju) |

Jeśli po poprawkach coś się zmieniło, wygeneruj sprawdziany jeszcze raz
i dopiero gdy pasują, drukuj połówki.

```sh
# nowe sprawdziany i połówki po poprawkach (przykład)
openscad -o sprawdzian_szyny.stl   -D 'part="rail_gauge"'    -D rail_drop=15.6 -D slot_first=10.5 pdp_pcc_chassis.scad
openscad -o sprawdzian_przekroju.stl -D 'part="section_gauge"' -D sight_h=6 pdp_pcc_chassis.scad
openscad -o chassis_lewa.stl  -D 'part="chassis_L"' -D rail_drop=15.6 -D sight_h=6 pdp_pcc_chassis.scad
openscad -o chassis_prawa.stl -D 'part="chassis_R"' -D rail_drop=15.6 -D sight_h=6 pdp_pcc_chassis.scad
openscad -o szyna_gorna.stl   -D 'part="top_rail"'  -D sight_h=6 pdp_pcc_chassis.scad
```

## Potrzebne elementy

| Na 1 komplet | Na 3 komplety | Element | Do czego |
|---|---|---|---|
| 9 | 27 | śruba imbusowa **M5 × 50** (DIN 912 / ISO 4762), stal 8.8 lub nierdzewna A2 | skręcenie połówek: 2 ryglujące w rowkach szyny, 2 zacisku, 1 w podłodze tunelu, 4 kolby |
| 9 | 27 | **podkładka M5 DIN 125** (10 × 1 mm) | pod łby, w gniazdach lewej połówki |
| 10 | 30 | nakrętka **M5 samokontrująca** (nyloc, DIN 985) | 9 w gniazdach prawej połówki + 1 pod szynę górną |
| 1 | 3 (+ zapas) | śruba imbusowa **M5 × 16** (DIN 912) | gałka rączki przeładowania |
| 1 | 3 | śruba **M5 × 25 z łbem stożkowym** (DIN 7991 / ISO 10642) | szyna górna |
| 2 + 2 | 6 + 6 | śruba imbusowa **M5 × 12** + zwykła nakrętka M5 | szyna akcesoryjna |
| 1 | 3 (+ zapas) | **zwykła nakrętka M5** (DIN 934, 4 mm) | w suwaku rączki (nyloc się nie zmieści) |
| — | — | klej do gwintów średni (niebieski, np. Loctite 243) | śruba gałki |
| 2 × 270 mm | 2 m pręta | **pręt gwintowany M5** (z pręta 1 m wychodzą 3 odcinki) | pręty w narożnikach stropu |
| — | — | żywica epoksydowa dwuskładnikowa (np. 5-minutowa), ok. 5 ml na komplet | wklejenie prętów |
| — | — | guma samoprzylepna 1–2 mm, kawałek 15 × 25 mm | podkładka między ogonem szkieletu a oporą |
| ok. 550 g | ok. 1,7 kg | PETG | połówki, szyny, kolba, rączka (+ zapasowe suwaki) |

Śruby, podkładki i nakrętki najtaniej kupić w opakowaniach po 50 albo 100
sztuk. Dodatkowo przyda się klucz imbusowy 4 mm (M5 DIN 912), 3 mm (łeb
stożkowy M5) i 8 mm płaski albo nasadowy (nakrętki), piłka do metalu i
pilnik do prętów.

## Montaż

1. **Pręty:** utnij 2 × 270 mm, stępij końce pilnikiem. Wstrzyknij żywicę w
   kanały w narożnikach stropu (od tyłu połówek, kanał ma 276 mm) i wkręć
   pręty do oporu, zlicowane z tylną ścianą. Zostaw do pełnego
   utwardzenia.
2. **Szyna akcesoryjna:** włóż dwie nakrętki M5 w gniazda na płaszczyźnie
   podziału jednej z połówek (pod blokiem przednim).
3. **Nakrętka szyny górnej:** włóż nakrętkę nyloc w półgniazdo sześciokątne
   z tyłu stropu lewej połówki (na płaszczyźnie podziału, nad gniazdem
   pióra kolby). Przytrzymaj kawałkiem taśmy.
4. **Rozładowany** pistolet bez celownika na zamku połóż w lewej połówce,
   szyna w skosach. Przełóż śruby ryglujące przez podłużne otwory i rowki
   szyny, dosuń pistolet do tyłu (ogon szkieletu w stronę opory).
5. Nałóż prawą połówkę, włóż pióro kolby w gniazdo z tyłu i przełóż
   wszystkie śruby M5 × 50 z podkładkami (łby z lewej, nakrętki z prawej).
   Dokręć je na razie lekko.
6. **Szyna górna:** wsuń ją od tyłu jaskółczym ogonem w gniazdo na
   stropie, aż otwór z tyłu szyny trafi nad nakrętkę. Wkręć śrubę z łbem
   stożkowym M5 × 25 (łeb ma się schować w szynie).
7. Dokręcaj **najpierw dwie śruby ryglujące i dwie śruby zacisku** na
   krzyż, potem podłogę tunelu, kolbę i śrubę szyny górnej. **W PETG:
   1–1,5 Nm**, czyli do wyraźnego oporu krótkim ramieniem klucza
   imbusowego plus ćwierć obrotu. Mocniej nie: PETG pod łbem zacznie się
   zgniatać. Pod szyną pistoletu ma zostać widoczna szczelina między
   połówkami.
8. Przykręć szynę akcesoryjną od spodu śrubami M5 × 12.
9. Podklej oporę za ogonem szkieletu gumą tak, żeby lekko dotykała ogona.
10. Załóż celownik na szynę górną i wyzeruj go od nowa.
11. **Rączka przeładowania:** wciśnij zwykłą nakrętkę M5 w gniazdo
    sześciokątne od wewnętrznej strony suwaka (kropla kleju CA, żeby nie
    wypadła). Wsuń suwak od przodu w daszek: listwa w rowek lewej ściany,
    występ widełek w rowek prawej. Przesuń go, aż nakrętka będzie widoczna
    w szczelinie lewej ściany. Włóż gałkę występem w szczelinę i przykręć
    śrubą M5 × 16 z kroplą kleju do gwintów, do oporu (występ dociska się
    do suwaka, nie do ściany).
12. **Po 24 godzinach dokręć śruby jeszcze raz.** PETG osiada pod
    naciskiem, nakrętki nyloc nie odkręcą się, ale docisk spada.

**Rozbieranie pistoletu w chassis:** odkręć gałkę i wysuń suwak rączki do
przodu. Zaczepy rozkładania są odsłonięte, a skrzynka jest otwarta z
przodu, więc zamek zdejmujesz do przodu bez rozkręcania chassis (jak
zwykle: rozładowany, zamek lekko cofnięty, zaczepy w dół, spust, zamek do
przodu). Składanie w odwrotnej kolejności; suwak wsuwasz dopiero, gdy
zamek jest na miejscu.

## Kontrola przed strzelaniem

Wszystko na **rozładowanej** broni:

- Zamek przesuwa się ręką na całej drodze **bez ocierania** o ściany,
  strop (szczerbinka!), podłogę tunelu i blok przedni. Zatrzymuje się na zwalniaczu i wraca po zwolnieniu.
- Spust, zwalniacz zamka, zatrzask magazynka i zaczepy rozkładania
  działają, magazynek wypada swobodnie.
- **Rączka:** odciągnij gałkę do oporu: zamek cofa się do końca i
  zatrzymuje na zwalniaczu (po wciśnięciu go do góry). Puść gałkę przy
  zamkniętym zamku: wraca z zamkiem do przodu sama, bez zacinania. W
  spoczynku gałka jest na przodzie szczeliny.
- Popatrz od przodu: **przez wycięcie widełek widać całe czoło lufy**, a
  widełki nie są pęknięte ani nadtopione.
- Nabojami szkolnymi: odciągnij gałkę i puść ją (nie odprowadzaj ręką).
  Zamek ma wejść do końca w położenie przednie razem z widełkami. Jeśli
  zatrzymuje się kilka mm przed końcem, napisz mi (luz rowków `cg_clr`).
- Nic nie zasłania okna wyrzutowego ani miejsca za nim (sprawdź wyrzut
  nabojami szkolnymi: odciągnij zamek energicznie, nabój ma wylecieć w
  prawo przez okno wyrzutowe, nie odbijając się od stropu z powrotem do
  środka). Pod stropem przy strzelaniu łuska wylatuje szybciej i bardziej
  płasko niż przy przeładowaniu ręką; jeśli na strzelnicy łuski odbijają
  się od krawędzi okna, napisz mi, powiększę okno.
- Pistolet nie rusza się w chassis przy szarpaniu za kolbę.

Na strzelnicy zacznij od pojedynczych nabojów ładowanych po jednym, po
każdym strzale sprawdź śruby i wydruk. Po pierwszych 50 strzałach dokręć
śruby. Pęknięcie warstw gdziekolwiek przy zacisku lub gnieździe kolby
oznacza koniec używania tej części.

**Twarz trzymaj za blokiem tylnym.** Zamek cofa się 55 mm za pistolet, do
wnętrza zakrytego tunelu; przez okna do przeładowania widać go z boku.

**Temperatura:** PETG mięknie od ok. 70–80 °C. Nie zostawiaj złożonej broni
w nagrzanym aucie ani na słońcu za szybą.

## Weryfikacja modelu

Sprawdziłem skryptami (na makiecie pistoletu z tych samych parametrów):

- **Kolizje:** chassis, szyna górna i kolba nie przecinają się z makietą
  pistoletu (z przyrządami) ani przy zamku z przodu, ani w pełnym odrzucie.
  Suwak rączki z gałką nie przecina się z połówkami, szyną górną ani
  pistoletem w obu skrajnych położeniach, przy wysuwaniu do przodu
  (bez gałki) też nie. Przy odciągnięciu o pełny skok zamka widełki
  stykają się z czołem zamka płasko (pasy po bokach lufy, do Z 23).
  Pióro kolby nie przecina się z gniazdem, a jaskółczy ogon szyny górnej
  z gniazdem w połówkach.
- **Druk bez podpór:** jedyne powierzchnie skierowane w dół poza stołem to
  schodkowa fazka krawędzi (stopnie 0,3 mm), mostki nad gniazdami śrub
  (do 10,6 mm) i płaskie szczyty kanałów prętów (1,1 mm). Gniazdo
  jaskółczego ogona drukuje się jako rowek od góry, a ogon szyny górnej
  leży na stole.
- **Ścianki:** najcieńsza ścianka wokół gniazd śrub ma 2,1 mm (1,0 mm tylko
  w fazce pierwszych warstw).
- **Stół i slicer:** wszystkie części mieszczą się na 256 × 256 mm
  (połówki z daszkiem 249,4 × 250 mm, zapas ok. 3 mm) i tną się bez ostrzeżeń (PrusaSlicer 2.7).
- Wszystkie STL są zamkniętymi bryłami.

Makieta jest uproszczona, więc ten test potwierdza spójność modelu z
parametrami, a nie dopasowanie do prawdziwego pistoletu. Od tego są
sprawdziany.

## Parametry (OpenSCAD → Okno → Customizer)

Poza wymiarami pistoletu z kroku 1:

| Parametr | Domyślnie | Opis |
|---|---|---|
| `part` | `assembly` | `assembly` / `chassis_L` / `chassis_R` / `top_rail` / `charger` / `knob` / `stock` / `acc_rail` / `section_gauge` / `rail_gauge` / `profile_gauge` / `profile_gauge_L` |
| `slide_pos`, `charge_pos`, `explode` | 0, 0, 0 | podgląd: położenie zamka, rączki, rozsunięcie części |
| `z_bore` | 13 | oś lufy nad dolną krawędzią zamka (środek wycięcia widełek) |
| `fork_r`, `fork_t`, `fork_z0` | 10,5, 6, 2,5 | promień wycięcia widełek, ich grubość, dolna krawędź |
| `hood_len` | 10 | o ile daszek wystaje przed czoło zamka |
| `cg_travel`, `cg_clr` | 58, 0,25 | skok rączki, luz suwaka w rowkach |
| `print_rot` | 45 | obrót połówek, szyny górnej i szablonów na stole |
| `strip_t` | 11 | grubość ścian obok zamka (PA-CF: wystarczy 9) |
| `top_t` | 11 | grubość stropu nad zamkiem |
| `top_clr` | 2,5 | luz nad szczerbinką pod stropem |
| `dt_clr` | 0,25 | luz jaskółczego ogona szyny górnej |
| `win_band` | 3 | pas ściany między górną krawędzią okien a stropem |
| `tun_clr` | 1,75 | luz zamka w tunelu na stronę |
| `rail_clr` | 0,2 | luz na skosach szyny |
| `clamp_gap` | 0,5 | szczelina między połówkami pod szyną |
| `bt_gap` | 1,5 | luz za ogonem szkieletu (pod gumę) |
| `lock_slots` | [0, 2] | rowki, przez które idą śruby ryglujące |
| `head_d`, `head_h` | 10,6, 6,5 | gniazdo łba z podkładką |
| `lop` | 340 | długość kolby spust–stopka |
| `stock_t`, `butt_h` | 24, 110 | grubość kolby i wysokość stopki |
| `rod_d` | 5 | średnica prętów zbrojących |
| `layer` | 0,2 | wysokość warstwy (mostki nad gniazdami) |

```sh
# kolba krótsza o 2 cm
openscad -o kolba.stl -D 'part="stock"' -D lop=320 pdp_pcc_chassis.scad
```

## Ograniczenia

- Wymiary PDP są odczytane ze zdjęć, nie z suwmiarki (ok. ±1 mm);
  wysokość zamka i przyrządów z jednego zdjęcia (stąd sprawdzian
  przekroju).
- Celownik jest wysoko: górna płaszczyzna szyny jest ok. 53 mm nad linią
  zamek/szkielet, czyli ok. 40 mm nad osią lufy; z typowym kolimatorem
  linia celowania wypada ok. 60–70 mm nad lufą. Na krótkich dystansach
  pamiętaj o tej poprawce.
- Pistolet jest przykręcony 9 śrubami, nie ma szybkiego zatrzasku.
  Rozbierać go (zdjąć zamek) można bez wyjmowania z chassis.
- Kolba jest stała, wąska (24 mm) i bez regulacji. Nie ma składania ani
  poduszki policzkowej.
- **Widełki stoją tuż przy wylocie lufy** (przed czołem zamka), więc
  dostają gorące gazy i sadzę przy każdym strzale. Krawędź wycięcia jest
  6 mm od pocisku, ale PETG może się tam z czasem nadtapiać i wykruszać.
  Traktuj suwak jako część eksploatacyjną: oglądaj widełki co 50 strzałów
  i wymień, gdy krawędź jest nadpalona albo pęknięta. Jeśli się topi
  szybko, zwiększ `fork_r` do 11,5 (pchające pasy zrobią się węższe).
  **Nie strzelaj z pękniętymi widełkami**, kawałek przed lufą to ryzyko.
- Położenie osi lufy i żerdzi sprężyny wziąłem ze zdjęć czoła (oś ok.
  13 mm nad dolną krawędzią zamka). Wycięcie jest otwarte od dołu, więc
  żerdź pod lufą widełek nie dotyka, ale sprawdź na pistolecie, że
  widełki opierają się o czoło zamka, a nie o lufę.
- Suwak z gałką (ok. 15 g) wraca do przodu razem z zamkiem po
  przeładowaniu. Przy strzelaniu stoi z przodu i zamka nie obciąża, ale
  sprawdź nabojami szkolnymi, że zamek dochodzi do końca.
- Rączka jest tylko z lewej strony. Okna do przeładowania zostały jako
  zapas (np. bez suwaka).
- Pod stropem łuska musi wylecieć bokiem przez okno. Model tego nie
  sprawdzi; sprawdź nabojami szkolnymi i ostrożnie na strzelnicy.
- Tylna opora tylko dotyka ogona szkieletu przez gumę. Pistolet trzyma
  się w chassis na szynie.
- PETG jest wyraźnie bardziej elastyczny niż PA-CF. Zamknięty przekrój z
  prętami ugina się dużo mniej niż v1, ale nadal więcej niż metalowy
  zestaw.
- Wersja tylko na stół 256 mm (połówki zajmują 249 × 249 mm).

## Historia zmian

### poprawki po przymiarce szablonu v1.2 (v1.3)

Lewy szablon v1.2 pasował poza dwoma miejscami, które zaznaczyłeś
markerem, a prawy zasłaniał prawą dźwignię zwalniacza zamka:

| Zmiana | v1.2 | v1.3 | Skąd |
|---|---|---|---|
| Początek płyt na wysokości szkieletu `win_x1` (obie strony) | 74 | **91** | zaczernione tylne naroże płyty: zasłaniało przód dźwigni zwalniacza |
| Prawa płyta usztywniająca (`rplate`) | X 30–80 | **usunięta** | zasłaniała prawą dźwignię zwalniacza |
| Ogon szkieletu za zamkiem `bt_over` | 3 | **17** | ściana tylna wchodziła ok. 15 mm na ogon (obszar z krzyżykiem) |
| Zapas tunelu `tun_margin` | 7 | **10** | długość zamka ze zdjęć jest niepewna o kilka mm |
| Lewe pręty kończą się w X | 72 | **118** | lewy pas ma pełną wysokość do X 124, a lewa połówka niesie teraz całe obciążenie |
| Wysokość listwy pod wyrzutem `ej_top` | 5 | **6** | trochę więcej materiału w prawej listwie (dolna krawędź okna jest ok. 9 mm) |

Cały pistolet ma więc ok. 203 mm (zamek 186 + ogon 17), a chassis
281 mm. Położenia rowków i `rail_drop` się nie zmieniły (linijka przy
wylocie potwierdza 15 mm).

### poprawki po przymiarce szablonu v1.1 (v1.2)

Na zdjęciach szablon v1.1 wystawał ok. 13 mm przed wylot, okienko
zaczepów wypadało na napisie „MADE IN GERMANY”, a płyta zasłaniała
poduszkę zwalniacza zamka. Zmierzyłem pistolet na zdjęciach (szablon
leżący na boku pistoletu daje skalę w tej samej płaszczyźnie, linijka
ją potwierdza):

| Wymiar | v1.1 (szacunek) | v1.2 (zmierzone) |
|---|---|---|
| Długość zamka `slide_len` | 190,5 | **186** (cały pistolet ok. 189) |
| Ogon szkieletu za zamkiem `bt_over` | 10 | **3** |
| Zamek przed czołem szyny `dc_overhang` | 12,7 | **1** (zamek i szkielet kończą się równo) |
| Szyna `rail_len`, rowki | 42 mm, 3 rowki | **52 mm, 4 rowki** |
| Czoło szyny → środek 1. rowka `slot_first` | 8,5 | **11** |
| Dół szyny → linia zamka `rail_drop` | 17,5 | **15,2** |
| Okno wyrzutowe | 79–121 | **79–109**, dolna krawędź 9 mm nad linią zamka |
| Poduszka zwalniacza zamka | do 57 | **40–70**, `win_x1` 60 → **74** |
| Zaczep rozkładania | 106–117 | **91–102** |

Do tego zmiany konstrukcji:

| Zmiana | Po co |
|---|---|
| Prawa ścianka obniżona już od X = 40 (36 mm za oknem wyrzutowym), a nie od tylnej krawędzi okna | v1.1 zasłaniało łuskę wylatującą przy cofniętym zamku: groźba zacięć typu „komin” |
| Prawa płyta usztywniająca pod obniżoną ścianką (X 30–80) | odzyskuje sztywność prawej połówki; zasłania prawą dźwignię zwalniacza (w v1.3 usunięta) |
| Otwory śrub ryglujących podłużne ±1,5 mm | położenie rowków ze zdjęć ma ok. ±1 mm niepewności |
| Blok zacisku do czoła zamka, gniazdo szyny otwarte z przodu, 2 śruby zacisku zamiast 4 | szkielet kończy się równo z zamkiem, nie ma miejsca na nos przed nim |
| Szyna akcesoryjna: `acc_x0` 140, śruby w X 147 i 177 | nowe położenie śrub zacisku |
| Okienka zaczepów rozkładania wyłączone | osłabiałyby prawą połówkę |
| Nowy sprawdzian szyny: cały blok zacisku zamiast plasterka, z kontrolą wysokości | sprawdza położenie rowków i `rail_drop` naraz |
| Drugi szablon: lewy bok (`sprawdzian_profilu_lewy`) | lewa i prawa połówka różnią się teraz obrysem |

### zmiany pod PETG (v1.1)

PETG jest 2–3 razy mniej sztywny niż nylon z włóknem węglowym i pełznie pod
stałym naciskiem (np. pod łbem dokręconej śruby). Dlatego:

| Zmiana | v1 | v1.1 (PETG) | Po co |
|---|---|---|---|
| Grubość pasów obok zamka (`strip_t`) | 9 mm | **11 mm** | +22% sztywności, chassis ma 55 mm szerokości |
| Gniazda łbów (`head_d` × `head_h`) | 9,4 × 5,5 | **10,6 × 6,5 mm** | mieszczą **podkładkę M5 DIN 125**: nacisk łba rozkłada się na o 65% większą powierzchnię |
| Śruby | M5 × 45 | **M5 × 50** | nakrętka nyloc łapie gwint całą wysokością |
| Wysokość bloku zacisku (`blk_h`) | 15 mm | **17 mm** | ścianka pod gniazdami łbów ≥ 2,3 mm |
| Kanały prętów | okrągłe | **kropla, szpic do góry** | PETG nie zwisa w sklepieniu, pręt wchodzi bez rozwiercania |
| Luzy: skosy szyny / szkielet / pióro kolby | 0,15 / 0,40 / 0,20 | **0,20 / 0,45 / 0,25 mm** | PETG lekko „puchnie” na krawędziach |
| Otwór M5 / gniazdo nakrętki | 5,4 / 8,3 | **5,5 / 8,4 mm** | jw. |
| Szablon profilu | prosty (282 mm) | **obrócony o 45°** | mieści się na stole P2S bez obracania w slicerze |

Przy okazji poprawiłem w v1.1 dwie rzeczy, które były też w v1: gniazdo przedniej
śruby zacisku przecinało skośną krawędź płyty, a na styku pasa z blokiem
przednim była szczelina 1 × 2,4 mm na wylot.

## Prawo

Dołożenie kolby do pistoletu jest w różnych krajach różnie traktowane (w
USA taki zestaw to SBR podlegający rejestracji NFA, a pionowy chwyt
przedni na pistolecie to osobna kategoria). Sprawdź przepisy u siebie i
regulamin strzelnicy, zanim to złożysz.
