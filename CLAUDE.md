# Zasady dla Claude w tym repozytorium

## Pliki do druku zawsze na Dysk Google

Każdy nowy albo zmieniony plik do druku (STL, 3MF) od razu po wygenerowaniu
wrzucaj na Dysk Google Stanisława, bez pytania:

- folder **„Od Claude – do druku”** (id `1GbeeEEA1bTVvvwIYfmVa_WAtVdpEib2H`),
  podfolder „3D Printing”;
- narzędzie `mcp__Google_Drive__create_file`: `parentId` = id folderu,
  `contentMimeType` = `model/stl` (lub `model/3mf`),
  `disableConversionToGoogleType: true`, treść jako referencja
  `sha256:<hash>:<absolutna ścieżka>`;
- nazwa pliku: `<projekt>_<wariant>.stl`, np. `zaslepki_15mm_plyta_8szt.stl`;
  przy nowej wersji dopisz `_v2` itd., nie nadpisuj starych.

Dlaczego: Stanisław drukuje z firmowego MacBooka (bez swoich kont) przez
Bambu Studio na Bambu Lab P2S w trybie chmury. Folder jest udostępniony przez link (tylko do odczytu, bez logowania)
i Stanisław ma go w zakładkach na Macu, więc nie musi zapisywać plików na telefonie i przesyłać AirDropem.

W odpowiedzi podaj nazwy wrzuconych plików i link do folderu:
https://drive.google.com/drive/folders/1GbeeEEA1bTVvvwIYfmVa_WAtVdpEib2H

Folder jest dostępny dla każdego z linkiem: nie wrzucaj tam niczego
prywatnego (zdjęć mieszkania, dokumentów), tylko pliki do druku.

Pliki nadal commituj do repozytorium (folder projektu, podfolder `stl/`).
