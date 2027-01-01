
# FES-MADM III | Computational Results

## 1. Overview

This directory contains the reference computational outputs supporting the revised Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III (FES-MADM III) framework, accompanying the manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

The results document the numerical behavior of the revised framework across five synthetic scenarios, incorporating interval-aware evaluation, entropy-based weighting, supplier ranking, comparative benchmarking, sensitivity analysis, and conditional robustness assessment. The five workbooks in this directory retain the original S0–S4 reference outputs. Additional numerical results are supplied under [supplementary/results/](../supplementary/results/), with complete R reproduction instructions in the [reproduction guide](../docs/Reproduction_Guide.md).

---

## 2. Reference Result Workbooks

| Scenario | Description | Result workbook |
| --- | --- | --- |
| S0 | Baseline | `FESMADMIII_S0_Results.xlsx` |
| S1 | Inflation and Market Tightening | `FESMADMIII_S1_Results.xlsx` |
| S2 | Cyber Procurement Disruption | `FESMADMIII_S2_Results.xlsx` |
| S3 | Market Consolidation | `FESMADMIII_S3_Results.xlsx` |
| S4 | Budget Tightening | `FESMADMIII_S4_Results.xlsx` |

Each workbook contains the scenario-specific computational outputs associated with the corresponding input dataset.

---

## 3. Reference Computational Specification

The numerical study comprises:

- 40 illustrative supplier profiles.
- 10 decision criteria.
- Five synthetic operating scenarios.
- Symmetric triangular fuzzy input representations.
- Fixed-affine normalization.
- A reference membership level of alpha = 0.60.
- Six membership levels for alpha-cut sensitivity analysis.
- Eight comparative MCDM specifications.
- 1,000 Monte Carlo realizations per reference scenario.

The reference specification is intended to facilitate reproducible methodological assessment rather than establish universally optimal modeling parameters.

---

## 4. Mathematical and Analytical Outputs

The computational results document the following analytical components.

### 4.1. Supplier Evaluation

- Representative supplier scores.
- Operational supplier rankings.
- Conservative lower and upper score bounds.
- Conservative rank enclosures.
- Pairwise score contributions and ranking relationships.

### 4.2. Criterion-Level Analysis

- Normalized utility intervals.
- Conditional-probability bounds.
- Feasible operational probability representatives.
- Entropy-minimum lower certificates.
- Feasible entropy-minimum candidates.
- Exact bounded-simplex entropy maxima.
- Diversification measures.
- Objective and subjective criterion importance.
- Integrated criterion weights.
- Criterion-level information contributions.

### 4.3. Information-Theoretic Diagnostics

- Marginal and conditional Shannon entropies.
- Joint entropy.
- Mutual information.
- Normalized mutual information (NMI).
- Criteria Effectiveness Score (CES).
- Alternatives Distinction Index (ADI).
- Integrated Criteria Importance (ICI).

These diagnostics are interpreted in accordance with their mathematical definitions and algebraic relationships in the revised manuscript.

---

## 5. Sensitivity Analysis

The computational assessment examines the dependence of supplier rankings and information-theoretic quantities on alternative modeling specifications.

The reported analyses include:

- Alpha-cut sensitivity across the reference membership grid.
- Alternative subjective preference profiles.
- Performance uncertainty-radius variation.
- Alternative feasible probability representatives.
- Normalization and positive-shift sensitivity.
- Individual performance-center perturbations.
- Criterion correlation analysis.

Sensitivity results characterize the behavior of the framework under the prescribed experimental conditions.

They do not establish unconditional ranking invariance. The alpha-grid and performance-radius tests share an interval-width mechanism and provide overlapping sensitivity evidence.

---

## 6. Comparative Benchmarking

The revised computational study includes eight comparator specifications:

1. Matched crisp ES-MADM II core.
2. Entropy-weighted TOPSIS.
3. CRITIC-weighted TOPSIS.
4. Subjectively weighted TOPSIS.
5. TOPSIS with matched integrated weights.
6. Fuzzy TOPSIS.
7. VIKOR.
8. Fuzzy VIKOR.

Comparative outputs include supplier-level scores, rankings, leading alternatives, and rank-agreement measures.

Ranking agreement is assessed using:

- Spearman rank correlation.
- Kendall rank correlation.
- WS ranking similarity coefficient.

The benchmark analysis identifies methodological agreement and divergence without asserting universal superiority of any individual decision rule.

---

## 7. Robustness and Rank Acceptability

The robustness assessment includes deterministic and conditional stochastic experiments.

### 7.1. Deterministic Assessment

- Conservative score and rank enclosures.
- Certified pairwise ranking relationships.
- Supplier-removal experiments.
- Dominated-alternative addition.
- Performance-center perturbations.
- Alternative model specifications.

### 7.2. Conditional Monte Carlo Assessment

- Simulated supplier scores.
- Simulated supplier rankings.
- First-rank frequencies.
- Rank distributions.
- Mean ranks and rank variability.
- Wilson confidence intervals for first-rank frequencies.

Simulation frequencies are conditional on the adopted sampling assumptions and should not be interpreted as empirically estimated probabilities of procurement outcomes.

---

## 8. Reproduction of Computational Results

### 8.1. Original S0–S4 Reference Workbooks

The original reference calculations are implemented in `../code/FESMADMIII_App.R`, with input workbooks in `../data/`.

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

Compare regenerated numerical tables with the supplied workbooks. Allow for floating-point arithmetic and reporting precision; binary workbook identity is not required. The alpha-grid outputs use the membership levels stored in the input settings.

### 8.2. Additional Numerical Results — Version 2.1.1

Additional numerical outputs are directly available in [supplementary/results/](../supplementary/results/). The paths in the following table are relative to `supplementary/`.

| Analysis or material | Principal files |
| --- | --- |
| Consolidated additional numerical results | `results/R2_Analysis.xlsx` and the accompanying CSV files |
| Affine-anchor sensitivity | `results/Anchor_Sensitivity.csv` |
| Independently assigned disruptions | `results/Independent_Shocks.csv`, `results/Independent_Shock_Reference.csv` |
| Original and conflicting-case random-weight references | `results/Random_Weight_Null.csv`, `results/Conflict_Random_Weights.csv` |
| Twenty conflicting-criterion cases and eight comparators | `results/Conflict_Benchmarks.csv`, `results/Conflict_Scores.csv`, `results/Conflict_Correlations.csv` |
| S21–S32 decomposition and integrated weights | `results/S21_S32_Decomposition.csv`, `results/Weight_Amplification.csv` |
| Original scenario structure and severity | `results/Recovered_Centre_Formula.csv`, `results/Recovered_Severity.csv`, `results/Recovered_Scenario_Structure.csv`, `results/Severity_Association.csv` |
| Point selection and certification policy | `results/Crisp_Interval_Decision.csv`, `results/Decision_Rule_Example.csv` |
| Feasible S2 reversal | `results/S2_Feasible_Reversal_Inputs.csv`, `results/S2_Feasible_Reversal_Preferences.csv`, `results/S2_Feasible_Reversal_Scores.csv` |
| Additional input matrices and domains | `results/New_Inputs.xlsx`, `results/App_Compatible_Inputs/` |

The application-compatible workbooks comprise all twenty conflicting cases and the first four independent-disruption cases. The complete design inputs under `supplementary/data/` reproduce all 100 independent cases and all 25,000 random-weight comparisons through the application's `fes_run_supplementary()` function. Add `--excel` to regenerate the 26 additional workbooks.

See the [reproduction guide](../docs/Reproduction_Guide.md) for R commands, distributions, retained design streams, anchors and draw order. The [experiment map](../docs/Experiment_Map.md) links analyses to manuscript locations and outputs. In the complementary-pair cases, CRITIC-TOPSIS gives constant closeness: its unique leader and rank correlations are undefined and represented by empty cells. This corrects the corresponding entries in the earlier supplementary outputs; all other model scores and comparator outcomes are retained.

### 8.3. Interpretation of the Additional Experiments

The anchor grid measures dependence on the declared normalization domain. Independently assigned disruptions remove the original systematic baseline-strength assignment, while retaining the original supplier centres. The conflicting-criterion cases and random-weight references examine the dependence of method concordance on criterion alignment.

High rank agreement does not establish decision accuracy. A difference between crisp and interval point selections demonstrates a methodological consequence, while the certification policy illustrates a sufficient ordering requirement. The stored feasible S2 realization separately demonstrates a reversal under admissible inputs; overlap of outer bounds alone does not establish such a reversal or joint attainability of every enclosed rank.

---

## 9. Reproduction of Manuscript Figures

The complete `../code/FESMADMIII_Figures_Standalone.R` script reproduces **Figures 2–16** from embedded numerical series, without additional packages, input workbooks or a network connection. It requires R version 4.0 or later.

Open the R file in RStudio and click **Source**. All fifteen figures are drawn in the **Plots** pane, with progress in the console. The last displayed image is Figure 16; use the Plots Back/Forward arrows for the preceding images. From the repository root, the equivalent command is:

```r
source("code/FESMADMIII_Figures_Standalone.R", encoding="UTF-8")
```

Use `fes_plot(14)` to display one figure or `fes_show_all()` to display the series again. Figure 1 is the separate methodological workflow diagram.

For all fifteen PDF figures:

```r
fes_export(directory="fes_figures_2_16", format="pdf")
```

`fes_export(format="all", dpi=300)` produces **45 files**: fifteen PDF, fifteen PNG and fifteen SVG exports. SVG requires Cairo support. Progress and the absolute output path are printed during export.

The plotting script renders the reported results without re-estimating the mathematical model. Numerical recomputation follows the original and additional workflows described in Section 8.

---

## 10. Scientific Interpretation and Limitations

The supplied results are based on synthetic illustrative supplier profiles, assumed weights and radii, and hypothetical operating scenarios. No practitioner or out-of-sample validation is available.

They support methodological assessment, numerical verification, comparative evaluation, and computational reproducibility.

The reported point rankings must be distinguished from conservative uncertainty enclosures and conditional simulation-based rank-acceptability measures.

The results do not constitute:

- Empirical validation of actual supplier performance.
- Predictions of realized procurement outcomes.
- Unconditional guarantees of ranking stability.
- Certification of portfolio optimality.
- Evidence of universal methodological superiority.

Practical application requires independently validated data, justified decision preferences, and appropriate operational constraints.

---

## 11. Scientific Attribution and Archival Information

These computational outputs form part of the reproducibility package of the FES-MADM III framework, developed within the research programme on information-theoretic multicriteria decision analytics at the Department of Physics, Democritus University of Thrace, Greece.

The complete R replication package, version 2.1.1, is archived at [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973). The version 2.0.0 DOI identifies the original archive only. Record the commit as well when using later repository changes.
