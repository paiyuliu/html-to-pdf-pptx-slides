param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$HtmlPath,

    [string]$Title = "HTML 簡報範本",
    [string]$Author = "Pai-Yu Liu",
    [switch]$PdfOnly,
    [switch]$PptxOnly
)

$ErrorActionPreference = "Stop"

$resolvedHtml = (Resolve-Path $HtmlPath).Path
$dir = Split-Path $resolvedHtml -Parent
$baseName = [System.IO.Path]::GetFileNameWithoutExtension($resolvedHtml)
$pdfOut = Join-Path $dir "$baseName.pdf"
$pdfTmp = Join-Path $dir "$baseName.tmp.pdf"
$pptxOut = Join-Path $dir "$baseName.pptx"

$fileUri = ([System.Uri]$resolvedHtml).AbsoluteUri
$chromeCandidates = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
)
$browser = $chromeCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $PptxOnly) {
    if (-not $browser) {
        throw "Chrome or Edge not found for headless PDF export."
    }
    $tempProfile = Join-Path ([System.IO.Path]::GetTempPath()) ("html-slides-chrome-" + [guid]::NewGuid().ToString("N"))
    Write-Host "[PDF] Exporting $resolvedHtml -> $pdfOut"
    $args = "--headless=new --disable-gpu --no-pdf-header-footer `"--user-data-dir=$tempProfile`" `"--print-to-pdf=$pdfTmp`" `"$fileUri`""
    $proc = Start-Process -FilePath $browser -ArgumentList $args -Wait -PassThru -NoNewWindow
    if ($proc.ExitCode -ne 0 -or -not (Test-Path $pdfTmp)) {
        throw "PDF export failed (ExitCode=$($proc.ExitCode))."
    }
    Move-Item -Force $pdfTmp $pdfOut
    Remove-Item -Recurse -Force $tempProfile -ErrorAction SilentlyContinue
    Write-Host "[PDF] Done: $((Get-Item $pdfOut).Length) bytes"
}

if (-not $PdfOnly) {
    Write-Host "[PPTX] Exporting $resolvedHtml -> $pptxOut"
    & npx.cmd --yes -p dom-to-pptx dom-to-pptx-exporter $resolvedHtml -o $pptxOut --selector ".slide" --width 13.333 --height 7.5 --bw 1280 --bh 720 --title $Title --author $Author --lang zh-TW
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path $pptxOut)) {
        throw "PPTX export failed (ExitCode=$LASTEXITCODE)."
    }
    Write-Host "[PPTX] Done: $((Get-Item $pptxOut).Length) bytes"
}
