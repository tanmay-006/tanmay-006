from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[1]
README = ROOT / "README.md"
ASSETS = ROOT / "assets"


def require(condition: bool, message: str) -> None:
    if not condition:
        print(f"FAIL: {message}")
        raise SystemExit(1)


text = README.read_text(encoding="utf-8")

required_assets = [
    "banner-light.svg",
    "banner-dark.svg",
    "project-smart-trolley.svg",
    "project-swara-xerox.svg",
    "project-college-erp.svg",
    "project-health-watch.svg",
    "project-lunar-reg.svg",
    "project-perfume.svg",
    "footer-light.svg",
    "footer-dark.svg",
]

required_phrases = [
    "THE DEVELOPER'S ESTATE",
    "TANMAY BANDAGALE",
    "THE ESTATE OWNER",
    "THE WORKSHOP",
    "THE ROOMS",
    "THE GRAND LIBRARY",
    "THE ESTATE GARDEN",
    "THE GRAND EXIT",
]

for asset in required_assets:
    require((ASSETS / asset).is_file(), f"missing asset: assets/{asset}")
    require((ASSETS / asset).stat().st_size < 1_000_000, f"asset exceeds 1 MB: assets/{asset}")

for phrase in required_phrases:
    require(phrase in text, f"missing README section or identity: {phrase}")

for asset in ASSETS.glob("*.svg"):
    content = asset.read_text(encoding="utf-8")
    require("<svg" in content, f"invalid SVG markup: {asset.name}")
    require("<animate" in content or "<animateTransform" in content, f"missing SMIL animation: {asset.name}")
    require('role="img"' in content, f"missing accessible SVG role: {asset.name}")
    require("aria-label=" in content, f"missing descriptive aria-label: {asset.name}")

require("#101827" in text or "#101827" in "\n".join(
    asset.read_text(encoding="utf-8") for asset in ASSETS.glob("*.svg")
), "required midnight navy palette is not used")
require("#C6A66B" in "\n".join(
    asset.read_text(encoding="utf-8") for asset in ASSETS.glob("*.svg")
), "required champagne gold palette is not used")

for forbidden in ["#06B6D4", "#22D3EE", "#0891B2", "#0F172A"]:
    require(forbidden not in text, f"previous cyber palette remains: {forbidden}")

require((ROOT / ".github/workflows/snake.yml").is_file(), "missing snake workflow")
require((ROOT / "SETUP.md").is_file(), "missing setup and deployment guide")

print(f"PASS: profile validation ({len(required_assets)} assets, {len(required_phrases)} sections)")
