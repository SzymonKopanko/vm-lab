# Host — stan faktyczny (19.12.2026)

| Element | Wartość |
| --- | --- |
| Laptop | Lenovo Legion 5 15ITH6H (model 82JD) |
| CPU | Intel Core i7-11800H, 8 rdzeni / 16 wątków (Tiger Lake H) |
| RAM | 16 GB (2×8, SO-DIMM) |
| GPU | NVIDIA RTX 3060 Laptop + Intel UHD |
| System | **Windows 11 Home** 26H2 (build 26300) — nie Windows 10 |
| Dysk C: | 475 GB, **wolne ~159 GB** (jeden dysk) |
| VT-x w firmware | bit `VirtualizationFirmwareEnabled: False` jest **maskowany** przez działający hypervisor Windows (`HypervisorPresent: True`) — nie świadczy o BIOS; HVCI nie działa bez VT-x, więc VT-x jest włączony |
| SLAT/EPT | zgłasza `False` z tego samego powodu (maskowanie) |
| VBS / Memory Integrity | **WŁĄCZONE** (`VirtualizationBasedSecurityStatus: 2`) — do wyłączenia przed VMware |
| Hyper-V (funkcje) | wyłączone (pakiety Client-Disabled); `hypervisorlaunchtype` nieustawione |
| WSL | nieinstalowany |

## Wnioski

1. **VT-x jest w BIOS włączony** — działa hypervisor Windows (HVCI), co bez
   VT-x jest niemożliwe. Bit `VirtualizationFirmwareEnabled: False` to
   artefakt maskowania przez hypervisor. Przy okazji restartu wystarczy
   skontrolować w BIOS: Intel Virtualization Technology = Enabled,
   VT-d = Enabled. Nic nie trzeba przełączać, jeśli oba są Enabled.
2. **Memory Integrity (HVCI)** — zostaje włączona; uruchamia hypervisor
   Windows, przez który VMware/VirtualBox i tak działają. Wyłączamy
   dopiero, gdyby pulpit VM przymulał (obniża ochronę hosta — decyzja
   po pomiarze i za zgodą).
3. **Dysk** — ~150 GB wolnego na C: to za mało na obrazy VM i snapshoty.
   Obrazy idą na zapowiedziany SSD 2 TB (litera D:); dopóki go nie ma,
   nie tworzymy VM (można najwyżej pobrać ISO na D:).
4. **RAM 16 GB** — jedna VM: 4 vCPU / 8 GB RAM; dwie VM naraz tylko lekkie
   (po 4 GB). macOS: Sonoma 14 na VMware + unlocker, decyzja świadoma
   (ryzyka: [macos-ryzyko.md](./macos-ryzyko.md)).
