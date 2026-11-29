
# FES-MADM III | Computational Results

## 1. Overview

This directory contains the reference computational outputs supporting the revised Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III (FES-MADM III) framework, accompanying the manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

The results document the numerical behavior of the revised framework across five synthetic scenarios, incorporating interval-aware evaluation, entropy-based weighting, supplier ranking, comparative benchmarking, sensitivity analysis, and conditional robustness assessment.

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
- Conditional entropy-based diagnostic (CES).
- Aggregate discrimination index (ADI).
- Individual criterion contributions (ICI).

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

They do not establish unconditional ranking invariance.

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

All reference numerical outputs are associated with the revised computational application:

`../code/FESMADMIII_App.R`

The corresponding input datasets are located in:

`../data/`

To reproduce the reference results:

1. Launch the computational application in RStudio.
2. Import the corresponding scenario input workbook.
3. Select the reference membership level of alpha = 0.60.
4. Set the simulation size to 1,000 realizations.
5. Preserve the supplied scenario-specific parameters and random-seed settings.
6. Execute the complete computational workflow.
7. Export the generated result workbook.
8. Compare the reproduced numerical outputs with the archived reference results.

Computational comparisons should account for numerical precision, software versions, and the prescribed simulation configuration.

---

## 9. Reproduction of Manuscript Figures

Figures 2–13 of the revised manuscript can be reproduced independently using:

`../code/FESMADMIII_Figures_Standalone.R`

The standalone script uses embedded numerical series corresponding to the reported study results.

It reproduces the graphical presentation without independently recomputing the mathematical model.

Full numerical recomputation requires execution of the main analytical application with the corresponding input datasets.

---

## 10. Scientific Interpretation and Limitations

The supplied results are based on synthetic illustrative supplier profiles and hypothetical operating scenarios.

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

For scientific citation, licensing information, and version-specific archival metadata, consult the main repository documentation and the corresponding Zenodo record.
