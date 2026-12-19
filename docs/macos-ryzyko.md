# Ryzyka: macOS VM na Lenovo (nie-Apple)

Data: 2026-12-19. Status: **decyzja podjęta** — analiza zakończona,
ryzyko zaakceptowane przez użytkownika.

## Decyzje (19.12.2026, ~01:40)

- **Jedziemy z macOS VM** — świadome złamanie EULA Apple (bez konta
  Apple; ryzyko flagowania konta = zero).
- Wersja: **Sonoma 14** (najpewniejsza z unlockerem na Intel).
- Hypervisor: **VMware Workstation Pro** (bezpłatny — wymaga tylko
  darmowego konta Broadcom; nic nie kosztuje).
- Obrazy VM: **czekamy na SSD 2 TB (D:)** — nie zapychamy C:.
- **HVCI/Memory Integrity wyłączona** na czas używania VM (inaczej macOS
  nie wstanie); można włączyć z powrotem, gdy VM przestanie być używana.
- Runbook: [macos-realizacja.md](./macos-realizacja.md).

## 1. Ryzyko licencyjne (Apple)

**Stan prawny.** macOS Software License Agreement (sekcja 2) zezwala na
użycie macOS wyłącznie „on Apple-branded Systems". Kopie wirtualne
(sekcja 2B(iii)) — wyłącznie na komputerze Apple, który już działa pod
macOS, maksymalnie dwie, w celach dev/test/osobistych. Lenovo nie spełnia
żadnego z tych warunków, więc instalacja jest **złamaniem umowy
licencyjnej** (naruszenie kontraktu, nie przestępstwo).

**Konsekwencje praktyczne:**
- brak wsparcia Apple (nieoficjalny sprzęt),
- aktualizacje macOS mogą przestać działać na takiej VM (Apple nie
  testuje tego scenariusza),
- **użytkownik nie ma konta Apple (ustalenie z 19.12.2026)** — ryzyko
  flagowania Apple ID znika; instalacja i aktualizacje macOS nie wymagają
  konta (logowanie można pominąć). Bez konta nie zadziałają: App Store
  i Xcode z App Store; terminal, Homebrew i system działają normalnie,
- iMessage/FaceTime i tak nie działają na nieoficjalnym sprzęcie,
- użytkownik ponosi pełną odpowiedzialność; repo odnotowuje, że decyzja
  jest świadoma.

**Ocena: wpływ średni, prawdopodobieństwo konsekwencji prawnych dla osoby
prywatnej — niskie (Apple nie ściga pojedynczych użytkowników), ale
naruszanie umowy pozostaje faktem.** Użycie komercyjne podnosi ryzyko
i odpada.

## 2. Ryzyko techniczne

| # | Ryzyko | Prawdopodobieństwo | Wpływ | Mitygacja |
| --- | --- | --- | --- | --- |
| T1 | macOS VM nie wstanie przy włączonej HVCI (hypervisor Windows zajmuje VT-x) | wysokie | blokada całości | wyłączyć Memory Integrity + `bcdedit /set hypervisorlaunchtype off` + restart; odwracalne (włączyć z powrotem) |
| T2 | Wyłączenie HVCI obniża ochronę hosta (osłabia obronę przed atakami na sterowniki) | pewne (ochrona znika) | średni | włączyć z powrotem po eksperymentach; host to prywatny laptop, nie firmowy |
| T3 | Unlocker (Auto-Unlocker / DrDonk) to kod firm trzecich łatujący binaria VMware | niskie (znane projekty open source, szeroko używane) | średni | brać wyłącznie z oficjalnych repo GitHub, weryfikować gwiazdki/ostatnie wydanie; nigdy z losowych serwisów |
| T4 | Aktualizacja VMware może zepsuć patch unlockera | średnie | niski | pinować wersje VMware+unlocker, snapshot VM przed każdą zmianą |
| T5 | Aktualizacja systemowa macOS psuje VM | średnie | niski–średni | snapshot przed każdą aktualizacją; wyłączyć auto-update głównych wersji |
| T6 | Brak akceleracji GPU (bez Metal) — pulpit renderowany programowo, filmy/UI wolniejsze | pewne | niski | do dev/terminala wystarczy; nie traktować jako maszynę do multimediów |
| T7 | Dysk C: się zapycha (wolne ~150 GB): instalator ~13 GB + dysk VM thin ~80 GB + snapshoty rosną | średnie | średni | thin-provisioning, limit 80 GB, snapshoty na drugi dysk; docelowo przenieść na SSD 2 TB (D:) |
| T8 | Niewystarczająca RAM (16 GB): macOS 8 GB + host zostaje ~8 GB | pewne przy jednoczesnej pracy | niski | uruchamiać macOS VM samodzielnie, nie równolegle z Linux VM |
| T9 | Pobrany instalator pochodzi spoza Apple (zły mirror = złośliwy obraz) | niskie (przy dyscyplinie) | wysoki | pobierać wyłącznie przez gibMacOS prosto z serwerów Apple (swcdn.apple.com), weryfikować hash |

## 3. Czego NIE ruszamy (granice)

- BIOS/UEFI — VT-x jest już włączony; żadnych zmian firmware,
- partycji C: i innych dysków,
- głównego Apple ID / kont iCloud w VM,
- nic, czego nie da się cofnąć (odinstalować hypervisor, włączyć HVCI,
  usunąć VM i obrazy).

## 4. Wersje i narzędzia (do decyzji)

- **Wersja macOS**: Sonoma 14.7 (najbardziej sprawdzona z unlockerem na
  Intel) albo Tahoe 26 (ostatnia gałąź Intela, nowsza, mniejszy staż na
  nieoficjalnych setupach). Sequoia 15 pośrodku.
- **Hypervisor**: VMware Workstation Pro (najlepsze wsparcie macOS guest;
  oficjalnie macOS guest tylko na hoście Apple — unlocker zdejmuje blokadę).
  Wymaga pobrania instalatora z konta Broadcom (krok użytkownika).
  VirtualBox/QEMU — gorsze wsparcie macOS, ale bez konta Broadcom.

## 5. Podsumowanie ryzyka

Ryzyko **licencyjne**: złamanie EULA Apple — konsekwencje praktyczne
niskie dla prywatnego użytkownika, ale to świadoma decyzja.
Ryzyko **techniczne**: umiarkowane i w całości **odwracalne**; główne
koszty to chwilowe wyłączenie HVCI (ochrona hosta) i czas na
debugowanie przy aktualizacjach. Nic nie wgrywamy do BIOS, nic nie
jest nieodwracalne.
