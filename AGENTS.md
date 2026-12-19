# vm-lab — konwencje sesji

## Czym jest

Dokumentacja i skrypty maszyn wirtualnych na tym komputerze (host: Windows):
macOS VM i Linux VM. Zadania ogarniała aplikacja Grok Build według briefu
w [delegacje/grok.md](./delegacje/grok.md); **od 19.12.2026 prowadzi je
koordynator (konwersacja REPOSY)** — wyniki Groka G01–G03 są przyjęte po
przeglądzie. Repo markdown — bez CI.

## Układ

- `delegacje/` — briefy dla aplikacji AI (`grok.md`).
- `docs/` — wyniki zadań Groka (`g01-hypervisor.md`, …).
- `scripts/` — skrypty pomocnicze (provisioning, start/stop VM).
- `zadania.md` — kolejka zadań ze statusami.

## Zasady

- Zadania trafiają do `zadania.md` i są zlecane Grok Build; wyniki zapisuje
  się w `docs/` — nazwa pliku odpowiada id zadania (`g01-hypervisor.md`).
- `zadania.md` i `delegacje/` edytuje tylko koordynator (konwersacja REPOSY).
  Grok raportuje wyniki do `docs/`.
- Wynik Groka sprawdza koordynator, zanim trafi do repo.
- Bez sekretów w repo: hasła do VM, klucze licencyjne i obrazy dysków trzymaj
  lokalnie poza repozytorium (patrz `.gitignore`).
- Instalacje systemowe, zmiany ustawień BIOS/UEFI i wyłączanie Hyper-V/WSL
  wymagają zgody użytkownika.
- Obowiązują konwencje całego REPOSY: [../AGENTS.md](../AGENTS.md).
