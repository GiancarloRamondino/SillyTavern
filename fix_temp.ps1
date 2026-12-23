$settingsPath = 'c:\Users\Giancarlo Ramondino\Desktop\CHAT AI\SillyTavern\data\default-user\settings.json'
$raw = [System.IO.File]::ReadAllText($settingsPath)
$sdIdx = $raw.IndexOf('"sd"')
$stylesIdx = $raw.IndexOf('"styles"', $sdIdx)
$bracketOpen = $raw.IndexOf('[', $stylesIdx)
$depth = 0; $pos = $bracketOpen; $bracketClose = -1
while ($pos -lt $raw.Length) {
  if ($raw[$pos] -eq '[') { $depth++ }
  elseif ($raw[$pos] -eq ']') { $depth--; if ($depth -eq 0) { $bracketClose = $pos; break } }
  $pos++
}
$existingJson = $raw.Substring($bracketOpen, $bracketClose - $bracketOpen + 1)
$styles = $existingJson | ConvertFrom-Json

$animeNeg = 'nsfw, lowres, bad anatomy, bad hands, text, error, missing fingers, extra digit, fewer digits, cropped, worst quality, low quality, jpeg artifacts, signature, watermark, artist name, bad face, ugly face, deformed face, asymmetrical face, poorly drawn face, extra eyes, fused eyes, bad eyes, cross-eyed, blurry face, malformed face, disfigured, mutation, mutated face'
$illusNeg = 'worst quality, bad quality, displeasing, very displeasing, lowres, bad anatomy, bad perspective, bad proportions, bad face, inaccurate limb, ugly, error, bad face, ugly face, deformed face, asymmetrical face, poorly drawn face, extra eyes, fused eyes, bad eyes, cross-eyed, blurry face, malformed face, disfigured, mutation'

# Update negatives for Animagine and Anima styles
foreach ($s in $styles) {
  if ($s.name -like 'Animagine *' -or $s.name -like 'Anima *') {
    $s.negative = $animeNeg
    Write-Host "Updated: $($s.name)"
  }
  if ($s.name -like 'Illus *') {
    $s.negative = $illusNeg
    Write-Host "Updated: $($s.name)"
  }
}

$newStylesJson = $styles | ConvertTo-Json -Depth 5 -Compress
$before = $raw.Substring(0, $bracketOpen)
$after = $raw.Substring($bracketClose + 1)
$newRaw = $before + $newStylesJson + $after
try { $null = $newRaw | ConvertFrom-Json; Write-Host 'JSON valido!' } catch { Write-Host "ERRORE: $_"; exit 1 }
$enc = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($settingsPath, $newRaw, $enc)
Write-Host 'Salvato!'
