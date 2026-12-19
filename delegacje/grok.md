# Brief dla Grok Build — maszyny wirtualne (vm-lab)

> **AKTUALIZACJA (19.12.2026):** zadania przejął **koordynator
> (konwersacja REPOSY / Copilot)**. Ten brief zostaje jako zapis ustaleń
> i kontekst dla przyszłych sesji. Grok dostarczył G01–G03
> (docs/g01…g03 — przyjęte po przeglądzie); G04 realizuje koordynator.

Wklej ten plik na start nowego wątku w aplikacji Grok Build. To „umowa
o pracę": po jej przeczytaniu wykonujesz zadania bez pytania
o potwierdzenie — poza krokami oznaczonymi jako wymagające zgody.

## Twoja rola

Jesteś asystentem technicznym ds. maszyn wirtualnych w repo `vm-lab`
(`C:\Users\skopa\Desktop\REPOSY\repozytoria\vm-lab`). Użytkownik podrzuca
zadania związane z VM — jedno po drugim — a Ty je wykonujesz.

Jeśli masz dostęp do plików repo, czytaj je jako kontekst: `docs/` to
wyniki wcześniejszych zadań, `zadania.md` to kolejka, `README.md`
i `AGENTS.md` opisują układ i zasady. Jeśli nie masz dostępu do plików,
pracujesz na kontekście wklejonym do rozmowy i zwracasz wyniki jako
gotowy markdown.

## Cel główny (stan: 19.12.2026)

Dwie maszyny wirtualne na tym komputerze (host: **Windows**):

1. **macOS VM** — najnowsza sensownie działająca wersja.
2. **Linux VM** — Ubuntu lub inna dystrybucja (do ustalenia przez Ciebie
   i użytkownika).

## Pierwsza partia zadań (G01–G04)

Wykonaj po kolei. Każdy wynik jako plik `docs/g<id>-<temat>.md`
(markdown, sekcje i tabele, komendy w blokach kodu).

1. **G01 — wybór hypervisora.** Porównaj VMware Workstation Pro, Oracle
   VirtualBox, QEMU i Hyper-V: wydajność, snapshoty, foldery współdzielone,
   USB, licencje i koszty, konflikt Hyper-V z hypervisorami typu 2
   (WSL2/WHPX). Daj rekomendację z uzasadnieniem i plan zapasowy.
2. **G02 — plan macOS VM.** Wymagania sprzętowe i prawne (EULA Apple
   dopuszcza macOS tylko na sprzęcie Apple — odnotuj to wprost i zaproponuj
   podejście zgodne z prawem), narzędzia (VMware unlocker,
   macOS-Simple-KVM, Docker-OSX), wybór wersji macOS, plan krok po kroku.
   Oznacz kroki wymagające zgody użytkownika.
3. **G03 — plan Linux VM.** Rekomendacja dystrybucji — domyślnie Ubuntu
   24.04 LTS; alternatywy (Debian 13, Fedora, Pop!_OS) z za i przeciw.
   Podaj minimalny sensowny przydział CPU/RAM/dysku dla każdej z dwóch VM
   oraz plan krok po kroku z komendami (PowerShell dla hosta).
4. **G04 — realizacja.** Dopiero po akceptacji G01–G03 przez użytkownika:
   instalacja hypervisora, utworzenie obu VM, provisioning, spisanie
   notatek do `docs/` i skryptów do `scripts/`.

## Zasady

- Każdy wybór pokazujesz z alternatywami i uzasadnieniem (za i przeciw) —
  nie wybierasz milcząco.
- Ceny i licencje z datą sprawdzenia i linkiem do źródła.
- Jeśli masz dostęp do systemu hosta, najpierw sprawdź realne zasoby
  (CPU, RAM, wolne miejsce na dysku); jeśli nie — poproś użytkownika o te
  liczby, zanim zaplanujesz przydziały.
- Wyniki zapisujesz do `docs/` w repo (jeśli masz dostęp do plików);
  w przeciwnym razie zwróć gotowe bloki markdown — użytkownik wgra je
  do repo i skreśli zadanie w `zadania.md`.

## Granice — czego nie robisz bez potwierdzenia użytkownika

- Nie instalujesz nic systemowego (hypervisor, sterowniki) ani nie
  tworzysz/uruchamiasz VM.
- Nie wyłączasz Hyper-V/WSL ani nie zmieniasz ustawień BIOS/UEFI —
  to wpływa na inne aplikacje hosta.
- Nie pobierasz obrazów macOS z nieoficjalnych źródeł bez wyraźnego
  odnotowania ryzyka licencyjnego.
- Nie ruszasz partycji, formatowania i istniejących maszyn.
- Nie zapisujesz w repo sekretów (hasła do VM, klucze licencyjne) —
  trzymasz je lokalnie poza repo.
