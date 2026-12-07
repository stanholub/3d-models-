# Chassis PCC do Walther PDP Full Size (v1.3, PETG / Bambu Lab P2S)

Drukowana konwersja pistoletu na karabinek: chassis zaciskane na szynie
Picatinny pod lufą, z kolbą stałą i szyną akcesoryjną. Model parametryczny
w OpenSCAD, **wszystkie części drukują się bez podpór**. Pliki STL w `stl/`
są przygotowane pod **PETG na Bambu Lab P2S** (stół 256 × 256 mm).

| Lewa strona | Prawa strona (okno wyrzutowe) |
|---|---|
| ![](img/zlozenie_lewa.png) | ![](img/zlozenie_prawa.png) |

| Widok z boku | Części |
|---|---|
| ![](img/zlozenie_bok.png) | ![](img/rozstrzelone.png) |

> **Stan projektu: v1.3, wymiary ze zdjęć egzemplarza.** v1.2 miało
> wymiary odczytane ze zdjęć szablonu v1.1 z linijką (ok. ±1 mm). v1.3
> poprawia to, co pokazała przymiarka lewego szablonu v1.2: obie dźwignie
> zwalniacza zamka są teraz odsłonięte, a ściana tylna odsunięta za
> dłuższy ogon szkieletu. Śruby ryglujące mają otwory podłużne, które
> pokrywają niepewność położenia rowków.
> **Najpierw wydrukuj sprawdziany v1.3 (płyta 1 i 1b)** i przyłóż je do
> pistoletu. Dopiero gdy pasują, drukuj połówki.

## Jak to działa

- **Dwie połówki (lewa i prawa)** skręcane śrubami M5 obejmują szynę
  Picatinny pistoletu skosami 45°. **Dwie śruby przechodzą przez rowki
  szyny** i przenoszą odrzut, tak jak w montażach latarek i w fabrycznych
  zestawach (np. Recover Tactical 20/20).
- **Zamek zostaje odkryty od góry.** Kolimator i przyrządy zostają na
  zamku. Przeładowujesz za **przednie nacięcia zamka** (są odkryte z obu
  stron) albo za górną część zamka. Przy strzale zamek cofa się w tunel
  za pistoletem (zapas 10 mm za pełnym odrzutem).
- **Prawa ścianka jest obniżona do 6 mm nad linią zamka na całej długości
  od 36 mm za oknem wyrzutowym do wylotu.** Łuska wylatuje, gdy zamek jest
  już cofnięty o ok. 25–30 mm, więc okno musi być otwarte także tam, gdzie
  jest wtedy.
- **Obie dźwignie zwalniacza zamka są odsłonięte.** Płyty na wysokości
  szkieletu zaczynają się dopiero przed dźwigniami (X = 91). Między
  spustem a tunelem prawa połówka to tylko listwa 4,5 × 11 mm nad linią
  zamka: łączy blok przedni z tylnym dla wygody montażu. Sztywność daje
  lewa połówka z prętami, skręcona z prawą z przodu (zacisk) i z tyłu.
- **Śruby ryglujące mają otwory podłużne (±1,5 mm wzdłuż szyny)**: śruba
  sama trafia w rowek szyny, nawet jeśli położenie rowków jest trochę inne
  niż w modelu. Odrzut przenosi też opora za ogonem szkieletu.
- **Do rozbierania pistolet wykręcasz z chassis.** Okienek na zaczepy
  rozkładania domyślnie nie ma (`td_window`), bo osłabiały prawą połówkę.
- **Kolba** ma pióro, które wchodzi między połówki i jest ściśnięte 4
  śrubami M5. Długość kolby (spust–stopka) to domyślnie 340 mm.
- **4 pręty gwintowane M5** wklejone w pasy wzdłuż zamka (w lewej
  połówce długie, do przodu okna wyrzutowego; w prawej krótsze, kończą się
  przed obniżeniem). W PETG są **obowiązkowe**: pasy
  11 × 16 mm z samego tworzywa uginałyby się pod naciskiem policzka.
- **Szyna akcesoryjna** (Picatinny, 4 rowki) przykręcana od spodu, na
  chwyt przedni, ogranicznik dłoni albo latarkę.

| Zacisk na szynie (przekrój) | Zamek w pełnym odrzucie |
|---|---|
| ![](img/przekroj_zacisku.png) | ![](img/zamek_w_odrzucie.png) |

## Co zmieniłem po przymiarce szablonu v1.2 (v1.3)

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

## Co zmieniłem po przymiarce szablonu v1.1 (v1.2)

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

## Co zmieniłem pod PETG (v1.1)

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

## Pliki (`stl/`, ustawione do druku, nie obracaj)

| Plik | Co to | Na stole | PETG* |
|---|---|---|---|
| `sprawdzian_szyny.stl` | przedni blok zacisku (obie połówki) z otworami ryglującymi | 57 × 109 mm | 38 g** |
| `sprawdzian_profilu.stl` | płaski szablon prawego boku 1,2 mm | 217 × 231 mm (po przekątnej) | 10 g |
| `sprawdzian_profilu_lewy.stl` | płaski szablon lewego boku 1,2 mm | 217 × 231 mm (po przekątnej) | 12 g |
| `chassis_lewa.stl` | lewa połówka (gniazda łbów + podkładek) | 231 × 217 mm (po przekątnej) | 101 g |
| `chassis_prawa.stl` | prawa połówka (gniazda nakrętek, okno wyrzutowe) | 231 × 217 mm (po przekątnej) | 94 g |
| `kolba.stl` | kolba szkieletowa | 196 × 110 mm | 102 g |
| `szyna_akcesoryjna.stl` | szyna Picatinny pod blok przedni | 44 × 21 mm | 6 g |

\* Policzone w slicerze (PrusaSlicer, ustawienia jak niżej). Razem ok.
**365 g PETG**, czyli wystarczy jedna szpula 1 kg z dużym zapasem.
\*\* Sprawdzian szyny drukuj z 3 ścianami i 15% wypełnienia (ok. 2,3 h);
z ustawieniami chassis zużyłby 60 g i 4 h.

Połówki chassis mają 281 mm długości i leżą **po przekątnej stołu**, już
obrócone w pliku. Bambu Studio zachowa ten obrót, tylko wyśrodkuje część.

## Druk na Bambu Lab P2S w PETG

### Płyty

| Płyta | Co | Uwagi |
|---|---|---|
| 1 | `sprawdzian_profilu` + `sprawdzian_szyny` | **zawsze najpierw**; ok. 3 h |
| 1b | `sprawdzian_profilu_lewy` | 0,5 h |
| 2 | `chassis_lewa` | sama, po przekątnej |
| 3 | `chassis_prawa` | sama, po przekątnej |
| 4 | `kolba` + `szyna_akcesoryjna` | kolba: 4 ściany i 25% wypełnienia |

Na płycie 1 szablon profilu leży po przekątnej, a sprawdzian szyny zmieści
się w wolnym rogu (Arrange w Bambu Studio robi to sam). Oba szablony nie
zmieszczą się na jednym stole, stąd płyta 1b.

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

Przy 6 ścianach pasy obok zamka i bloki wychodzą prawie pełne, a to one
pracują. Większe wypełnienie dodaje głównie masę.

### Wskazówki do PETG

- **Wysusz filament** (65 °C, 6–8 h w suszarce lub w AMS 2 Pro / AMS HT,
  jeśli masz). Wilgotny PETG ciągnie nitki i ma słabsze połączenia warstw.
- Przed pierwszym wydrukiem przetrzyj płytę IPA. Nie dotykaj jej palcami.
- Po druku odczekaj, aż stół wystygnie, zanim zdejmiesz długie połówki.
  Wygięcie płyty na ciepło może je skrzywić.
- Kanały prętów nie potrzebują rozwiercania. Jeśli pręt nie wchodzi, przejedź
  kanał wiertłem 5,5 mm.
- Jeśli drukujesz inną wysokością warstwy niż 0,2 mm, ustaw parametr `layer`
  i wygeneruj STL ponownie. Mostki nad gniazdami są liczone na warstwę.

### Sprawdziłem w slicerze

Wszystkie pliki pocięte w PrusaSlicer 2.7 na stole 256 × 256 mm z
ustawieniami jak wyżej: mieszczą się, tną się bez błędów i bez ostrzeżeń
o wiszących fragmentach. Dokładny czas pokaże Bambu Studio. PrusaSlicer
z prędkościami zbliżonymi do P2S liczył ok. 5 h na każdą połówkę, 3,8 h
na kolbę i 3 h na sprawdziany, czyli łącznie ok. 17 h. Na P2S będzie
raczej krócej.

## Krok 1: zmierz pistolet (jeśli sprawdziany nie pasują)

**Rozładuj pistolet, wyjmij magazynek, sprawdź komorę.** Mierz suwmiarką i
wpisz wartości w OpenSCAD (Okno → Customizer, sekcje „ZMIERZ”).
Współrzędna X liczy się od tylnej płaszczyzny zamka w stronę lufy.

| Parametr | Domyślnie | Co zmierzyć |
|---|---|---|
| `slide_len` | 186 | długość zamka |
| `slide_w` | 29,5 | szerokość zamka w najszerszym miejscu |
| `slide_travel` | 55 | o ile zamek cofa się do tyłu (zmierz przy zamku odciągniętym do oporu) |
| `dc_overhang` | 1 | o ile zamek wystaje do przodu poza czoło szyny |
| `frame_w` | 31 | szerokość szkieletu tuż nad szyną |
| `ctrl_w` | 34,5 | największa szerokość pistoletu (po dźwigniach zwalniacza zamka) |
| `rail_drop` | 15,2 | od dolnej krawędzi zamka do dolnej płaszczyzny szyny |
| `rail_len` | 52 | długość szyny licząc od jej czoła |
| `slot_first` | 11 | od czoła szyny do środka pierwszego rowka |
| `lock_play` | 1,5 | luz otworów ryglujących wzdłuż szyny (na stronę) |
| `bt_over` | 17 | o ile ogon szkieletu (beavertail) wystaje za tył zamka |
| `win_x1` | 91 | X, od którego zaczynają się płyty (przed dźwigniami zwalniacza zamka) |
| `ej_x0` | 76 | tylna krawędź okna wyrzutowego − 3 |
| `ej_back` | 36 | o ile za oknem zaczyna się obniżenie prawej ścianki |
| `ej_top` | 6 | ile ścianki może zostać pod oknem wyrzutowym (dolna krawędź okna nad dolną krawędzią zamka, minus 3 mm) |
| `rplate` | false | prawa płyta usztywniająca (zasłania prawą dźwignię zwalniacza; `rplate_x0` = 30) |
| `td_window` | false | okienka na zaczepy rozkładania (`td_x0`…`td_z1`: 88, 106, −12, −1) |
| `trig_x` | 75 | X spustu (tylko do długości kolby) |

Pistolet ze zdjęć ma ok. 203 mm długości (zamek 186, ogon 17). Model używa teraz wymiarów zmierzonych, więc wersja
lufy nie ma znaczenia.

## Krok 2: sprawdziany (płyta 1)

**Pistolet rozładowany, magazynek wyjęty, komora sprawdzona.** Do
sprawdzianu szyny wystarczy wiertło albo gwóźdź 5 mm i linijka.

Wszystkie wymiary X liczysz **od tylnej ściany zamka** (zamek w przednim
położeniu) w stronę lufy, a wysokości **od linii styku zamka ze
szkieletem**.

### Sprawdzian szyny (`sprawdzian_szyny`)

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
śrub i obniżeniem pod wyrzut łusek. Przykładasz go do **prawego** boku
pistoletu. `sprawdzian_profilu_lewy` przykładasz tak samo do lewego boku
(odwrócony na drugą stronę). Na obu sprawdzasz przede wszystkim, czy
dźwignia zwalniacza zamka jest cała odkryta i czy ogon szkieletu mieści
się przed ścianą tylną.

![](img/sprawdzian_profilu_jak_czytac.png)

1. Połóż pistolet na lewym boku. Połóż szablon na prawym boku tak, żeby
   głęboki blok z otworami był pod wylotem lufy. Jeśli kształt wygląda
   odwrotnie, odwróć szablon na drugą stronę.
2. **Ustaw szablon:** przednia krawędź równo z czołem zamka, górny pas
   równolegle do linii styku zamka ze szkieletem. **Nie dosuwaj go do ogona
   szkieletu**: przy dobrych wymiarach między ogonem a ścianą tylną
   zostaje ok. 1,5 mm. Przyklej taśmą malarską.
3. Sprawdź punkty z rysunku. Gdzie się nie zgadza, zmierz na pistolecie i
   wpisz:

| Punkt | Warunek | Parametr do poprawy |
|---|---|---|
| 1 | w podłużnych otworach widać rowki 1 i 3 szyny | `slot_first` (dokładniej sprawdzisz sprawdzianem szyny) |
| 2 | uskok ok. 36 mm za tylną krawędzią okna wyrzutowego, dolna krawędź okna nad niską krawędzią | `ej_x0` = tylna krawędź okna − 3; `ej_top` = wysokość dolnej krawędzi okna − 3 |
| 3 | przód szablonu równo z czołem zamka i szkieletu | `slide_len`, `dc_overhang` |
| 4 | cała dźwignia zwalniacza (z obu stron) za tylną krawędzią płyty, z ok. 2 mm zapasu | `win_x1` = przód dźwigni + 2 |
| 5 | koniec ogona szkieletu ok. 1,5 mm przed ścianą tylną | `bt_over` = o ile ogon wystaje za tylną ścianę zamka |
| 6 | nad górną krawędzią pasa nie ma nic, co ma zostać odkryte | `z_top` (domyślnie 17,5) |

Jeśli po poprawkach coś się zmieniło, wygeneruj sprawdziany jeszcze raz
i dopiero gdy pasują, drukuj połówki.

```sh
# nowe sprawdziany i połówki po poprawkach (przykład)
openscad -o sprawdzian_szyny.stl   -D 'part="rail_gauge"'    -D rail_drop=15.6 -D slot_first=10.5 pdp_pcc_chassis.scad
openscad -o sprawdzian_profilu.stl -D 'part="profile_gauge"' -D rail_drop=15.6 -D slot_first=10.5 pdp_pcc_chassis.scad
openscad -o chassis_lewa.stl  -D 'part="chassis_L"' -D rail_drop=15.6 -D slot_first=10.5 pdp_pcc_chassis.scad
openscad -o chassis_prawa.stl -D 'part="chassis_R"' -D rail_drop=15.6 -D slot_first=10.5 pdp_pcc_chassis.scad
```

## Potrzebne elementy

| Ilość | Element | Do czego |
|---|---|---|
| 9 | śruba imbusowa **M5 × 50** (DIN 912 / ISO 4762), stal 8.8 lub nierdzewna A2 | skręcenie połówek: 2 ryglujące w rowkach szyny, 2 zacisku, 1 w podłodze tunelu, 4 kolby |
| 9 | **podkładka M5 DIN 125** (10 × 1 mm) | pod łby, w gniazdach lewej połówki |
| 9 | nakrętka **M5 samokontrująca** (nyloc, DIN 985) | w gniazdach prawej połówki |
| 2 | śruba imbusowa **M5 × 12** + zwykła nakrętka M5 | szyna akcesoryjna |
| 2 + 2 | **pręt gwintowany M5: 2 × 210 mm (lewa) i 2 × 125 mm (prawa)** (z pręta 1 m) | zbrojenie pasów |
| — | żywica epoksydowa dwuskładnikowa (np. 5-minutowa) | wklejenie prętów |
| — | guma samoprzylepna 1–2 mm | podkładka między ogonem szkieletu a oporą |

## Montaż

1. **Pręty:** wstrzyknij żywicę w cztery kanały od tyłu połówek i wkręć
   pręty do oporu (lewe kanały mają 213 mm, prawe 131 mm). Mają być
   zlicowane z tylną ścianą. Zostaw do pełnego utwardzenia.
2. **Szyna akcesoryjna:** włóż dwie nakrętki M5 w gniazda na płaszczyźnie
   podziału jednej z połówek (pod blokiem przednim).
3. **Rozładowany** pistolet połóż w lewej połówce, szyna w skosach.
   Przełóż śruby ryglujące przez podłużne otwory i rowki szyny, dosuń
   pistolet do tyłu (ogon szkieletu w stronę opory).
4. Nałóż prawą połówkę, włóż pióro kolby w gniazdo z tyłu i przełóż
   wszystkie śruby M5 × 50 z podkładkami (łby z lewej, nakrętki z prawej).
5. Dokręcaj **najpierw dwie śruby ryglujące i dwie śruby zacisku** na
   krzyż, potem podłogę tunelu i kolbę. **W PETG: 1–1,5 Nm**, czyli do
   wyraźnego oporu krótkim ramieniem klucza imbusowego plus ćwierć obrotu.
   Mocniej nie: PETG pod łbem zacznie się zgniatać. Pod szyną ma zostać
   widoczna szczelina między połówkami.
6. Przykręć szynę akcesoryjną od spodu śrubami M5 × 12.
7. Podklej oporę za ogonem szkieletu gumą tak, żeby lekko dotykała ogona.
8. **Po 24 godzinach dokręć śruby jeszcze raz.** PETG osiada pod
   naciskiem, nakrętki nyloc nie odkręcą się, ale docisk spada.

## Kontrola przed strzelaniem

Wszystko na **rozładowanej** broni:

- Zamek przesuwa się ręką na całej drodze **bez ocierania** o pasy, podłogę
  tunelu i nos chassis. Zatrzymuje się na zwalniaczu i wraca po zwolnieniu.
- Spust, zwalniacz zamka, zatrzask magazynka i zaczepy rozkładania
  działają, magazynek wypada swobodnie.
- Nic nie zasłania okna wyrzutowego ani miejsca za nim (sprawdź wyrzut
  nabojami szkolnymi: odciągnij zamek energicznie, łuska ma wylecieć w
  prawo bez dotykania chassis).
- Pistolet nie rusza się w chassis przy szarpaniu za kolbę.

Na strzelnicy zacznij od pojedynczych nabojów ładowanych po jednym, po
każdym strzale sprawdź śruby i wydruk. Po pierwszych 50 strzałach dokręć
śruby. Pęknięcie warstw gdziekolwiek przy zacisku lub gnieździe kolby
oznacza koniec używania tej części.

**Twarz trzymaj za blokiem tylnym.** Zamek cofa się 55 mm za pistolet, do
wnętrza tunelu, a jego górna część wystaje ponad ścianki.

**Temperatura:** PETG mięknie od ok. 70–80 °C. Nie zostawiaj złożonej broni
w nagrzanym aucie ani na słońcu za szybą.

## Weryfikacja modelu

Sprawdziłem skryptami (na makiecie pistoletu z tych samych parametrów):

- **Kolizje:** chassis i kolba nie przecinają się z makietą pistoletu ani
  przy zamku z przodu, ani w pełnym odrzucie. Pióro kolby nie przecina się
  z gniazdem.
- **Druk bez podpór:** jedyne powierzchnie skierowane w dół poza stołem to
  schodkowa fazka krawędzi (stopnie 0,3 mm), mostki nad gniazdami śrub
  (do 10,6 mm) i płaskie szczyty kanałów prętów (1,1 mm).
- **Ścianki:** najcieńsza ścianka wokół gniazd śrub ma 2,1 mm (1,0 mm tylko
  w fazce pierwszych warstw).
- **Stół i slicer:** wszystkie części mieszczą się na 256 × 256 mm i tną się
  bez ostrzeżeń (PrusaSlicer 2.7).
- Wszystkie STL są zamkniętymi bryłami.

Makieta jest uproszczona, więc ten test potwierdza spójność modelu z
parametrami, a nie dopasowanie do prawdziwego pistoletu. Od tego są
sprawdziany.

## Parametry (OpenSCAD → Okno → Customizer)

Poza wymiarami pistoletu z kroku 1:

| Parametr | Domyślnie | Opis |
|---|---|---|
| `part` | `assembly` | `assembly` / `chassis_L` / `chassis_R` / `stock` / `acc_rail` / `rail_gauge` / `profile_gauge` / `profile_gauge_L` |
| `slide_pos`, `explode` | 0, 0 | podgląd: położenie zamka, rozsunięcie części |
| `print_rot` | 45 | obrót połówek i szablonu na stole |
| `strip_t` | 11 | grubość pasów obok zamka (PA-CF: wystarczy 9) |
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

- Wymiary PDP są odczytane ze zdjęć, nie z suwmiarki (ok. ±1 mm).
- Pistolet jest przykręcony 9 śrubami, nie ma szybkiego zatrzasku. Do
  rozbierania pistoletu trzeba go wykręcić.
- Prawa połówka między spustem a tunelem to cienka listwa. Nie trzymaj
  broni za prawą połówkę rozkręconej; po skręceniu niesie ją lewa.
- Kolba jest stała, wąska (24 mm) i bez regulacji. Nie ma składania ani
  poduszki policzkowej.
- Nie ma górnej szyny ani rączki przeładowania. Tylne nacięcia zamka
  zasłaniają pasy; przeładowujesz za przednie.
- Tylna opora tylko dotyka ogona szkieletu przez gumę. Pistolet trzyma
  się w chassis na szynie.
- W PETG chassis jest wyraźnie bardziej elastyczne niż w PA-CF; przy
  mocnym docisku policzka pasy minimalnie się uginają (dlatego pręty).
- Wersja tylko na stół 256 mm.

## Prawo

Dołożenie kolby do pistoletu jest w różnych krajach różnie traktowane (w
USA taki zestaw to SBR podlegający rejestracji NFA, a pionowy chwyt
przedni na pistolecie to osobna kategoria). Sprawdź przepisy u siebie i
regulamin strzelnicy, zanim to złożysz.
