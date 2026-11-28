$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$readme = Get-Content -Raw -LiteralPath (Join-Path $root "README.md")
$imageTags = [regex]::Matches($readme, "<(?:img|source)\b[^>]*>")
$variants = @{}
$referencedAssets = @{}
$chartModes = @{}
$errors = [System.Collections.Generic.List[string]]::new()

$unwrappedThemePairs = [regex]::Matches(
    $readme,
    '(?is)<img\b(?=[^>]*\bsrc="\./assets/light/([^"]+)")[^>]*>\s*<img\b(?=[^>]*\bsrc="\./assets/\1")[^>]*>'
)
if ($unwrappedThemePairs.Count -gt 0) {
    $errors.Add("Light and dark theme images must be selected through a picture element")
}

foreach ($tag in $imageTags) {
    $srcMatch = [regex]::Match($tag.Value, '\b(?:src|srcset)="([^"]+)"')
    if (-not $srcMatch.Success) {
        continue
    }

    $src = $srcMatch.Groups[1].Value
    $mode = if ($tag.Value -match '<source\b') {
        if ($tag.Value -match 'media="\(?prefers-color-scheme:\s*dark\)?"') {
            "gh-dark-mode-only"
        } elseif ($tag.Value -match 'media="\(?prefers-color-scheme:\s*light\)?"') {
            "gh-light-mode-only"
        }
    } else {
        "gh-light-mode-only"
    }

    if ($src -like "https://ghchart.rshah.org/*") {
        if ($mode) {
            $chartModes[$mode] = $true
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
