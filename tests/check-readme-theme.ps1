$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$readme = Get-Content -Raw -LiteralPath (Join-Path $root "README.md")
$imageTags = [regex]::Matches($readme, "<img\b[^>]*>")
$variants = @{}
$referencedAssets = @{}
$chartModes = @{}
$errors = [System.Collections.Generic.List[string]]::new()

foreach ($tag in $imageTags) {
    $srcMatch = [regex]::Match($tag.Value, '\bsrc="([^"]+)"')
    if (-not $srcMatch.Success) {
        continue
    }

    $src = $srcMatch.Groups[1].Value
    if ($src -like "https://ghchart.rshah.org/*") {
        $chartMode = [regex]::Match($src, '#(gh-light-mode-only|gh-dark-mode-only)$').Groups[1].Value
        if ($chartMode) {
            $chartModes[$chartMode] = $true
        }
        continue
    }

    if (-not $src.StartsWith("./assets/")) {
        continue
    }

    $assetRef = ($src -split "#", 2)[0]
    $assetRelativePath = $assetRef.Substring(2) -replace "/", "\"
    $assetPath = Join-Path $root $assetRelativePath
    $filename = Split-Path -Leaf $assetPath
    $referencedAssets[$filename] = $true

    if (-not (Test-Path -LiteralPath $assetPath -PathType Leaf)) {
        $errors.Add("Missing image asset: $assetRef")
        continue
    }

    try {
        [xml](Get-Content -Raw -LiteralPath $assetPath) | Out-Null
    } catch {
        $errors.Add("Invalid SVG XML: $assetRef")
    }

    $mode = [regex]::Match($src, '#(gh-light-mode-only|gh-dark-mode-only)$').Groups[1].Value
    if ($mode) {
        if (-not $variants.ContainsKey($filename)) {
            $variants[$filename] = @{}
        }
        $variants[$filename][$mode] = $assetPath
    }
}

foreach ($filename in $referencedAssets.Keys) {
    if ($filename -eq "gallery-spacer.svg") {
        continue
    }

    $assetVariants = $variants[$filename]
    if (-not $assetVariants -or
        -not $assetVariants.ContainsKey("gh-light-mode-only") -or
        -not $assetVariants.ContainsKey("gh-dark-mode-only")) {
        $errors.Add("Missing light/dark image pair: $filename")
    } elseif ($assetVariants["gh-light-mode-only"] -eq $assetVariants["gh-dark-mode-only"]) {
        $errors.Add("Light and dark modes use the same asset: $filename")
    }
}

if ($chartModes.Count -ne 2 -or
    -not $chartModes.ContainsKey("gh-light-mode-only") -or
    -not $chartModes.ContainsKey("gh-dark-mode-only")) {
    $errors.Add("Contribution chart must have light and dark variants")
}

$lightHeroPath = Join-Path $root "assets\light\hero-mansion.svg"
$darkHeroPath = Join-Path $root "assets\hero-mansion.svg"
if (Test-Path -LiteralPath $lightHeroPath) {
    $lightHero = Get-Content -Raw -LiteralPath $lightHeroPath
    if ($lightHero -notmatch 'id="pixel-day-sun"' -or
        $lightHero -match 'id="pixel-crescent-moon"') {
        $errors.Add("Light hero must show a daytime sun instead of the crescent moon")
    }
}

if ((Get-Content -Raw -LiteralPath $darkHeroPath) -notmatch 'id="pixel-crescent-moon"') {
    $errors.Add("Dark hero must retain its nighttime crescent moon")
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { [Console]::Error.WriteLine("ERROR: $_") }
    exit 1
}

Write-Output "README theme pairs and SVG files verified."
