# Additional numerical materials

This directory contains the complete additional design inputs and numerical results. The executable implementation is integrated into the main R application; the separate R figure script renders Figures 2–16.

| Directory | Contents |
| --- | --- |
| `data/` | Full-precision original matrices, complete additional design draws and worked-example inputs |
| `results/` | Numerical outputs, consolidated workbooks and 24 application-compatible additional case workbooks |

From the repository root, execute both numerical stages:

```bash
Rscript code/FESMADMIII_App.R --original . --excel
Rscript code/FESMADMIII_App.R --supplementary . --excel
```

Omit `--excel` for standard-R CSV execution. Excel regeneration requires `openxlsx`, an existing application dependency. See the [reproduction guide](../docs/Reproduction_Guide.md) and [experiment map](../docs/Experiment_Map.md) for complete specifications and the constant-score CRITIC-TOPSIS interpretation.

The original v2.0.0 DOI does not identify these additional materials. Cite the repository commit used for reproduction until a corresponding version-specific archival identifier is assigned.
