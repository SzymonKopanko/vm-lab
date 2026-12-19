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

### Opcje na G84 — rozkmina 19.12 (użytkownik: „pokaż opcje")

| Opcja | Sensowność na G84 | Uwagi |
| --- | --- | --- |
| Termux / Linux na telefonie | wysoka — 12 GB RAM, SD695 wystarcza na terminal, pakiety, ssh | brać z F-Droid (wersja z Play jest porzucona); Android 15 ogranicza procesy w tle; bez roota |
| Dostęp do VM z telefonu | wysoka jako uzupełnienie | SSH/VNC z telefonu do maszyn na laptopie (Tailscale dla poza-domu) — sensowne, gdy VM staną |
| Urządzenie testowe własnych appek | wysoka, naturalna | Ecjo/todo/dziennik są androidowe; adb już działa; ryzyko ~zero |
| Custom ROM (LineageOS?) | niska-średnia | unlock bootloadera = reset telefonu, strata gwarancji; na telefonie codziennym odradzam; wsparcie dla G84 do sprawdzenia |
| Lokalny LLM w kieszeni (llama.cpp w Termux, modele 1–3B) | eksperyment | SD695 mieli wolno, ale 12 GB RAM wystarczy na małe modele — spójne z wątkiem lokalnych LLM (imager/serwer) |
| scrcpy — sterowanie telefonem z PC | przydatne od zaraz | działa przez adb, zero instalacji na telefonie; bonus przy testach appek |

Na start najmniejszego oporu: **scrcpy** (nic nie instalujemy na telefonie)
+ **testy appek przez adb** jako naturalna rola. Termux i LLM — gdy przyjdzie
ochota. Custom ROM — tylko jeśli G84 przestanie być telefonem codziennym.

### G84 — wykonano 19.12 (scrcpy + testy appek)

- **scrcpy 5.1** zainstalowany (portable): `C:\tools\scrcpy\scrcpy-win64-v5.1`
  (zip z oficjalnego GitHub release, SHA256 zweryfikowany vs SHA256SUMS.txt).
- **Test na żywo:** mirror działa — renderer direct3d11/d3d11va, tekstura
  864×1920, sterowanie z okna PC. Jednorazowy przejściowy błąd encodera
  (scrcpy sam narzucił ograniczenia i płynął dalej) — do obserwacji.
- **Nasze appki na G84** (pomiar pm list packages):
  - `pl.ecjo.app` — Ecjo
  - `pl.tatarat.kotlin` — TATARAT
  - `szymon.kop.training_journal_app` — dziennik treningowy
  - `szymon.kop.brain_training` + `szymon.kop.brain_training.kotlin` — trening mózgu (dwie wersje?)
  - `com.tuya.smart` — smart home (Tuya)
  - brak: todo, Balanzd, gAIde (ten to plan), ideacheck/dropshipping (web)
- **Skrypt:** `scripts/g84.ps1` — `-Info`, `-ListApps`, `-Scrcpy`,
  `-Install <apk>`, `-Launch <pakiet>`, `-Logcat`.

### Testy appek — pomysły na dalej (niezrobione)

- [ ] Sprawdzić, czy `szymon.kop.brain_training` i `.kotlin` to celowo dwie
      appki (stara + port?) — czy jedna do odinstalowania.
- [ ] Instalacja świeżych buildów (todo, Balanzd-web?) przez `g84.ps1 -Install`.
- [ ] logcat na żywo przy reprodukcji błędu w Ecjo/TATARAT (scrcpy + -Logcat).
- [ ] scrcpy przez Wi-Fi (adb tcpip) — bez kabla.

## Następne kroki (bez dat, bez zobowiązań)

- [ ] SSD 2 TB → D: (brama dla obu VM).
- [ ] Instalator VMware z Broadcom → instalacja.
- [ ] macOS: runbook `docs/macos-realizacja.md`.
- [ ] Linux: runbook `docs/g04-realizacja.md`.
- [ ] G84: ustalić pomysł → własna sekcja niżej.
