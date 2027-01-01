
# FES-MADM III | Computational Implementation

## User Guide and Reproducibility Instructions

This directory contains the computational implementation of the revised Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III (FES-MADM III) framework, accompanying the manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

The implementation provides a structured and auditable environment for interval-aware multicriteria evaluation, entropy-based weighting, supplier ranking, methodological benchmarking, sensitivity analysis, and conditional robustness assessment.

The computational package separates numerical model execution from the graphical reproduction of the manuscript's reported results.

---

## 1. Computational Components

| File | Description |
| --- | --- |
| `FESMADMIII_App.R` | Self-contained R-based analytical application integrating the mathematical engine, interactive interface, robustness analyses, visualization, and result exports. |
| `FESMADMIII_Figures_Standalone.R` | Independent Base R script for reproducing Figures 2–16 of the revised manuscript from embedded numerical series. |

---

## 2. Mathematical Framework

The revised computational implementation incorporates:

- Triangular fuzzy input representation and alpha-cut interval propagation.
- Fixed-affine normalization of benefit and cost criteria.
- Sharp marginal conditional-probability bounds.
- Bounded-simplex probability enclosures.
- Exact maximum-entropy computation over the bounded simplex.
- Certified lower bounds and feasible candidates for minimum entropy.
- Feasible operational probability representatives obtained through projection.
- Integration of objective and subjective criterion importance.
- Representative supplier scores and rankings.
- Conservative outer score and rank enclosures.
- Information-theoretic diagnostics and criterion-level contributions.
- Explicit assessment of algebraic relationships among the retained diagnostics.

The reference normalization avoids the near-zero singularity associated with inverse-ratio cost normalization. Alternative normalization specifications are retained for comparative sensitivity assessment.

The implementation distinguishes mathematically certified bounds, feasible operational representatives, and conditionally simulated results.

---

## 3. FES-MADM III Decision Studio

### 3.1. Technical Requirements

The application is designed for local execution within RStudio.

Required R packages:

- shiny
- DT
- readxl
- openxlsx
- base64enc
- ggplot2
- zip

A current installation of R and RStudio is recommended.

Install the required packages using:

```r
install.packages(c(
  "shiny",
  "DT",
  "readxl",
  "openxlsx",
  "base64enc",
  "ggplot2",
  "zip"
))
```

### 3.2. Launching the Application

Open RStudio, set the working directory to the **repository root**, and execute:

```r
options(fes.application.library_only = FALSE)
source("code/FESMADMIII_App.R", encoding = "UTF-8")
```

Alternatively, open the complete R script in RStudio and execute it using the Source command.

The application launches through RStudio's local Shiny window integration. Where the dedicated window callback is unavailable, the implementation attempts to use the RStudio Viewer.

No external application server is required.

---

## 4. Input Data and Execution

### 4.1. Scenario Datasets

The numerical study comprises 40 illustrative supplier profiles evaluated against 10 criteria under five synthetic scenarios:

| Scenario | Description |
| --- | --- |
| S0 | Baseline |
| S1 | Inflation and Market Tightening |
| S2 | Cyber Procurement Disruption |
| S3 | Market Consolidation |
| S4 | Budget Tightening |

The corresponding Excel workbooks are provided in the repository's `data/` directory.

These datasets are synthetic illustrative inputs. They do not constitute verified observations of actual suppliers, procurement awards, or realized external disruptions.

### 4.2. Input Workbook Requirements

Each scenario workbook must follow the supplied input schema.

The required worksheets are:

- `Criteria`
- `Centers`
- `Radii`
- `Preferences`

The input structure specifies criterion identifiers, benefit or cost orientation, performance centers, uncertainty radii, subjective preference parameters, and fixed normalization anchors.

Criterion and supplier identifiers must remain consistent across the relevant worksheets.

Additional settings may be supplied through the corresponding workbook configuration.

Users should preserve the provided workbook structure when introducing alternative datasets or modifying the illustrative inputs.

### 4.3. Scenario Execution

The interactive application processes one workbook at a time. Load an original scenario workbook from `data/`, choose α = 0.60 and 1,000 simulation draws, retain the supplied settings, then compute and export the results. The supplied original workbooks contain a `Simulation` worksheet with the retained numerical draws; the application uses those values for the original 10-criterion, 40-supplier cases when up to 1,000 draws are requested.

For complete S0–S4 reproduction, including the membership grid, comparator analyses and retained simulations, use the batch workflow in Section 9. The membership level is a reporting specification rather than an empirically optimal parameter. Changing the inputs, settings, dimensions or requested draw count constitutes a different experiment.

---

## 5. Sensitivity, Benchmarking and Robustness Analysis

The computational suite includes the following complementary assessments.

### 5.1. Membership-Level Sensitivity

The reference alpha grid comprises:

```text
0.00, 0.20, 0.40, 0.60, 0.80, 1.00
```

The analysis examines the evolution of supplier scores, rankings, criterion weights, and information-theoretic diagnostics across different fuzzy membership levels.

### 5.2. Model Specification Sensitivity

Alternative computational specifications examine:

- Subjective preference profiles.
- Performance uncertainty radii.
- Alternative operational probability representatives.
- Normalization choices and positive-shift sensitivity.
- Perturbations of individual performance centers.

These analyses evaluate the dependence of the decision output on the adopted modeling assumptions.

### 5.3. Comparative Benchmarking

The implementation provides eight comparator specifications:

1. Matched crisp ES-MADM II core.
2. Entropy-weighted TOPSIS.
3. CRITIC-weighted TOPSIS.
4. Subjectively weighted TOPSIS.
5. TOPSIS with matched integrated weights.
6. Fuzzy TOPSIS.
7. VIKOR.
8. Fuzzy VIKOR.

Ranking agreement is examined through Spearman rank correlation, Kendall rank correlation, and the WS coefficient.

Comparative results are intended to characterize methodological agreement and divergence rather than establish universal superiority.

### 5.4. Supplier-Set Sensitivity

Rank-reversal analysis evaluates the sensitivity of the ranking to changes in the set of alternatives, including supplier removal and the introduction of a dominated profile.

### 5.5. Conditional Monte Carlo Analysis

The simulation component generates conditional rank-acceptability measures under prescribed sampling assumptions.

Reported outputs include:

- First-rank frequencies.
- Rank distributions.
- Mean ranks.
- Rank standard deviations.
- Wilson confidence intervals for first-rank frequencies.
- Simulated supplier scores and ranks.

These frequencies describe the adopted simulation model. They do not represent empirically estimated procurement outcomes or deterministic ranking guarantees.

---

## 6. Computational Outputs

The application supports inspection and export of:

- Representative supplier scores and rankings.
- Conservative score and rank bounds.
- Criterion-level entropy and weighting results.
- Normalized utility and probability information.
- Information-theoretic diagnostics.
- Alpha-grid sensitivity results.
- Comparative benchmark scores and ranks.
- Alternative model specifications.
- Performance and supplier-set sensitivity results.
- Criterion correlation matrices.
- Conditional rank-acceptability results.
- Simulation-level scores and rankings.
- Input parameters and source-data matrices.

Available export formats include:

| Format | Purpose |
| --- | --- |
| Excel (.xlsx) | Structured computational results and input documentation |
| CSV (.csv) | Supplier ranking results |
| PNG (.png) | Individual analytical charts |
| ZIP (.zip) | Collection of generated analytical charts |

The supplied reference result workbooks are available in the repository's `results/` directory.

---

## 7. Standalone Figure Reproduction

`FESMADMIII_Figures_Standalone.R` is the complete standalone plotting script for **Figures 2–16** of the manuscript. It renders embedded study results across the original scenarios and the additional synthetic experiments.

| Figures | Content |
| --- | --- |
| 2–13 | Scores, weights, information diagnostics, correlations, sensitivity, comparator agreement and uncertainty results |
| 14 | Affine-anchor sensitivity of the signed S2 score difference |
| 15 | S21–S32 criterion contributions and X5 integrated weights |
| 16 | Random-weight reference distributions and conflicting-case comparator agreement |

Figure 1 is the separate methodological workflow diagram.

### 7.1. Requirements

- R version 4.0 or later.
- No additional R packages.
- No external input workbooks or network connection.
- Cairo support is required for SVG export.

These requirements concern the standalone plotting script. The Decision Studio dependencies are listed in Section 3.1.

### 7.2. Display within RStudio

Open the complete R script and click **Source**. It automatically draws all fifteen figures in the **Plots** pane and prints progress in the console. The last displayed image is Figure 16. Use the Plots Back/Forward arrows to inspect the preceding images and Zoom for a larger view.

From the directory containing the script, the equivalent command is:

```r
source("FESMADMIII_Figures_Standalone.R", encoding="UTF-8")
```

From the repository root, use `source("code/FESMADMIII_Figures_Standalone.R", encoding="UTF-8")`.

To display a particular image:

```r
fes_plot(14)
```

To display the complete series again:

```r
fes_show_all()
```

`fes_plot()` previews Figure 2. To import the functions without automatic previews, set `options(fes.figures.display_on_source=FALSE)` before Source.

### 7.3. File Export

To export all fifteen PDF figures:

```r
fes_export(directory="fes_figures_2_16", format="pdf")
```

To export fifteen PDF, fifteen PNG and fifteen SVG files, for **45 files in total**:

```r
fes_export(directory="fes_figures_2_16", format="all", dpi=300)
```

To export 600-dpi PNG files:

```r
fes_export(directory="fes_figures_2_16", format="png", dpi=600)
```

Each saved file is reported in the console, followed by the absolute output path. `fes_plot(2:16, directory="fes_figures_2_16", format="pdf")` is also supported. Use `figures=c(14,15,16)` in `fes_export()` to export a subset.

### 7.4. Command-Line Execution

From the directory containing the script:

```bash
Rscript FESMADMIII_Figures_Standalone.R fes_figures_2_16 pdf
```

The optional arguments are the output directory, format (`pdf`, `png`, `svg` or `all`) and PNG resolution. PDF is the default format; PNG defaults to 300 dpi.

### 7.5. Scope and Supplementary Numerical Analyses

The plotted numerical series are embedded in the script. Figure 16 retains all 5,000 original-scenario and 20,000 conflicting-case random-weight observations, stored losslessly in compact form. The script renders the reported results and does not re-estimate the decision model.

The original S0–S4 and additional numerical calculations are implemented in `FESMADMIII_App.R`. The batch function `fes_run_supplementary()` uses the same mathematical engine as the interactive application. It runs with standard R for CSV output; Excel regeneration additionally requires `openxlsx`.

```bash
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary --excel
```

Run the command from the repository root. The [reproduction guide](../docs/Reproduction_Guide.md) supplies the equivalent RStudio commands and describes all retained design draws. Additional workbooks are in `supplementary/results/App_Compatible_Inputs/`. All twenty conflicting cases and the first four independent-disruption cases are supplied as workbooks; the complete 100-case design is supplied as compressed CSV input.

To load the mathematical and batch functions without constructing the Shiny interface, set `options(fes.application.library_only=TRUE)` before sourcing the application. Restore the option to `FALSE` before normal interactive use.

---

## 8. Scientific Interpretation

The computational framework distinguishes:

- Representative point rankings.
- Deterministic outer uncertainty enclosures.
- Sensitivity to alternative model specifications.
- Scenario-conditioned numerical results.
- Conditional simulation-based rank acceptability.

Overlapping score enclosures do not establish a certified preference between the corresponding alternatives.

Similarly, stability under a finite set of perturbations does not imply universal ranking invariance.

The framework supports transparent supplier evaluation and monitoring. It does not claim externally validated predictive performance or portfolio optimality.

---

## 9. Reproducibility

Run these commands from the **repository root**, rather than from this documentation directory. For complete original-study reproduction, including the six α levels and all 5,000 retained simulations:

```bash
Rscript code/FESMADMIII_App.R --original . --output results/reproduced --excel
```

Supplementary analyses:

```bash
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary --excel
```

Excel export requires `openxlsx`. Omit `--excel` for standard-R CSV execution. These destinations separate new outputs from the supplied reference results; repeated runs replace files in the chosen reproduction folders.

The original workbooks include a `Simulation` worksheet containing the retained draws. The interactive application reads those values for the original 10-criterion, 40-supplier cases when up to 1,000 draws are requested. For other cases or larger draw counts, it can generate a different stream. The batch workflow provides an explicit route to replaying the complete reference experiment. Matching a seed or draw count alone does not establish matching random values.

See the [reproduction guide](../docs/Reproduction_Guide.md) for the equivalent RStudio commands and the retained-draw specifications.

The application recomputes probabilities, entropy quantities, weights, scores, bounds and comparison statistics from the supplied numerical inputs. The standalone script renders embedded numerical series; it does not rerun these calculations.

---

## 10. Scientific Attribution

FES-MADM III is developed within the research programme on information-theoretic multicriteria decision analytics at the Department of Physics, Democritus University of Thrace, Greece.

For scientific attribution, archival information, and citation instructions, consult the main repository documentation and the corresponding versioned Zenodo record.

---

## 11. License

The computational implementation is distributed under the MIT License.

See the repository's `LICENSE` file for the applicable terms.


### Worked-example calculations

The supplementary workflow writes `Worked_Example/Entropy_Extrema.csv` for Online Resource 1, Table S19. It uses full-precision raw inputs and exhaustive vertex enumeration for the three-alternative entropy minimum. This instance-specific exact calculation is distinct from the general minimum-entropy lower certificate.

## 12. Version-specific citation

The complete R replication package, version 2.1.1, is archived at [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973). The version 2.0.0 DOI identifies the original archive only. Record the commit as well when using later repository changes.
