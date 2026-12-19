# G02 — plan macOS VM

> **Decyzja użytkownika (19.12.2026):** mimo licencji, budujemy macOS VM
> na tym Lenovo — świadoma decyzja użytkownika, bez konta Apple.
> Ustalenia: **Sonoma 14**, VMware Workstation Pro + unlocker, obrazy VM
> na D: (czekamy na SSD 2 TB), HVCI wyłączona na czas używania VM.
> Szczegóły: [macos-ryzyko.md](./macos-ryzyko.md),
> [macos-realizacja.md](./macos-realizacja.md). Poniższy werdykt licencyjny
> pozostaje w mocy jako dokumentacja ryzyka.

Data: 2026-12-19. Host: Lenovo 82JD, Windows 11 Home, i7-11800H, 16 GB RAM,
RTX 3060 Laptop. Dysk: 512 GB NVMe + założenie użytkownika o dodatkowym
SSD 2 TB.

## Werdykt

**Na tym komputerze nie stawiamy macOS.** Lenovo 82JD nie jest sprzętem
Apple. Licencja macOS pozwala używać systemu na komputerach Apple, a
wirtualizację macOS — na Macu, który już pracuje pod macOS.

Legalna ścieżka na dziś: Linux VM na tym hoście (G03) oraz osobny Mac
albo usługa macOS na sprzęcie Apple, jeśli macOS jest nadal potrzebny.

## Licencja (źródło)

Sprawdzone 2026-12-19 w umowach Apple:

- [macOS Tahoe 26](https://www.apple.com/legal/sla/docs/macOSTahoe.pdf) —
  nagłówek „For use on Apple-branded Systems”.
- [macOS 27](https://www.apple.com/legal/sla/docs/macOS27.pdf) — ten sam
  układ sekcji 2.

Sekcja 2: jedna kopia na jednym komputerze Apple. Sekcja 2B(iii), gdy
licencja pochodzi z Mac App Store albo automatycznego pobrania: do **dwóch**
dodatkowych kopii macOS w maszynach wirtualnych **na każdym komputerze
Apple, który już działa pod macOS**, i tylko w celach:

- tworzenia oprogramowania,
- testów w trakcie tworzenia oprogramowania,
- macOS Server,
- użytku osobistego, niekomercyjnego.

Te kopie nie służą do świadczenia usług typu service bureau ani
time-sharing. Ta sama sekcja nie pozwala wirtualizować na Macu systemów
iOS, iPadOS, watchOS i tvOS.

Umowa nie zawiera zgody na instalację macOS na komputerze innej marki,
także w maszynie wirtualnej.

## Sprzęt a wymagania macOS

Aktualny macOS (Tahoe 26 / gałąź 27) jest wydawany pod Apple silicon i
wspierane Maki. Ten host to Intel 11. generacji z iGPU Intela i NVIDIA.

| Oś | Ten host | Sensowny macOS |
| --- | --- | --- |
| Marka | Lenovo | Apple |
| CPU | i7-11800H, 8C/16T | Apple silicon (M-series) albo wspierany Intel Mac |
| RAM | 16 GB współdzielone z Windowsem | 16 GB na samym Macu to minimum wygodnej pracy; VM na Macu chce kolejnych 8 GB |
| GPU | RTX 3060 Laptop, bez passthrough | GPU Apple; przekazywanie NVIDIA do macOS nie jest tu planem |
| Dysk | +2 TB SSD pomaga obrazom, nie zmienia licencji | dysk Maca |

Dodatkowe 2 TB zdejmują problem miejsca na plik dysku. Nie zmieniają
licencji ani faktu, że 16 GB RAM ledwo starcza na hosta i jednego gościa.

## Narzędzia spoza umowy

Poniższe nazwy padają w briefie. Służą do odpalania macOS na sprzęcie
nie-Apple albo do obchodzenia ograniczeń hypervisora. **Nie rekomenduję
ich i nie podaję kroków instalacji, obrazów ani patchy.**

| Narzędzie | Co robi | Dlaczego odpada |
| --- | --- | --- |
| VMware unlocker | łata VMware, żeby przyjął gościa macOS na PC | poza umową Apple; psuje się przy aktualizacji Workstation |
| macOS-Simple-KVM | QEMU/KVM pod macOS na Linuksie | ten host to Windows, nie KVM; poza umową Apple |
| Docker-OSX | kontener z macOS | poza umową Apple; nieoficjalne obrazy |

Ryzyko, które zostaje przy każdej z tych dróg: naruszenie licencji, brak
wsparcia Apple, aktualizacje systemu które przestają wstawać, problemy z
Apple ID i iCloud, obrazy z nieoficjalnych źródeł. Obrazów macOS z takich
źródeł nie pobieram.

## Podejście zgodne z licencją

Kolejność, od najprostszej.

### 1. Osobny Mac (rekomendacja, gdy macOS jest potrzebny na stałe)

Mac mini z aktualnym Apple silicon. macOS działa natywnie, umowa jest
spełniona, 16 GB RAM laptopowego hosta zostaje dla Windowsa i Linuxa.
Wirtualizacja na tym Macu, jeśli w ogóle: najwyżej dwie kopie, w celach
z sekcji 2B(iii), hypervisorem dopuszczonym przez Apple
(Virtualization.framework, UTM, VMware Fusion na Macu).

Koszt sprzętu jest osobną decyzją zakupową. Tego dokumentu nie spinam
z cennikiem Apple — ceny zmieniają się w sklepie.

### 2. Mac, który już masz

Jeśli pojawi się komputer Apple z macOS:

1. Zostawić na nim zapas RAM (gość: 4 vCPU, 8 GB, dysk 128–256 GB).
2. Wziąć macOS z Aktualizacji oprogramowania albo Mac App Store, nie z
   nieoficjalnego IPSW.
3. Postawić najwyżej dwie maszyny, w celach z sekcji 2B(iii).
4. Snapshot po czystej instalacji, zanim dojdą narzędzia developerskie.

Na Windowsie tego planu się nie wykonuje.

### 3. macOS w chmurze na sprzęcie Apple

AWS EC2 Mac, MacStadium i podobne usługi wynajmują Maki. Licencja jest
po stronie dostawcy, który ma sprzęt Apple. Ma sens przy okazjonalnym
buildzie, nie przy codziennym pulpicie. Konto, region i stawka godzinowa
to osobna zgoda; sekretów (kluczy AWS) do repo nie zapisujemy.

### 4. Zrezygnować z macOS w tym laboratorium

Linux VM (G03) pokrywa serwery, kontenery, skrypty i większość developmentu.
macOS wraca do kolejki dopiero z własnym Makiem.

## Czego ten plan nie zawiera

- Pobrania IPSW / ISO macOS.
- Unlockera, OpenCore, konfiguracji QEMU pod macOS, Docker-OSX.
- Przydziału pliku dysku macOS na nowym SSD. Te 2 TB są pod Linuxa, ISO,
  snapshoty i zapas (G03). Miejsce da się później oddać obrazowi z Maca,
  gdy sprzęt będzie Apple.

## Kroki wymagające zgody

- [ZGODA] Zakup Maca albo konta z makiem w chmurze — jedyna droga do macOS,
  którą ten plan przewiduje.
- [ZGODA] Jakiekolwiek stawianie macOS na Lenovo. Tego kroku nie wykonam
  bez osobnej, wyraźnej decyzji, i nawet wtedy zostaje sprzeczność z umową
  Apple opisaną wyżej.

Do akceptacji G01–G03 wystarczy decyzja: **macOS na tym PC odpuszczamy**,
Linux idzie według G03.
