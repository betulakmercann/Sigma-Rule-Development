# Benign simulation script to validate AppData process execution detection.
# Copies a built-in Windows binary into $env:TEMP, executes it once, and cleans up.

$TestBinary = "$env:TEMP\test_malware.exe"

Copy-Item -Path "C:\Windows\System32\whoami.exe" -Destination $TestBinary -Force
& $TestBinary

if (Test-Path -Path $TestBinary) {
    Remove-Item -Path $TestBinary -Force -ErrorAction SilentlyContinue
}
