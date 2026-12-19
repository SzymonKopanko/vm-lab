# g84.ps1 — narzędzia do Motoroli G84 5G
#
# Pomocnik do scrcpy i testów appek na G84. Wymaga adb (Android SDK
# platform-tools) i scrcpy (C:\tools\scrcpy\scrcpy-win64-v5.1).
#
#   .\g84.ps1 -Info                # podsumowanie telefonu (model, Android, RAM, dysk)
#   .\g84.ps1 -ListApps            # pakiety firm trzecich (w tym nasze appki)
#   .\g84.ps1 -Scrcpy              # mirror ekranu (okno sterowania)
#   .\g84.ps1 -Install .\app.apk   # instalacja APK (build własnej appki)
#   .\g84.ps1 -Launch pl.ecjo.app  # uruchomienie appki
#   .\g84.ps1 -Logcat              # logi appki (śledzenie błędów)
#
# Bez parametrów: pokazuje pomoc.

param(
    [switch]$Info,
    [switch]$ListApps,
    [switch]$Scrcpy,
    [string]$Install,
    [string]$Launch,
    [switch]$Logcat
)

$adb    = "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe"
$scrcpyExe = 'C:\tools\scrcpy\scrcpy-win64-v5.1\scrcpy.exe'

function Device() {
    & $adb get-state 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Error 'Brak podłączonego telefonu (adb devices).'
        exit 1
    }
}

if ($Info) {
    Device
    $model = (& $adb shell getprop ro.product.model).Trim()
    $manuf = (& $adb shell getprop ro.product.manufacturer).Trim()
    $android = (& $adb shell getprop ro.build.version.release).Trim()
    $sdk = (& $adb shell getprop ro.build.version.sdk).Trim()
    $platform = (& $adb shell getprop ro.board.platform).Trim()
    $ram = (& $adb shell "cat /proc/meminfo | head -1").Trim()
    $data = (& $adb shell "df -h /data | tail -1").Trim()
    Write-Output "Model: $manuf $model"
    Write-Output "Android: $android (SDK $sdk)"
    Write-Output "Platforma: $platform"
    Write-Output "RAM: $ram"
    Write-Output "Dane: $data"
    exit 0
}

if ($ListApps) {
    Device
    $our = @('pl.ecjo.app', 'pl.tatarat.kotlin', 'szymon.kop.training_journal_app',
             'szymon.kop.brain_training', 'szymon.kop.brain_training.kotlin')
    $apps = (& $adb shell pm list packages -3) | ForEach-Object { $_ -replace '^package:', '' }
    Write-Output '--- Nasze appki ---'
    $apps | Where-Object { $our -contains $_ } | ForEach-Object { Write-Output $_ }
    Write-Output '--- Wszystkie (third-party) ---'
    $apps | ForEach-Object { Write-Output $_ }
    exit 0
}

if ($Scrcpy) {
    Device
    if (-not (Test-Path $scrcpyExe)) {
        Write-Error "Brak scrcpy: $scrcpyExe"
        exit 1
    }
    & $scrcpyExe --no-audio --window-title 'G84 - scrcpy'
    exit $LASTEXITCODE
}

if ($Install) {
    Device
    & $adb install -r $Install
    exit $LASTEXITCODE
}

if ($Launch) {
    Device
    $activity = (& $adb shell cmd package resolve-activity --brief $Launch | Select-Object -Last 1).Trim()
    if (-not $activity) {
        Write-Error "Nie znaleziono activity dla: $Launch"
        exit 1
    }
    & $adb shell am start -n $activity
    exit $LASTEXITCODE
}

if ($Logcat) {
    Device
    & $adb logcat --pid (& $adb shell pidof -s pl.ecjo.app 2>$null)
    exit $LASTEXITCODE
}

Write-Output @'
g84.ps1 - Motorola G84 5G: scrcpy i testy appek
  -Info       podsumowanie telefonu
  -ListApps   pakiety firm trzecich
  -Scrcpy     mirror ekranu
  -Install N  instalacja APK (sciezka do .apk)
  -Launch P   uruchomienie appki (pakiet, np. pl.ecjo.app)
  -Logcat     logi Ecjo
'@
