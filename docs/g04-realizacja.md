# G04 — realizacja Linux VM (runbook koordynatora)

Status: **w toku** — czeka na kroki użytkownika (brama poniżej).
Plan źródłowy: [g03-linux-vm.md](./g03-linux-vm.md).

## Brama — kroki tylko dla użytkownika

- [ ] **SSD 2 TB** podłączony; w Zarządzaniu dyskami GPT + NTFS, litera
      `D:`, etykieta `VMDATA`. Bez ruszania partycji C:.
- [ ] **VMware Workstation Pro** zainstalowany: konto Broadcom →
      [Desktop Hypervisor](https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware+Workstation+Pro)
      → najnowsze wydanie dla Windows → instalacja z uprawnieniami
      administratora (moja sesja nie ma admina, więc instaluje użytkownik).
- [ ] **Kontrola BIOS** (przy okazji restartu): F2 → Configuration →
      Intel Virtualization Technology = Enabled, VT-d = Enabled.
      Najpewniej już są Enabled (hypervisor Windows działa) — tylko
      potwierdzić, nic nie przełączać bez potrzeby.

## Krok 1 — katalogi na D:

```powershell
New-Item -ItemType Directory -Force -Path 'D:\ISOs','D:\VMs\linux','D:\VMs\linux-snapshots','D:\vm-share'
```

## Krok 2 — ISO Ubuntu (jeśli nie ma go jeszcze w Downloads)

```powershell
curl.exe -L -o D:\ISOs\ubuntu-26.04.1-desktop-amd64.iso https://releases.ubuntu.com/26.04.1/ubuntu-26.04.1-desktop-amd64.iso
curl.exe -L -o D:\ISOs\SHA256SUMS https://releases.ubuntu.com/26.04.1/SHA256SUMS
Get-FileHash -Algorithm SHA256 D:\ISOs\ubuntu-26.04.1-desktop-amd64.iso
Select-String 'ubuntu-26.04.1-desktop-amd64.iso' D:\ISOs\SHA256SUMS
```

Hashy muszą się zgadzać (6,0 GB, z releases.ubuntu.com — nie z lusterek).

## Krok 3 — maszyna `linux` w VMware

Ustawienia dokładnie według G03:

| Ustawienie | Wartość |
| --- | --- |
| Typ gościa | Ubuntu 64-bit |
| Firmware | UEFI, Secure Boot włączony |
| vCPU | 4 (po 1 rdzeniu) |
| RAM | 8192 MB |
| Dysk | 256 GB, thin (growable), plik w `D:\VMs\linux` |
| CD | ISO z `D:\ISOs` |
| Sieć | NAT (+ później Host-Only lub przekierowanie 22→2222) |
| Akceleracja 3D | włączona |
| Folder współdzielony | `D:\vm-share` jako `vm-share` |
| Snapshoty | katalog `D:\VMs\linux-snapshots` |

## Krok 4 — instalacja Ubuntu

1. Start VM z ISO; instalacja normalna z aktualizacjami.
2. Dysk: cały 256 GB, ext4 + EFI, bez LVM.
3. Użytkownik/hasło — poza repo.

## Krok 5 — po instalacji

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y open-vm-tools open-vm-tools-desktop openssh-server
sudo reboot
```

- Snapshot `clean-desktop` (VM wyłączona) z opisem „świeży pulpit, tools,
  upgrade".
- Folder współdzielony: `sudo mkdir -p /mnt/vm-share` +
  `sudo mount -t fuse.vmhgfs-fuse .host:/vm-share /mnt/vm-share -o allow_other`
  (wpis do fstab dopiero po udanym ręcznym montażu).

## Krok 6 — weryfikacja

- `nproc` → 4; `free -h` → ~8 GB; `lsblk` → ~256 GB.
- Pliki VMDK na D:; C: nie urósł o dziesiątki GB.
- Snapshot `clean-desktop` istnieje; `vmware-toolbox-cmd -v` działa.
- SSH z hosta: `ssh localhost -p 2222` po przekierowaniu NAT.
- Brak haseł w `docs/` i `scripts/`.

## Po zakończeniu

- `scripts/vm-control.ps1` — wrapper start/stop przez `vmrun`
  (ścieżki jako parametry, bez haseł).
- Wpis w `README.md` z opisem stanu laboratorium.

## Dziennik

- 2026-12-19 — ISO `ubuntu-26.04.1-desktop-amd64.iso` (6,04 GB) pobrane
  do `%USERPROFILE%\Downloads` i **zweryfikowane**: SHA256
  `601e30fbf5d97759367c632e2c33630665039b7e2158fd068403da3ccf1bda1f`
  = wpis w oficjalnym `SHA256SUMS` (releases.ubuntu.com). Po podłączeniu
  SSD przenieść do `D:\ISOs`. Czeka na bramę (SSD, VMware, kontrola BIOS).
