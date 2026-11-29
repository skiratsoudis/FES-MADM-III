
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
| `FESMADMIII_Figures_Standalone.R` | Independent Base R script for reproducing Figures 2–13 of the revised manuscript from embedded numerical series. |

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

Open RStudio, navigate to the directory containing the application script, and execute:

```r
source("FESMADMIII_App.R", encoding = "UTF-8")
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

The application processes one scenario workbook per computation.

To reproduce the complete five-scenario numerical study, execute the application separately for each supplied scenario and retain the corresponding result workbooks.

The recommended reference workflow is:

1. Select the scenario Excel workbook.
2. Set the membership level to alpha = 0.60.
3. Set the number of simulation draws to 1,000.
4. Retain the supplied scenario-specific settings and random-seed configuration.
5. Select Compute.
6. Inspect and export the generated results.
7. Repeat for the remaining scenarios.

The reference membership level is a reporting specification rather than a universally optimal parameter.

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

The file `FESMADMIII_Figures_Standalone.R` independently reproduces Figures 2–13 of the revised manuscript.

### 7.1. Requirements

- R version 4.0 or later.
- No additional R packages.
- No external input files.
- No internet connection.

### 7.2. Execution within RStudio

```r
source(
  "FESMADMIII_Figures_Standalone.R",
  encoding = "UTF-8"
)
```

To display an individual figure:

```r
fes_plot(10)
```

To export all supported figures:

```r
fes_plot(
  2:13,
  directory = "fes_figures",
  format = "pdf"
)
```

Supported graphical formats include PDF, PNG, and SVG.

### 7.3. Command-Line Execution

```bash
Rscript FESMADMIII_Figures_Standalone.R fes_figures all
```

### 7.4. Scope of Graphical Reproduction

The standalone script uses numerical series embedded from the reported study results at reporting precision.

It reproduces the manuscript's graphical outputs but does not independently re-estimate the decision model.

For full numerical recomputation, users should execute `FESMADMIII_App.R` using the supplied scenario workbooks.

Figure 1 is the separate methodological workflow diagram and is not generated by this script.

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

## 9. Reproducibility and Computational Audit

For reproducible execution, users should retain:

- The original scenario workbooks.
- Fixed normalization anchors.
- Criterion orientations and preference parameters.
- The selected membership level.
- Scenario-specific configuration settings.
- Simulation draw counts and random seeds.
- R and package version information.
- The corresponding version of the computational implementation.

The numerical application calculates its primary results from the supplied inputs rather than relying on precomputed manuscript rankings.

The separation between numerical computation and graphical reproduction supports independent examination of the framework and transparent interpretation of the reported results.

---

## 10. Scientific Attribution

FES-MADM III is developed within the research programme on information-theoretic multicriteria decision analytics at the Department of Physics, Democritus University of Thrace, Greece.

For scientific attribution, archival information, and citation instructions, consult the main repository documentation and the corresponding versioned Zenodo record.

---

## 11. License

The computational implementation is distributed under the MIT License.

See the repository's `LICENSE` file for the applicable terms.
