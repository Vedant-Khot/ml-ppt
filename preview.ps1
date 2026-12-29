# Render every slide of a .pptx to PNG with the installed PowerPoint.
param([Parameter(Mandatory)][string]$Pptx, [Parameter(Mandatory)][string]$OutDir)
$ErrorActionPreference = 'Stop'
$Pptx = (Resolve-Path -LiteralPath $Pptx).Path
$OutDir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutDir)
# Leave PowerPoint open if the user is already using it.
$wasRunning = [bool](Get-Process POWERPNT -ErrorAction SilentlyContinue)
$app = New-Object -ComObject PowerPoint.Application
try {
    $deck = $app.Presentations.Open($Pptx, -1, 0, 0)
    try {
        $deck.Export($OutDir, 'PNG', 1280, 720)
        $count = $deck.Slides.Count
    } finally { $deck.Close() }
} finally { if (-not $wasRunning) { $app.Quit() } }
"Rendered $count slides to $OutDir"
