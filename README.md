# OpticsSetupsDictionary — Optics Figure Library for the Wolfram Language

<p align="left">
  <a href="https://github.com/mffg1993/OpticsSetupsDictionary/blob/main/LICENSE">
    <img alt="License" src="https://img.shields.io/github/license/mffg1993/OpticsSetupsDictionary">
  </a>
  <img alt="Last commit" src="https://img.shields.io/github/last-commit/mffg1993/OpticsSetupsDictionary">
  <img alt="Wolfram Language" src="https://img.shields.io/badge/Wolfram%20Language-library-red">
  <img alt="Mathematica" src="https://img.shields.io/badge/Made%20with-Mathematica-red">
  <!-- Optional placeholders you can enable later -->
  <!-- <a href="https://github.com/mffg1993/OpticsSetupsDictionary/actions/workflows/ci.yml">
    <img alt="CI" src="https://img.shields.io/github/actions/workflow/status/mffg1993/OpticsSetupsDictionary/ci.yml?branch=main">
  </a> -->
  <!-- <a href="https://doi.org/10.xxxx/zenodo.xxxxx">
    <img alt="DOI" src="https://zenodo.org/badge/DOI/10.xxxx/zenodo.xxxxx.svg">
  </a> -->
</p>


Publication-ready optics diagrams built in the Wolfram Language (Mathematica): lenses, mirrors, beamsplitters, waveplates, apertures, gratings, detectors, and beam glyphs you can parametrize and assemble into full experimental setups.


---

## Why?
I found myself redrawing the same optics blocks for papers, slides, and lab notes. This library turns those into reusable, parametric components so figures are consistent, editable, and export cleanly (PDF/SVG).

## Features
- Parametric **components**: lenses, mirrors, BS cubes/plates, waveplates, apertures, detectors
- **Export-ready**: vector output (PDF/SVG) with readable fonts/line weights
- **WL-native**: simple Graphics primitives; works in notebooks & scripts


## License

This project is licensed under the MIT license 

## Contributing

Issues and PRs welcome—component requests, new glyphs, or docs fixes.

## Citing

If this library helps your work, please cite:

Ferrer, M. OpticsSetupsDictionary, Wolfram Language library for optics figures. MIT License. GitHub: https://github.com/mffg1993/OpticsSetupsDictionary

## Standardized components (experimental V2)

A new opt-in component package provides consistent positioning and three-axis rotations. The three examples on this branch use V2; their original versions remain on `main`:

- [OpticalComponentsV2.wl](CurrentVersion/OpticalComponentsV2.wl) — unified 3D placement API and component shapes.
- [Coordinate system, usage and migration notes](CurrentVersion/STANDARDIZATION.md).
- [Wolfram Language geometry tests](Tests/StandardizedComponents.wlt).

Load it with `Get["CurrentVersion/OpticalComponentsV2.wl"]` from the repository root. See the migration notes before substituting it into older notebook figures.
