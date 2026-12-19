# macOS VM — runbook realizacji (Sonoma 14)

Status: **czeka na bramę**. Decyzje i ryzyka:
[macos-ryzyko.md](./macos-ryzyko.md). Bez konta Apple — instalacja nie
wymaga logowania.

## Brama — kroki użytkownika

1. **SSD 2 TB** → Zarządzanie dyskami: GPT + NTFS, litera `D:`, etykieta
   `VMDATA`. Obrazy VM i instalator nie wchodzą na C:.
2. **Konto Broadcom (darmowe, bez płatności)** →
   [support.broadcom.com](https://support.broadcom.com/) → rejestracja →
   [VMware Workstation Pro](https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware+Workstation+Pro)
   → najnowsze wydanie dla Windows → podać koordynatorowi ścieżkę do
   instalatora `.exe`.
3. **Restart z wyłączonym hypervisorem Windows** (raz, przy instalacji):
   - Memory Integrity: Windows Security → Device security → Core
     isolation → **off**,
   - `bcdedit /set hypervisorlaunchtype off` (admin),
   - restart.
   Bez tego macOS VM nie wstanie. Przywrócić można w każdej chwili
   (z powrotem włączona izolacja = macOS VM znów przestanie działać —
   zostaje wyłączona, dopóki VM jest używana).

## Krok 1 — instalacja VMware (admin)

```powershell
# po podaniu przez użytkownika ścieżki do instalatora:
Start-Process -Wait -FilePath '<instalator>.exe' -ArgumentList '/s /v"/qn EULAS_AGREED=1 AUTOSOFTWAREUPDATE=0 DATACOLLECTION=0"'
```

## Krok 2 — unlocker (tylko oficjalne repo)

1. [Auto-Unlocker (paolo-projects)](https://github.com/paolo-projects/auto-unlocker)
   — GUI/CLI, najnowsze wydanie.
   Alternatywa: [DrDonk/VMware-Unlocker](https://github.com/DrDonk/unlocker).
2. Sprawdzić w README unlockera wspieraną wersję VMware — **dopasować
   wersję Workstation do unlockera**, nie na odwrót.
3. Uruchomić patch (admin); VMware musi być zamknięty.

## Krok 3 — instalator macOS (prosto z serwerów Apple)

```powershell
git clone https://github.com/corpnewt/gibMacOS C:\tools\gibMacOS
cd C:\tools\gibMacOS
python gibMacOS.command -l          # lista dostępnych wersji
python gibMacOS.command -r -v 14.7  # pobiera InstallAssistant.pkg z Apple
```

- Wynikowy plik przenieść do `D:\ISOs\`.
- Weryfikacja hasha vs lista gibMacOS; nigdy nie brać obrazów macOS
  z nieoficjalnych mirrorów.
- Opcjonalnie konwersja do ISO (gibMacOS ma do tego komendę) — VMware
  potrafi też instalować bezpośrednio z `.pkg`/CDR.

## Krok 4 — maszyna `macos` w VMware

| Ustawienie | Wartość |
| --- | --- |
| Typ gościa | Apple macOS 14.x (widoczny dopiero po unlockerze) |
| Firmware | UEFI |
| vCPU | 4 (po 1 rdzeniu) |
| RAM | 8192 MB |
| Dysk | 80 GB thin (growable), plik w `D:\VMs\macos` |
| Grafika | bez akceleracji 3D (Metal i tak nie działa) |
| Sieć | NAT |
| Ekran | 1920×1080 |

## Krok 5 — instalacja i poinstalacja

1. Boot z instalatora; formatowanie dysku APFS przez Disk Utility.
2. **Pominąć logowanie Apple ID.**
3. Wyłączyć auto-update głównych wersji (Software Update → tylko
   automatyczne drobne).
4. Snapshot `clean-sonoma` (VM wyłączona) — zanim cokolwiek więcej.
5. Opcjonalnie: `xcode-select --install` (może wymagać Apple ID — bez
   niego zostaje Homebrew i terminal).

## Krok 6 — weryfikacja

- `system_profiler SPHardwareDataType` — 4 rdzenie / 8 GB w VM.
- Plik dysku na D:; C: nie urósł o dziesiątki GB.
- Snapshot `clean-sonoma` istnieje.
- Działa sieć (przeglądarka w VM), schowek w jedną stronę (VMware Tools
  przez unlocker — wg README unlockera).
- Brak haseł i kont w `docs/` i `scripts/`.

## Powrót (gdy macOS VM przestanie być używana)

- Memory Integrity z powrotem **on** + `bcdedit /set hypervisorlaunchtype
  auto` + restart → macOS VM odtąd nie wstanie, dopóki znów nie wyłączymy.

## Dziennik

- 2026-12-19 — decyzje: Sonoma 14, VMware+unlocker, D: na obrazy, HVCI
  off. Czeka na bramę (SSD, konto Broadcom).
