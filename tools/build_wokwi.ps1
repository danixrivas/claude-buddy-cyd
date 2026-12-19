$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$pio = Join-Path $env:USERPROFILE '.platformio\penv\Scripts\platformio.exe'
$python = Join-Path $env:USERPROFILE '.platformio\penv\Scripts\python.exe'
$esptool = Join-Path $env:USERPROFILE '.platformio\packages\tool-esptoolpy\esptool.py'

Push-Location $project
try {
    & $pio run -e wokwi
    if ($LASTEXITCODE -ne 0) { throw 'Wokwi firmware build failed' }
    & $pio run -e wokwi -t buildfs
    if ($LASTEXITCODE -ne 0) { throw 'Wokwi filesystem build failed' }
    & $python $esptool --chip esp32 merge_bin -o .pio/build/wokwi/firmware.merged.bin `
        --flash_mode dio --flash_freq 40m --flash_size 4MB `
        0x1000 .pio/build/wokwi/bootloader.bin `
        0x8000 .pio/build/wokwi/partitions.bin `
        0x10000 .pio/build/wokwi/firmware.bin `
        0x2B0000 .pio/build/wokwi/littlefs.bin
    if ($LASTEXITCODE -ne 0) { throw 'Wokwi image merge failed' }
} finally {
    Pop-Location
}
