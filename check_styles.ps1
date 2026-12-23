$raw = [System.IO.File]::ReadAllText("c:\Users\Giancarlo Ramondino\Desktop\CHAT AI\SillyTavern\data\default-user\settings.json")
$matches2 = [regex]::Matches($raw, '"styles"\s*:')
Write-Host "Numero di 'styles' nel file: $($matches2.Count)"
foreach ($m in $matches2) { Write-Host "  posizione: $($m.Index)" }
$sdIdx = $raw.IndexOf('"sd"')
Write-Host "--- INIZIO BLOCCO SD ---"
Write-Host $raw.Substring($sdIdx, 400)
