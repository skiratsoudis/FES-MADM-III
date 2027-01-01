# FES-MADM III

## Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III

**R replication package, version 2.1.1**

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25863973.svg)](https://doi.org/10.5281/zenodo.25863973)

Computational materials accompanying the manuscript **“Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework”** and **Online Resource 1**.

**Department of Physics, Democritus University of Thrace, Greece**

| Resource | Location |
| --- | --- |
| Archived replication package, version 2.1.1 | [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973) |
| Source repository | [skiratsoudis/FES-MADM-III](https://github.com/skiratsoudis/FES-MADM-III) |
| Download the current repository | [ZIP of main](https://github.com/skiratsoudis/FES-MADM-III/archive/refs/heads/main.zip) |
| Numerical and graphical reproduction | [Reproduction guide](docs/Reproduction_Guide.md) |
| Experiment-to-result mapping | [Experiment map](docs/Experiment_Map.md) |
| Machine-readable citation | [CITATION.cff](CITATION.cff) |

Use the version-specific Zenodo archive for a fixed copy of the computational materials. The `main` branch can receive subsequent documentation or source updates; record the commit when using that branch. The original version 2.0.0 remains separately archived at [10.5281/zenodo.24664497](https://doi.org/10.5281/zenodo.24664497).

## 1. Scope and methodological contribution

FES-MADM III connects fuzzy multicriteria inputs with representative rankings and explicit uncertainty enclosures. The formulation combines:

- Symmetric triangular fuzzy inputs and α-cut interval propagation.
- Fixed-affine normalization of benefit and cost criteria.
- Sharp marginal conditional-probability bounds and enclosing bounded probability simplexes.
- Exact entropy maximization over those simplexes, certified lower bounds for minimum entropy, and feasible minimum-entropy candidates.
- Subjective–objective weight integration and feasible operational probability and weight representatives.
- Representative scores, conservative score and rank bounds, and sufficient pairwise ordering guarantees.
- Information-theoretic diagnostics, comparator methods, sensitivity experiments and conditional Monte Carlo rank acceptability.

The probability simplexes enclose the attainable normalized-utility image; their points need not all arise from a common underlying performance realization. Likewise, feasible probability and weight representatives need not share one raw-input realization. Entropy certificates, feasible candidates, representative rankings and conservative ordering guarantees are therefore reported separately.

The numerical study is **methodological and synthetic**. It examines the behaviour of the declared model rather than observed supplier quality, procurement success or comparative selection accuracy. Detailed formulations are provided in the manuscript, Online Resource 1 and the [methodological summary](docs/Methodology_Summary_v2_1_0.md).

## 2. Software and repository contents

The public computational implementation consists of two R files:

| File | Purpose |
| --- | --- |
| [code/FESMADMIII_App.R](code/FESMADMIII_App.R) | Integrated mathematical engine, interactive Shiny application, original-study batch analysis, supplementary batch analysis and numerical exports. |
| [code/FESMADMIII_Figures_Standalone.R](code/FESMADMIII_Figures_Standalone.R) | Standalone rendering and export of Figures 2–16 from embedded numerical series. It does not rerun the model. |

| Directory | Contents |
| --- | --- |
| [code/](code/) | R application, standalone plotting script and software instructions. |
| [data/](data/) | Original Excel input workbooks for S0–S4. |
| [results/](results/) | Original reference output workbooks for S0–S4. |
| [supplementary/data/](supplementary/data/) | Full-precision tabular inputs, retained simulation/design draws and additional experiment inputs. |
| [supplementary/results/](supplementary/results/) | Supplementary reference CSV tables, consolidated workbooks, worked-example outputs and application-compatible case workbooks. |
| [figures/](figures/) | Figure 1 workflow image and reference PDF exports of Figures 2–16. |
| [docs/](docs/) | Reproduction instructions, experiment map, methodological documentation and release notes. |

Original inputs are named `data/FESMADMIII_S0_INPUT.xlsx` through `FESMADMIII_S4_INPUT.xlsx`. Original reference outputs are named `results/FESMADMIII_S0_Results.xlsx` through `FESMADMIII_S4_Results.xlsx`.

Additional Excel materials include `New_Inputs.xlsx`, `R2_Analysis.xlsx` and 24 input workbooks in `supplementary/results/App_Compatible_Inputs/`: C01–C20 and U001–U004. All 100 independent-disruption cases are recomputed by the supplementary batch workflow; the four U workbooks provide selected cases in the interactive application's input format. The experiment map connects individual manuscript and Online Resource results to their computational outputs.

## 3. Reference study and additional experiments

| Parameter | Specification |
| --- | --- |
| Supplier profiles | 40 synthetic profiles, S01–S40 |
| Criteria | 10 |
| Original scenarios | S0 baseline; S1 inflation and market tightening; S2 cyber/procurement disruption; S3 market consolidation; S4 budget tightening |
| Fuzzy representation | Symmetric triangular fuzzy numbers |
| Reference normalization | Fixed-affine |
| Reference membership level | α = 0.60 |
| Membership-level grid | 0, 0.2, 0.4, 0.6, 0.8, 1 |
| Comparator specifications | 8 |
| Original conditional simulations | 1,000 per scenario; 5,000 in total |

Scenario labels describe hypothetical numerical perturbations. They are not calibrated estimates of actual procurement shocks. The original centre transformations, common supplier severity values and radius factors are disclosed. The historical generation seed and contemporaneous design rationale of the original scenarios are not documented.

| Experiment | Design and interpretation |
| --- | --- |
| Shifted-ratio normalization | Forty runs: S32 leads 35 and S04 leads five; S21 leads none. |
| Affine-anchor sensitivity | Nine coverage/padding settings. Six of eight alternatives to (2, 0.10) select S32 in S2; all nine retain S21 in the other original scenarios. |
| Independently assigned disruptions | 100 cases with independent criterion–supplier severity and radius assignments, generated without baseline-strength assignment. S21 leads 96 cases and S32 four. |
| Original random-weight reference | 1,000 Dirichlet(1,…,1) vectors per scenario; median Spearman agreement 0.9560–0.9618. |
| Conflicting-criterion benchmark | Twenty 40-supplier cases, five complementary oriented criterion pairs, eight comparators and 1,000 reference-weight vectors per case. Pooled median random-weight agreement is approximately 0.0623. |
| Criterion decomposition | Signed S21–S32 contributions and amplification/suppression of declared importance, including X5. |
| Decision consequences | Different crisp and interval representative leaders in C04 and C11; an explicit sufficient-certification policy; a feasible underlying S2 realization that reverses the representative ordering. |
| Worked example | Complete three-supplier, three-criterion calculation, including entropy extrema, weights, scores and bounds. |

The eight comparator specifications are the matched crisp ES-MADM II core; entropy-, CRITIC-, subjective- and matched-integrated-weight TOPSIS; fuzzy TOPSIS; VIKOR; and fuzzy VIKOR. Agreement is assessed through Spearman correlation, Kendall's τ-b and the WS similarity coefficient. It characterizes correspondence between rankings, not selection accuracy.

In the complementary-pair benchmark, CRITIC–TOPSIS closeness is constant at 0.5. Its unique leader and rank correlations are **undefined**, not zero. Numerical differences at machine precision are not interpreted as discriminating rankings. This qualification concerns that benchmark; it does not replace the original S0–S4 comparator results.

## 4. Requirements and preparation

R 4.0 or later is required. RStudio is convenient for the interactive application and the Plots pane, but is not required for command-line batch execution. The original and supplementary Excel-export workflows have been executed with R 4.5.1 and `openxlsx`.

| Workflow | Dependencies |
| --- | --- |
| Original and supplementary CSV batch analysis | Standard R only |
| Batch Excel export | `openxlsx` |
| Interactive application | `shiny`, `DT`, `readxl`, `openxlsx`, `base64enc`, `ggplot2`, `zip` |
| Standalone figures | Standard R; SVG export additionally requires Cairo support |

Download and extract the [archived package](https://doi.org/10.5281/zenodo.25863973), or clone the repository:

```bash
git clone https://github.com/skiratsoudis/FES-MADM-III.git
cd FES-MADM-III
```

Run all subsequent commands from the **extracted package or repository root**, containing `code/`, `data/`, `results/` and `supplementary/`. In RStudio, set that directory as the working directory. Start with a fresh R session to avoid restored workspace objects or options affecting execution.

For Excel batch export, install:

```r
install.packages("openxlsx")
```

Install the complete interactive dependency set only if using the Shiny application:

```r
install.packages(c(
  "shiny", "DT", "readxl", "openxlsx",
  "base64enc", "ggplot2", "zip"
))
```

## 5. Recompute the numerical results

For reproduction of the supplied reference experiments, use the batch workflows below. They replay the retained numerical inputs and stochastic draws through the R mathematical engine. New outputs are directed to separate reproduction folders so that the supplied reference files remain available for comparison. Repeating a command replaces existing files in its chosen output folder.

### RStudio workflow

Load the functions without launching the interactive interface:

```r
options(fes.application.library_only = TRUE)
source("code/FESMADMIII_App.R", encoding = "UTF-8")
```

Recompute all original S0–S4 analyses and export the five result workbooks:

```r
fes_run_original(
  root = ".",
  output = "results/reproduced",
  export_excel = TRUE
)
```

Recompute the supplementary analyses and export the additional workbooks:

```r
fes_run_supplementary(
  root = ".",
  output = "results/reproduced_supplementary",
  export_excel = TRUE
)
```

Set `export_excel = FALSE` if only CSV outputs are required; that mode does not require `openxlsx`.

### Command-line workflow

CSV outputs, using standard R only:

```bash
Rscript code/FESMADMIII_App.R --original . --output results/reproduced
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary
```

To export Excel files as well:

```bash
Rscript code/FESMADMIII_App.R --original . --output results/reproduced --excel
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary --excel
```

### Outputs and comparison

| Workflow | Destination used above | Expected Excel exports |
| --- | --- | --- |
| Original study | `results/reproduced/S0/` through `S4/` | Five result workbooks, 25 sheets each. |
| Supplementary analyses | `results/reproduced_supplementary/` | 24 case-input workbooks with six sheets each; `New_Inputs.xlsx` with 58 sheets; `R2_Analysis.xlsx` with 23 sheets. |

Compare the regenerated tables with the original references in `results/` and the supplementary references in `supplementary/results/`. Compare worksheet/CSV content and numerical values rather than binary Excel files, whose metadata and serialization can differ. The [experiment map](docs/Experiment_Map.md) identifies the relevant outputs for each reported analysis.

The original batch includes the membership-level grid, benchmarks, normalization, preference/fusion/representative sensitivity, performance and supplier-set perturbations, information diagnostics, score/rank bounds and all 5,000 retained simulations. The supplementary batch includes the additional designs, random-weight comparisons, scenario transformations, decision examples and worked-example calculations.

### Retained stochastic inputs

The package supplies complete numerical draws, not seeds alone. Original simulations use `S0_uniforms.bin.gz` through `S4_uniforms.bin.gz`; additional designs and reference weights are supplied under `supplementary/data/`. The retained PCG64 stream identifiers and draw ordering are documented in the reproduction guide.

R reads these values and recomputes probabilities, entropy quantities, weights, scores, bounds and comparison statistics. Assigning the recorded integer to R's `set.seed()` does not reproduce a different generator's stream. Exact replay of the experimental inputs uses the retained numerical values; numerical comparisons should allow for floating-point arithmetic and reporting precision.

## 6. Interactive application

The Shiny interface supports exploration of individual scenarios, parameter changes, tables, plots and exports. To launch it after installing the application dependencies:

```r
options(fes.application.library_only = FALSE)
source("code/FESMADMIII_App.R", encoding = "UTF-8")
```

Load an original workbook from `data/` or a case workbook from `supplementary/results/App_Compatible_Inputs/`, select the membership level and other settings, then compute and export the results. The application processes one scenario workbook at a time.

For the reference slice, use α = 0.60 and the supplied scenario settings. Use the batch workflow in Section 5 when reproducing the complete original simulation experiment, because it explicitly replays the archived draws. Selecting the same simulation count in an interactive session does not by itself establish that the same random draws were used. Further interface instructions are in [code/README.md](code/README.md).

## 7. Reproduce Figures 2–16

The standalone script renders all fifteen figures from **embedded numerical series**. It requires no input workbook, additional R package or network connection. Figure 1 is the separate methodological workflow diagram supplied in `figures/`.

| Figures | Content |
| --- | --- |
| 2–13 | Original score, weight, information, sensitivity, comparator and uncertainty plots. |
| 14 | Affine-anchor sensitivity of the signed S2 score gap. |
| 15 | S21–S32 criterion contributions and X5 integrated weights. |
| 16 | Random-weight reference distributions and conflicting-case comparator agreement. |

### Display in RStudio

```r
source("code/FESMADMIII_Figures_Standalone.R", encoding = "UTF-8")
```

All fifteen figures are drawn in the Plots pane; Figure 16 is displayed last. Use the Plots Back/Forward arrows to inspect earlier figures, or call:

```r
fes_plot(14)       # Display one selected figure.
fes_show_all()     # Display Figures 2–16 again.
```

To load the plotting functions without automatically displaying the series:

```r
options(fes.figures.display_on_source = FALSE)
source("code/FESMADMIII_Figures_Standalone.R", encoding = "UTF-8")
```

### Export

```r
fes_export(directory = "fes_figures_2_16", format = "pdf")
```

This produces fifteen PDF files. Other supported options include:

```r
fes_export(directory = "fes_figures_2_16", format = "all", dpi = 300)
fes_export(directory = "fes_figures_2_16", format = "png", dpi = 600)
```

`format = "all"` exports fifteen PDFs, fifteen PNGs and fifteen SVGs. SVG export requires Cairo support.

Command-line PDF export:

```bash
Rscript code/FESMADMIII_Figures_Standalone.R fes_figures_2_16 pdf
```

Graphical reproduction and numerical reproduction serve different purposes: the standalone script recreates the supplied study figures, while the application recomputes the underlying numerical analyses. Figure 16 retains the undefined CRITIC–TOPSIS comparison for the constant-score design.

## 8. Interpretation and limitations

The supplied data, preference inputs, radii and scenario magnitudes are assumed. No practitioner elicitation, real procurement validation or out-of-sample assessment is claimed. Original scenario severity is associated with baseline strength, and the original criteria are positively aligned after preference orientation. The additional experiments examine these design dependencies without establishing empirical superiority.

Interpret the outputs according to their mathematical status:

- Exact entropy maxima refer to the declared enclosing bounded simplexes. The lower certificate for minimum entropy is not generally the exact minimum; a feasible candidate supplies an upper bound on that minimum.
- Representative ranks depend on the specified normalization, weighting and representative-selection rules.
- Outer score and rank enclosures can be broad. Overlap alone establishes neither an attainable reversal nor joint attainability of the enclosed ranks.
- Conditional Monte Carlo frequencies describe outcomes under an imposed sampling law. They are neither empirical success probabilities nor fuzzy membership grades; Wilson intervals describe Monte Carlo sampling variability under that law.
- CES measures integrated-weighted criterion-level discrimination; ADI describes aggregate score concentration. NMI is algebraically determined by CES and ADI where defined, so these diagnostics are not independent confirmations of ranking robustness.
- High rank agreement can reflect shared input geometry. Constant-score comparator cases do not provide a discriminating ranking.
- Calculations use floating-point arithmetic rather than directed-rounding interval arithmetic.

Potential applications require justified measurements, preferences, normalization domains and decision requirements. The supplied synthetic study does not validate deployment in those settings.

## 9. Documentation

- [Software and interactive user guide](code/README.md)
- [Original input data](data/README.md)
- [Original reference results](results/README.md)
- [Supplementary computational materials](supplementary/README.md)
- [Numerical and graphical reproduction guide](docs/Reproduction_Guide.md)
- [Experiment-to-result map](docs/Experiment_Map.md)
- [Methodological summary](docs/Methodology_Summary_v2_1_0.md)
- [Release notes](docs/Release_Notes.md)

## 10. Version attribution and citation

| Version | Scope | Archival identifier |
| --- | --- | --- |
| 2.1.1 | Integrated R replication package for the original and additional analyses, including retained inputs, reference outputs and Figures 2–16. | [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973) |
| 2.1.0 | Earlier supplementary distribution, superseded by the integrated 2.1.1 R workflow. | See the release notes for its development history. |
| 2.0.0 | Original archival implementation and reference numerical materials. | [10.5281/zenodo.24664497](https://doi.org/10.5281/zenodo.24664497) |
| 1.0.1 | Historical archival release. | [10.5281/zenodo.19651093](https://doi.org/10.5281/zenodo.19651093) |

For the complete current replication package, cite:

> Kiratsoudis, S. (2027). *FES-MADM III: R replication package for scenario-based supplier ranking with interval entropy certificates* (Version 2.1.1) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25863973

Use the version 2.0.0 DOI when citing that original archive. It does not identify the later supplementary materials. When using subsequent repository changes, record the software version and commit alongside the relevant archival citation. Machine-readable metadata are provided in [CITATION.cff](CITATION.cff).

## 11. Authorship and license

Computational framework and software: **Dr Sideris Kiratsoudis**, Department of Physics, Democritus University of Thrace, Greece.

The software is distributed under the **MIT License**. See [LICENSE](LICENSE) for its terms.
