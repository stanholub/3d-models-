# Zaślepki do złączy mimośrodowych Ø15 mm

Zaślepki do okrągłych złączy mimośrodowych w meblach (typu IKEA lub
Minifix): łeb ze strzałkami i krzyżakiem, osadzony w otworze Ø15 mm w płycie.

| Spód (kołek) | Lico | Test pasowania (1, 2 i 3 kropki) |
|---|---|---|
| ![](img/zaslepka_spod.png) | ![](img/zaslepka_lico.png) | ![](img/test_pasowania.png) |

## Wymiary (zmierzone na zdjęciach z linijką)

| Co | Wymiar |
|---|---|
| Otwór w płycie | Ø ≈ 14,8 mm |
| Łeb mimośrodu | Ø ≈ 14 mm, ok. 1 mm pod powierzchnią |
| Gniazdo krzyżakowe | rozpiętość ≈ 5,9 mm, ramię ≈ 1,4 mm |

## Konstrukcja

- **Kołnierz Ø18 × 1,2 mm** z zaokrągloną krawędzią lica. Wystaje 1,6 mm
  poza otwór, więc zakrywa też poszarpaną krawędź płyty wiórowej.
- **Krzyżowy kołek** (5,6 × 1,3 mm, wysokość 3 mm, zwężany ze ściętym
  czubkiem) wciska się w krzyżak mimośrodu i trzyma zaślepkę na wcisk.
  Przekręć zaślepkę, aż trafisz w gniazdo, i dociśnij kciukiem.
- Zdjęcie: podważ krawędź kołnierza paznokciem lub płaskim śrubokrętem.

## Pliki (`stl/`, ustawione do druku)

| Plik | Na co |
|---|---|
| `test_pasowania.stl` | **wydrukuj najpierw:** 3 zaślepki z kołkiem w skali 0,94 / 1,00 / 1,06 (1, 2, 3 kropki na spodzie) |
| `zaslepka.stl` | jedna zaślepka (skala 1,00) |
| `plyta.stl` | 8 zaślepek na jednym stole |
| `na_tasme.stl` | płaski krążek bez kołka, na taśmę dwustronną |

Jeśli najlepiej pasuje zaślepka z 1 lub 3 kropkami, ustaw w pliku `.scad`
`skala = 0.94` albo `1.06` i wygeneruj `plyta` z potrzebną `ilosc`.

## Druk

- Licem (gładką stroną) **do stołu**, kołkiem do góry. Podpory wyłączone.
- Filament: **biały mat PLA lub PETG**. Na teksturowanej płycie PEI lico
  wyjdzie matowe i ziarniste, a na gładkiej (np. Cool Plate) gładkie i
  bliższe laminatowi.
- Warstwa 0,12–0,16 mm (cienki kołek wyjdzie dokładniej), 100% wypełnienia.
- Jedna zaślepka drukuje się kilka minut.

## Parametry (`zaslepka_mimosrod.scad`)

- `kolnierz_d`, `kolnierz_h`: wielkość i grubość widocznej części
- `skala`: korekta pasowania kołka
- `krzyz_h`: głębokość kołka (zmniejsz, jeśli zaślepka nie dosiada)
- `wpust_h`: opcjonalny krążek centrujący Ø14,3 mm pod kołnierzem, gdy łeb
  jest wyraźnie zagłębiony (np. `0.6`)
