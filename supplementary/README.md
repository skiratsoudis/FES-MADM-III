# Additional numerical materials

This directory contains the complete additional design inputs and numerical results. The executable implementation is integrated into the main R application; the separate R figure script renders Figures 2–16.

| Directory | Contents |
| --- | --- |
| `data/` | Full-precision original matrices, complete additional design draws and worked-example inputs |
| `results/` | Numerical outputs, consolidated workbooks and 24 application-compatible additional case workbooks |

From the repository root, execute both numerical stages:

```bash
Rscript code/FESMADMIII_App.R --original . --output results/reproduced --excel
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary --excel
```

Omit `--excel` for standard-R CSV execution. Excel regeneration requires `openxlsx`, an existing application dependency. See the [reproduction guide](../docs/Reproduction_Guide.md) and [experiment map](../docs/Experiment_Map.md) for complete specifications and the constant-score CRITIC-TOPSIS interpretation.

The complete R replication package, version 2.1.1, is archived at [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973). The version 2.0.0 DOI identifies the original archive only. Record the commit as well when using later repository changes.

The 24 application-compatible workbooks comprise all twenty conflicting cases and the first four independently assigned disruption cases. All 100 disruption cases and all 25,000 random-weight comparisons are recomputed from the retained numerical inputs. The two consolidated exports are `New_Inputs.xlsx` and `R2_Analysis.xlsx`.

The explicit output paths above preserve the supplied reference directories. Existing files in the chosen reproduction folders are replaced on a repeated run. Compare numerical tables and worksheet content, allowing for floating-point arithmetic and reporting precision.
