# Rozkminy laboratorium VM

Luźne plany i pytania otwarte. Nic tu nie oznacza decyzji — decyzje są
w `docs/` i `decisions`-odpowiednikach (na razie: `zadania.md`).
Data startu: 2026-12-19.

## Na czym stoimy

- **Host**: Lenovo Legion 5 (i7-11800H, 16 GB, RTX 3060), Windows 11 Home,
  VT-x włączony, HVCI włączona. Dysk C: ~150 GB wolnego.
- **macOS VM**: decyzja świadoma — Sonoma 14, VMware+unlocker, obrazy na D:,
  HVCI off na czas używania. Runbook: `docs/macos-realizacja.md`.
- **Linux VM**: plan Ubuntu 26.04.1 LTS (4 vCPU / 8 GB / 256 GB thin na D:),
  ISO pobrane i zweryfikowane. Runbook: `docs/g04-realizacja.md`.
- **Blokada wspólna**: SSD 2 TB (D:) i instalator VMware (konto Broadcom).

## Linux VM — po co właściwie (rozkmina 19.12)

Ustalenia z rozmowy: cele **1 i 2, może też 3**:

1. **Self-host** — serwery i kontenery rodziny (backendy kopankos, bazy,
   usługi), docelowo może domowy serwer PB60 przejmie tę rolę.
2. **Development i eksperymenty** — buildy, narzędzia, próby technologii.
3. **Nauka / rozgrzebywanie** — Linux jako plac zabaw.

Konsekwencje dla planu (do dopracowania, na razie bez zmian w g03):

- Desktop (nie Server) nadal ma sens — maszyna do pracy, nie sam headless.
- Docker/Podman + `docker compose` od pierwszego dnia.
- Dysk thin 256 GB może być ciasny na self-host + dev razem — obserwować,
  przenieść usługi na PB60, gdy stanie serwer.
- Pytanie otwarte: jedna VM „laboratorium" czy rozdzielić (osobna VM pod
  usługi, osobna pod eksperymenty)? Przy 16 GB RAM jedna VM wygodniej.

## Telefon — Motorola G84 5G (rozkmina 19.12)

Nie POCO — rozkminy telefoniczne dotyczą **Motoroli G84 5G**, która jest
podłączona i widoczna w adb.

Zmierzono (adb, 19.12.2026):

| Właściwość | Wartość |
| --- | --- |
| Model | moto g84 5G (`bangkk`) |
| Android | 15 |
| SoC | Snapdragon 695 (platforma `holi`) |
| RAM | 12 GB |
| Dysk | 256 GB (zajęte 62 GB, wolne 167 GB) |
| adb | działa, urządzenie autoryzowane |

Pytania otwarte (do ustalenia z użytkownikiem):

- Co dokładnie ma na nim stanąć? (Termux/Linux? dostępy do VM? testy
  własnych appek? coś innego?)
- Rola: urządzenie testowe / plac zabaw / coś produkcyjnego?

## Następne kroki (bez dat, bez zobowiązań)

- [ ] SSD 2 TB → D: (brama dla obu VM).
- [ ] Instalator VMware z Broadcom → instalacja.
- [ ] macOS: runbook `docs/macos-realizacja.md`.
- [ ] Linux: runbook `docs/g04-realizacja.md`.
- [ ] G84: ustalić pomysł → własna sekcja niżej.
