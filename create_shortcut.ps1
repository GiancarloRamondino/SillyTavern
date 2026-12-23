Add-Type -AssemblyName System.Drawing
$imgPath = "C:\Users\Giancarlo Ramondino\.gemini\antigravity-ide\brain\2f1a7288-149d-4444-8bbd-9caeb399ab96\silly_tavern_icon_1786887818744.jpg"
$icoPath = "C:\Users\Giancarlo Ramondino\Desktop\SillyTavern\SillyTavern.ico"

# Convert JPG to ICO
$bmp = New-Object System.Drawing.Bitmap($imgPath)
$icoStream = New-Object System.IO.FileStream($icoPath, [System.IO.FileMode]::Create)
$icon = [System.Drawing.Icon]::FromHandle($bmp.GetHicon())
$icon.Save($icoStream)
$icoStream.Close()
$bmp.Dispose()
$icon.Dispose()

# Create Shortcut
$wshShell = New-Object -ComObject WScript.Shell
$shortcut = $wshShell.CreateShortcut("C:\Users\Giancarlo Ramondino\Desktop\SillyTavern\SillyTavern.lnk")

$shortcut.TargetPath = "C:\Users\Giancarlo Ramondino\Desktop\SillyTavern\Start.bat"
$shortcut.Arguments = ""
$shortcut.IconLocation = "$icoPath, 0"
$shortcut.Description = "Launch SillyTavern"
$shortcut.Save()

Write-Output "Shortcut created successfully on Desktop."
