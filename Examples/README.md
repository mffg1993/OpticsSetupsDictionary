# Mathematica optical setup examples

This branch migrates **all three example notebooks from `main`** to the opt-in [standardized V2 package](../CurrentVersion/OpticalComponentsV2.wl). The previous versions remain available on `main`.

| Example | Notebook | Migration detail |
| --- | --- | --- |
| Basic experimental setup | [BasicSetup.nb](BasicExample/BasicSetup.nb) | All laser, mirror, BS, lens, waveplate, iris, SLM and detector calls use `OpticsSetupsV2` components; the original beam paths and SLM image file are retained |
| Linear/focal-shift measurement | [LinearMeasurement_Yaryna.nb](LinearMeasurement/LinearMeasurement_Yaryna.nb) | All component calls use V2; additional `VerticalSample` and `BeamBlocker` components are implemented; the sample is oriented across the Y-directed beam |
| Waveguide-writing setup | [WritingSetupJennifer-Working.nb](WaveguideWritting/WritingSetupJennifer-Working.nb) | Slit and lens normals now align with the vertical Z-directed beam; glass slide is tilted; previous aspheric-lens post-scaling is replaced by an explicit position, radius and orientation |

## Opening and running

1. Clone/download **`refactor/standardize-component-transforms`**, including its `CurrentVersion` directory.
2. Open a notebook from its existing folder in Mathematica.
3. In a **fresh kernel**, evaluate the first initialization cell and then the remaining **input** cells. The initialization cell uses `SetDirectory@NotebookDirectory[]` and a relative path up to `CurrentVersion/OpticalComponentsV2.wl`.
4. Review the 3D diagram. The notebook's saved output cells may display **old cached graphics until inputs are re-evaluated**.

The `BasicSetup.nb` example depends on `BasicExample/hol1.png`; keep that image beside the notebook. The newer components are qualified with `OpticsSetupsV2`` to avoid inadvertently reusing global symbols from the legacy library.

### Notes about comparison

- The original PDF previews alongside the notebooks were **not regenerated**. They show the old version and are useful for before/after comparisons, **not** as V2 verification.
- Placement and orientation conventions are described in [the V2 migration guide](../CurrentVersion/STANDARDIZATION.md).
- The V2 geometry is schematic; bounding shapes and face orientation may not match the former illustrations exactly. All beam paths were kept from the original input code.
- A [notebook syntax/migration test](../Tests/NotebookMigration.wlt) and [component geometry tests](../Tests/StandardizedComponents.wlt) are included. The migrated notebooks have been structurally checked as text, but **have not been rendered in Mathematica** in this environment.

Run the tests from the repository root in Mathematica:

```wolfram
TestReport["Tests/StandardizedComponents.wlt"]
TestReport["Tests/NotebookMigration.wlt"]
```
