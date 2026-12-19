# Kolejka zadań (Grok Build)

Zadania dotyczące maszyn wirtualnych były zlecane aplikacji Grok Build —
brief w [delegacje/grok.md](./delegacje/grok.md). **Od 19.12.2026 zadania
przejął koordynator (konwersacja REPOSY)**; brief zostaje jako zapis
ustaleń. Wyniki Groka (G01–G03) przeszły przegląd koordynatora i są
przyjęte — notatki przeglądu na początku każdego dokumentu w `docs/`.

Statusy: `do zlecenia` → `zlecone` → `zrobione` | `odrzucone` | `przejęte`.

| Id  | Zadanie | Status | Wynik |
| --- | --- | --- | --- |
| G01 | Wybór hypervisora — porównanie i rekomendacja | zrobione | [docs/g01-hypervisor.md](./docs/g01-hypervisor.md) |
| G02 | Plan macOS VM — werdykt: odpuszczamy na Lenovo (licencja Apple) | zrobione | [docs/g02-macos-vm.md](./docs/g02-macos-vm.md) |
| G03 | Plan Linux VM — Ubuntu 26.04.1 LTS, 4 vCPU / 8 GB / 256 GB thin na D: | zrobione | [docs/g03-linux-vm.md](./docs/g03-linux-vm.md) |
| G04 | Realizacja Linux VM — koordynator; czeka na: SSD 2 TB (D:), instalację VMware (konto Broadcom + admin), kontrolę BIOS | przejęte | [docs/host-check.md](./docs/host-check.md) |
| M01 | Ryzyka macOS VM — analiza i decyzja użytkownika (EULA świadomie, Sonoma 14, VMware+unlocker, HVCI off, obrazy na D:) | zrobione | [docs/macos-ryzyko.md](./docs/macos-ryzyko.md) |
| M02 | Realizacja macOS VM — koordynator; czeka na: SSD 2 TB (D:), instalator VMware z konta Broadcom, restart z HVCI off | przejęte | [docs/macos-realizacja.md](./docs/macos-realizacja.md) |
