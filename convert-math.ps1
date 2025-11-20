param(
    [string[]]$files
)

$calabash = "calabash\calabash.bat"
$pipeline = "calabash/extensions/transpect/mathtype-extension/xpl/bin2tex.xpl"

foreach ($file in $files) {

    $out = [System.IO.Path]::ChangeExtension($file, ".xml")
    Write-Host "Converting $file -> $out"

    & $calabash $pipeline file="$file" out="$out"

    if (Test-Path $out) {
        Write-Host "✓ OK: $out created"
    } else {
        Write-Host "✗ FAILED: $out not created"
    }
}
