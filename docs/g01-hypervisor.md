# G01 — wybór hypervisora

> **Przegląd koordynatora (19.12.2026):** dokument przyjęty. Pomiar własny
> potwierdza `HypervisorPresent: True` i sprzeczny bit WMI — analiza
> współistnienia z HVCI jest trafna. Rekomendacja VMware Workstation Pro
> podtrzymana. Zob. [host-check.md](./host-check.md).

Data sprawdzenia: 2026-12-19. Pomiary hosta z tego samego dnia.
Ceny i licencje: link do źródła przy każdej pozycji.

## Host (zmierzone)

| Parametr | Wartość |
| --- | --- |
| Model | Lenovo 82JD |
| System | Windows 11 Home 26H2, build 26300, 64-bit |
| CPU | Intel Core i7-11800H, 8 rdzeni / 16 wątków, 2,30 GHz |
| RAM | 15,8 GB (w chwili pomiaru wolne ok. 1,2 GB — maszyna była w użyciu) |
| GPU | NVIDIA GeForce RTX 3060 Laptop + Intel UHD Graphics |
| Dysk systemowy | Samsung MZALQ512HBLU, 475 GB, wolne 150 GB, NVMe |
| Dodatkowy dysk | założenie użytkownika: +2 TB SSD pod obrazy VM (jeszcze niepodłączony) |
| WSL | niezainstalowany |
| VMware / VirtualBox / QEMU | brak w zainstalowanych programach |
| Izolacja pamięci (HVCI) | włączona (`HypervisorEnforcedCodeIntegrity` = 1) |
| VBS | uruchomione (status 2, usługa: HVCI) |
| `systeminfo` | „A hypervisor has been detected” |
| `Win32_Processor.VirtualizationFirmwareEnabled` | `False` |

Odczyt firmware jest sprzeczny z działającym hypervisorem Windows. VBS i HVCI
nie wstają bez VT-x, więc bit w WMI bywa fałszywy, gdy hypervisor Windows już
zajął wirtualizację. Przed instalacją (G04) trzeba to potwierdzić w BIOS/UEFI
Lenovo: Intel Virtualization Technology oraz VT-d. Zmiana BIOS-u wymaga zgody.

Hyper-V jako rola (Menedżer Hyper-V) na tej edycji nie istnieje. Microsoft:
rola Hyper-V nie instaluje się na Windows 11 Home. Wymagane jest Pro,
Enterprise albo Education.
Źródło: [Install Hyper-V](https://learn.microsoft.com/en-us/windows-server/virtualization/hyper-v/get-started/install-hyper-v)
(sprawdzone 2026-12-19).

## Założenie dyskowe

Obrazy, ISO i snapshoty idą na nowy SSD (~2 TB marketingowo, przyjmuję
**1800 GB użytecznych**). Dysk C: zostaje pod system. 150 GB wolnego na C:
nie wystarcza na dwie maszyny i snapshoty.

## Porównanie

| Kryterium | VMware Workstation Pro | VirtualBox | QEMU | Hyper-V |
| --- | --- | --- | --- | --- |
| Na tym hoście | działa na Home | działa na Home | działa na Home | rola niedostępna na Home |
| Licencja | 0 zł, pełne Pro, bez klucza, użytek prywatny i komercyjny | baza GPLv3, 0 zł; Extension Pack: PUEL (prywatnie 0 zł) | GPL, 0 zł | w cenie Windows Pro/Enterprise/Education; na Home brak |
| Wsparcie producenta | brak ticketów bez starego kontraktu; forum | baza: społeczność; Enterprise: wsparcie Oracle | społeczność | Microsoft, przy edycji Pro |
| Wydajność na hoście z HVCI | dobra przy backendzie Windows Hypervisor Platform; niższa niż przy wyłączonym hypervisorze Windows | w 7.x umie współistnieć z Hyper-V; historycznie najsłabsza w tym układzie | przez WHPX działa; na Windows słabszy UX i więcej ręcznej roboty | natywna, ale wymaga zmiany edycji Windows |
| Snapshoty | wiele, w tym w trakcie pracy, menedżer w GUI | tak, GUI | ręcznie (`qemu-img`); bez wygodnego GUI | punkty kontrolne w Menedżerze |
| Foldery współdzielone | VMware Shared Folders (HGFS) + SMB | Guest Additions, współdzielone foldery | virtio-9p / virtiofs, na Windows kłopotliwe; praktycznie SMB | tryb rozszerzonej sesji, SMB |
| USB | USB 2 i 3 w bazie | USB 2/3 dopiero w Extension Pack (PUEL) | możliwe, konfiguracja ręczna | tak, po stronie Menedżera |
| 3D | SVGA, wystarcza na pulpit; bez CUDA | ograniczona akceleracja | słaba na Windows bez dodatkowego stosu | RemoteFX wycofane; GPU-PV na laptopie niepraktyczne |
| Konto do pobrania | konto Broadcom Support Portal | brak | brak | konto Microsoft przy upgrade do Pro |
| Konflikt z WSL2 / HVCI | od wersji z obsługą Hyper-V współistnieje; wyłączenie HVCI przyspiesza VM i osłabia ochronę hosta | j.w. | korzysta z WHPX, czyli z hypervisora Windows | sam jest tym hypervisorem |

### Licencje (2026-12-19)

- **VMware Workstation Pro.** Od listopada 2024, potwierdzone w FAQ jako stan
  od marca 2025: Fusion Pro i Workstation Pro są bezpłatne do użytku
  prywatnego, edukacyjnego i komercyjnego. Klucz nie jest potrzebny. Pełny
  zestaw funkcji (sieci, snapshoty, szyfrowanie, vTPM, Secure Boot). Brak
  wsparcia ticketowego Broadcom.
  Źródła: [Desktop Hypervisor FAQ](https://www.vmware.com/docs/desktop-hypervisor-faqs),
  [Using VMware Workstation Pro, aktualizacja 3.11.2026](https://techdocs.broadcom.com/us/en/vmware-cis/desktop-hypervisors/workstation-pro/26H1/using-vmware-workstation-pro.html).
  Wydanie 26H2 opisywane 17.12.2026 (Neowin) — przy instalacji brać najnowszy
  plik z portalu Broadcom, nie z lusterka.
- **VirtualBox.** Baza: GPLv3.
  [Licensing FAQ](https://www.virtualbox.org/wiki/Licensing_FAQ)
  (opis dla 7.1 i nowszych; strona z datą 12.09.2024).
  Extension Pack: [PUEL, wersja 12 z 22.07.2024](https://www.virtualbox.org/wiki/VirtualBox_PUEL)
  — 0 zł dla użytku osobistego i dydaktycznego, jedna maszyna-host, bez
  użytku firmowego. Licencja komercyjna Oracle VM VirtualBox Enterprise:
  50 USD za named user (minimum zamówienia 100) albo 1000 USD za socket.
  [Sklep Oracle](https://shop.oracle.com/apex/product?p1=OracleVMVirtualBoxEnterprise).
  Dla jednego prywatnego komputera Extension Pack mieści się w PUEL.
- **QEMU.** Wolne oprogramowanie (GPL). Koszt 0 zł.
- **Hyper-V.** Brak osobnej opłaty, gdy system to Windows Pro, Enterprise
  lub Education. Na Home rola jest niedostępna. Upgrade Home → Pro jest
  płatny w Microsoft Store; ceny ze sklepu na tym koncie nie sprawdzałem.

## Rekomendacja

**VMware Workstation Pro** na Windows 11 Home.

Uzasadnienie pod ten komputer:

1. Home odcina Menedżer Hyper-V. Upgrade do Pro byłby osobną, płatną zmianą
   systemu i i tak nie zdejmuje HVCI.
2. Workstation Pro jest bezpłatne i ma snapshoty, USB oraz foldery
   współdzielone bez dokładania Extension Packa.
3. Aktualne wydania współistnieją z hypervisorem Windows, którego ten host
   już używa (VBS / izolacja pamięci). Wyłączanie HVCI zostawiamy jako krok
   opcjonalny, po zgodzie, gdyby pulpit VM był za wolny.
4. Jeden produkt ogarnia Linuxa. Osobnego stosu pod macOS na tym Lenovo
   nie stawiam — patrz G02.

### Plan zapasowy

**VirtualBox** (baza GPLv3), gdyby portal Broadcom albo instalator VMware
nie przeszedł. Do USB 3 dokładamy Extension Pack na PUEL i zostajemy przy
użytku osobistym. QEMU zostaje narzędziem do obrazów (`qemu-img`) i gości,
których VMware nie bierze, a nie codziennym hypervisorem pulpitu.

Hyper-V wraca do rozmowy tylko razem z upgrade’em do Windows 11 Pro.
To osobna zgoda i osobny koszt.

## Wydajność i współistnienie z HVCI

Izolacja pamięci jest włączona, więc hypervisor Windows jest w pamięci przy
każdym starcie. VMware i VirtualBox 7 odpalają wtedy maszyny przez Windows
Hypervisor Platform. Działa. Koszt to niższy pułap CPU/IO niż przy samym
VT-x oddanym hypervisorowi typu 2.

Kolejność, której się trzymamy:

1. Zostawić HVCI włączone i zmierzyć Linuxa pod VMware.
2. Dopiero gdy pulpit VM wyraźnie przymula — rozważyć wyłączenie izolacji
   pamięci albo `hypervisorlaunchtype`. To obniża ochronę hosta (HVCI) i
   wymaga zgody. WSL-a na tym komputerze nie ma, więc konflikt z WSL2 dziś
   nie występuje; pojawi się, jeśli kiedyś doinstalujesz WSL2.

Przepuszczanie RTX 3060 do gościa na laptopie (GPU passthrough) odrzucam:
układ iGPU+dGPU, brak swobodnych grup IOMMU i host, który sam potrzebuje
NVIDIA. W gościu zostaje akceleracja 2D/3D hypervisora, bez CUDA.

## Przydział, który hypervisor ma udźwignąć

Szczegóły w G03. Skrót pod ograniczenie 16 GB RAM:

| Scenariusz | Host | Gość |
| --- | --- | --- |
| Jedna VM (zalecane) | ok. 8 GB RAM, reszta wątków | 4 vCPU, 8 GB RAM |
| Dwie VM naraz | ok. 8 GB RAM | po 4 GB i 2–4 vCPU; tylko lekkie systemy |

16 GB nie uciągnie jednocześnie Windowsa, aktualnego macOS i Ubuntu.
Dysk 2 TB uciągnie obrazy i snapshoty bez ścisku.

## Kroki wymagające zgody (nie wchodzą w G01)

- [ZGODA] Wejście w BIOS/UEFI i sprawdzenie VT-x / VT-d.
- [ZGODA] Instalacja VMware Workstation Pro (albo VirtualBoxa).
- [ZGODA] Ewentualne wyłączenie izolacji pamięci.
- [ZGODA] Upgrade Windows Home → Pro, gdyby Hyper-V miał wrócić do stołu.
- [ZGODA] Podłączenie i inicjalizacja nowego SSD 2 TB (partycja, litera).

Żadnego z tych kroków ten dokument nie wykonuje.
