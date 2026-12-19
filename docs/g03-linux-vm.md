# G03 — plan Linux VM

> **Przegląd koordynatora (19.12.2026):** dokument przyjęty z jedną
> poprawką techniczną — w kroku „BIOS" niczego nie przełączać, jeśli
> Intel Virtualization Technology i VT-d są już Enabled (VT-x jest
> włączony — hypervisor Windows działa, bit WMI maskowany; zob.
> [host-check.md](./host-check.md)). ISO `ubuntu-26.04.1-desktop-amd64.iso`
> zweryfikowane na releases.ubuntu.com (2026-08-27). Plan przechodzi do
> realizacji jako G04.

Data: 2026-12-19. Hypervisor: VMware Workstation Pro (G01).
macOS na tym Lenovo: poza planem (G02). Na hoście zostaje jedna maszyna
linuksowa, z zapasem dysku pod drugą lekką VM później.

Założenie dyskowe od użytkownika: **dodatkowy SSD 2 TB**. Przyjmuję
1800 GB użytecznych i literę `D:` (po inicjalizacji może być inna).
Obrazy nie lądują na C: (wolne 150 GB) ani w repozytorium git.

## Dystrybucja

**Ubuntu 26.04.1 LTS** (Resolute Raccoon), obraz Desktop amd64.

Wyszło 23.04.2026, point release 26.04.1 — 27.08.2026. Standardowe
wsparcie bezpieczeństwa do maja 2031. ESM (Ubuntu Pro) przedłuża okno,
prywatnie da się włączyć darmowy Ubuntu Pro; do laboratorium bazowego
nie jest potrzebny.

Źródła, sprawdzone 2026-12-19:

- [lista wydań Ubuntu](https://ubuntu.com/project/docs/release-team/list-of-releases/)
- [release notes 26.04](https://documentation.ubuntu.com/release-notes/26.04/)
- [cykl wsparcia](https://ubuntu.com/about/release-cycle)

Brief zakładał 24.04 LTS. Zostawiam je jako alternatywę, nie jako domyślne:
24.04 jest nadal w zwykłym wsparciu do 2029 i ma sens, gdy konkretna
aplikacja nie działa na 26.04. Na grudzień 2026 nowym LTS jest 26.04.1.

### Alternatywy

| System | Za | Przeciw |
| --- | --- | --- |
| Ubuntu 26.04.1 LTS Desktop | aktualny LTS do 2031, `open-vm-tools` w repo, dużo poradników, pulpit gotowy od razu | cięższy od serwera o kilka GB RAM |
| Ubuntu 26.04.1 Server | mniej RAM, bliżej roli „maszyna pod demony” | pulpit dokładasz sam (`ubuntu-desktop` albo lżejszy) |
| Ubuntu 24.04 LTS | dojrzalszy ekosystem paczek firm trzecich, wsparcie do 2029 | starszy zestaw niż 26.04 |
| Debian 13 „trixie” (13.8 z 21.11.2026; pełne wsparcie do 2028-08-09, LTS do 2030-06-30) | stabilny, bez warstwy Canonical | instalator i zamknięte sterowniki wymagają więcej ręcznej pracy; [debian.org/releases](https://www.debian.org/releases/) |
| Fedora (aktualne wydanie, cykl ok. 6 miesięcy) | świeższe kompilatory i jądro | krótkie życie wydania, częstsze duże upgrade’y |
| Pop!_OS | wygodny instalator NVIDIA na bare metal | tu gość i tak nie dostaje RTX 3060; premia NVIDIA nic nie daje |

Pop!_OS odpadło, bo przekazania GPU na tym laptopie nie planujemy (G01).
Debian jest dobry, gdy zależy na „czystym” systemie bez snapów. Fedora,
gdy zależy na najnowszym toolchainie i akceptujesz wymianę wydania co rok.

Do tego laboratorium bierzemy Desktop, nie Server: cel to maszyna do
pracy, nie sam headless. Narzędzia VMware (`open-vm-tools` i
`open-vm-tools-desktop`) dają dopasowanie rozdzielczości i współdzielony
schowek.

## Przydziały

RAM jest wąskim gardłem (15,8 GB), dysk po dokupieniu SSD — nie.

| | Tylko Linux (zalecane) | Dwie VM naraz |
| --- | --- | --- |
| vCPU | 4 | 2–4 na każdą |
| RAM gościa | 8 GB | 4 GB na każdą |
| RAM hosta | ok. 8 GB | ok. 8 GB |
| Dysk wirtualny | 256 GB, thin | druga maszyna też thin, osobny plik |
| Ekran | 1920×1080, akceleracja 3D VMware | tak samo |
| Sieć | NAT | NAT; druga VM w tej samej sieci NAT widzi pierwszą przez VMware |

8 GB dla Ubuntu Desktop to wygodna codzienna praca (przeglądarka, edytor,
kontenery w granicy rozsądku). 4 GB starcza, gdy obie maszyny muszą żyć
jednocześnie — wtedy to mają być lekkie sesje, bez dwóch pulpitów z
kilkunastoma kartami.

Druga maszyna w tabeli to ewentualny drugi Linux, nie macOS. macOS przy
8 GB dla siebie zjadłby cały zapas hosta; i tak jest poza licencją (G02).

CPU: 4 z 8 rdzeni / 16 wątków. Powyżej 4 vCPU host (Windows, przeglądarka,
sam VMware) zaczyna się dławić na i7-11800H w laptopie.

Dysk wirtualny **thin**: plik rośnie wraz z danymi, sufit 256 GB.
System z pulpitem i zapasem na narzędzia mieści się w 40–80 GB; 256 GB
zostawia miejsce na obrazy kontenerów i buildy bez przebudowy dysku.

### Układ na nowym SSD (~1800 GB)

| Ścieżka | Budżet | Po co |
| --- | --- | --- |
| `D:\ISOs` | 100 GB | oficjalne ISO, poza repo |
| `D:\VMs\linux` | do 256 GB plik VMDK + trochę narzutu | dysk Ubuntu |
| `D:\VMs\linux-snapshots` | 400 GB | kilka snapshotów VMware; potrafią urosnąć do rozmiaru dysku |
| `D:\vm-share` | 50 GB | folder współdzielony host ↔ gość, bez sekretów |
| zapas | ok. 1000 GB | druga VM, eksport OVA, nowe ISO |

Nic z tego nie wchodzi do gita. `.gitignore` i tak odcina `*.iso` i
`*.vmdk`. Hasła gościa trzymasz w menedżerze haseł, nie w `docs/` ani w
`scripts/`.

## Plan krok po kroku

Kroki z `[ZGODA]` wykonuje użytkownik albo ja po osobnym „tak”.
Reszta to procedura na G04.

### 1. Dysk `[ZGODA]`

Podłączyć SSD. W Zarządzaniu dyskami: GPT, jeden wolumin NTFS, litera
`D:`, etykieta `VMDATA`. Bez ruszania partycji na C:.

Sprawdzenie w PowerShell:

```powershell
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
  Select-Object DeviceID,
    @{N='SizeGB';E={[math]::Round($_.Size/1GB,1)}},
    @{N='FreeGB';E={[math]::Round($_.FreeSpace/1GB,1)}}
```

Oczekiwane: C: bez zmian, D: ponad 1700 GB wolnego.

### 2. BIOS `[ZGODA]`

Restart do BIOS/UEFI Lenovo (na Legion / IdeaPad zwykle F2 albo
Novo). Intel Virtualization Technology: Enabled. VT-d: Enabled.
Bez wyłączania Secure Boot na tym etapie. Zapisać i wyjść.

Po starcie Windowsa VBS ma dalej działać. Nie wyłączamy izolacji pamięci,
dopóki Linux pod VMware nie pokaże, że jest za wolny.

### 3. VMware `[ZGODA]`

Konto na portalu Broadcom, najnowszy Workstation Pro dla Windows
(seria 26H2 albo nowsza, jeśli portal pokaże wyższą). Instalacja
domyślna. Przy pytaniu o Windows Hypervisor Platform / zgodność z
Hyper-V: **zostawić włączoną**. HVCI na tym hoście i tak trzyma
hypervisor Windows.

### 4. Katalogi (po zgodzie na dysk)

```powershell
New-Item -ItemType Directory -Force -Path @(
  'D:\ISOs',
  'D:\VMs\linux',
  'D:\VMs\linux-snapshots',
  'D:\vm-share'
)
```

### 5. ISO Ubuntu

Pobrać **desktop amd64** z [https://releases.ubuntu.com/26.04/](https://releases.ubuntu.com/26.04/)
albo ze strony [ubuntu.com/download/desktop](https://ubuntu.com/download/desktop).
Wziąć plik `ubuntu-26.04.1-desktop-amd64.iso` tylko jeśli ta nazwa jest
na stronie wydań; przy nowszym point release brać nazwę z katalogu.
Suma SHA256 z pliku `SHA256SUMS` obok ISO, nie z bloga.

```powershell
Get-FileHash -Algorithm SHA256 'D:\ISOs\ubuntu-26.04.1-desktop-amd64.iso'
```

Porównać z wierszem w `SHA256SUMS`. Zapis ISO wyłącznie na D:.

### 6. Maszyna w VMware

| Ustawienie | Wartość |
| --- | --- |
| Nazwa | `linux` |
| Typ gościa | Ubuntu 64-bit |
| Firmware | UEFI |
| Secure Boot | włączony |
| vCPU | 4, po 1 rdzeniu |
| RAM | 8192 MB |
| Dysk | NVMe albo SCSI, 256 GB, thin, plik w `D:\VMs\linux` |
| CD | ISO z `D:\ISOs` |
| Sieć | NAT |
| USB | włączone, kontroler USB 3 |
| Akceleracja 3D | włączona |
| Folder współdzielony | `D:\vm-share`, nazwa `vm-share`, nie montować automatycznie zanim w gościu są tools |

Lokalizację snapshotów ustawić na `D:\VMs\linux-snapshots`, jeśli kreator
to pokazuje; w przeciwnym razie przenieść katalog maszyny w całości pod
`D:\VMs\linux` (snapshoty wtedy jadą razem z VMX i nie dotykają C:).

### 7. Instalacja Ubuntu

1. Start VM z ISO.
2. Język i klawiatura: do wyboru; w laboratorium spójnie z hostem.
3. Instalacja normalna, pobieranie aktualizacji i sterowników firm trzecich
   włączone (gość i tak siedzi na wirtualnej karcie VMware; sterowniki
   „trzecie” głównie uzupełniają kodeki).
4. Dysk: cały wirtualny 256 GB, ext4, jedna partycja systemowa plus EFI.
   Bez LVM, chyba że sam chcesz snapshoty LVM obok snapshotów VMware
   (dwa poziomy snapshotów tylko mieszają).
5. Użytkownik i hasło — poza repo.
6. Po pierwszym pulpicie: poczekać na aktualizacje.

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y open-vm-tools open-vm-tools-desktop
sudo reboot
```

Po restarcie: rozdzielczość dopasowuje się do okna, schowek chodzi w obie
strony.

Współdzielony folder, gdy tools już są:

```bash
sudo mkdir -p /mnt/vm-share
sudo mount -t fuse.vmhgfs-fuse .host:/vm-share /mnt/vm-share -o allow_other
```

Wpis do `/etc/fstab` dokładamy dopiero, gdy ten mount przejdzie ręcznie.

### 8. Snapshot

Wyłączyć VM. W VMware: snapshot `clean-desktop` z opisem „świeży pulpit,
tools, upgrade”. Dalsze eksperymenty idą na kolejnych snapshotach, nie na
tym.

### 9. Sieć i dostęp z hosta

NAT wystarcza, żeby gość wyszedł w internet. Żeby z Windowsa wejść po SSH:

- w VMware dodać adapter Host-Only obok NAT, albo
- przekierowanie portu w NAT (22 → np. 2222 na localhost).

SSH:

```bash
sudo apt install -y openssh-server
```

Klucz hosta generujesz u siebie. Prywatnego klucza nie wrzucamy do repo
(`.gitignore` odcina `*.key` i `*.pem`).

## Sprawdzenie po G04

- `nproc` w gościu zwraca 4, `free -h` pokazuje ok. 8 GB.
- `lsblk` pokazuje dysk ~256 GB.
- Pliki VMDK leżą na D:, C: nie urósł o dziesiątki GB.
- Snapshot `clean-desktop` istnieje.
- `vmware-toolbox-cmd -v` albo działający resize okna potwierdza tools.
- Hasła nie występują w `docs/` ani `scripts/`.

## Skrypty (dopiero w G04)

Po akceptacji tego planu do `scripts/` mogą wejść cienkie wrappery
PowerShell: start i stop VM przez `vmrun`, bez haseł i bez ścieżek do
ISO wpisanych na sztywno inaczej niż `D:\VMs\linux`. Samej instalacji
hypervisora skrypt nie robi.

## Kroki wymagające zgody

- [ZGODA] Inicjalizacja nowego SSD.
- [ZGODA] Wejście w BIOS (VT-x / VT-d).
- [ZGODA] Instalacja VMware Workstation Pro.
- [ZGODA] Utworzenie i uruchomienie VM, pobranie ISO Ubuntu.
- [ZGODA] Wyłączenie izolacji pamięci — tylko gdy pomiar pokaże, że pulpit
  VM jest za wolny przy włączonym HVCI.
