# README Setup and Deployment

## Preview

This profile uses Markdown, `<picture>` elements, and local animated SVG assets. Preview README.md on GitHub or in a Markdown renderer that supports remote images.

## Contribution Snake

The `.github/workflows/snake.yml` workflow runs daily and after each push to `main`. It produces light and dark contribution-grid animations on the `output` branch.

Repository settings:

1. Enable GitHub Actions read and write permissions.
2. Enable or allow workflow pushes to the repository.
3. Merge this redesign to `main`.
4. Run **Generate Snake** manually once to create the `output` branch.

## Local Assets

All mansion and project artwork lives in `assets/` and uses coded SVG geometry with SMIL animations. Keep each asset below 1 MB.

Validate the profile and asset contract:

```bash
python tests/validate_profile.py
python -m compileall -q tests
```
