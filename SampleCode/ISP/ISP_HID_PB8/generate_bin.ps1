# Generate binary file from ELF using fromelf
# This script should be run after building the project

$AXF_FILE = "KEIL\out\ISP_HID\ISP_HID\ISP_HID.axf"
$BIN_FILE = "KEIL\out\ISP_HID\ISP_HID\ISP_HID.bin"
$FROMELF = "c:\Users\Wright\.vcpkg\artifacts\2139c4c6\compilers.arm.armclang\6.24.0\bin\fromelf.exe"

if (-not (Test-Path $AXF_FILE)) {
    Write-Host "Error: AXF file not found: $AXF_FILE"
    exit 1
}

Write-Host "Generating binary file from $AXF_FILE..."
& $FROMELF --bin $AXF_FILE --output=$BIN_FILE

if ($LASTEXITCODE -eq 0) {
    $size = (Get-Item $BIN_FILE).Length
    Write-Host "Successfully generated: $BIN_FILE ($size bytes)"
}
else {
    Write-Host "Error: Failed to generate binary file"
    exit 1
}
