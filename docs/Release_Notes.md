
# FES-MADM III | Release Notes

## Version 2.1.1 — Integrated R Reproduction

The application now includes the `fes_run_supplementary()` batch entry point, using the existing mathematical engine for the additional numerical experiments. The complete numerical inputs and retained stochastic design draws are distributed directly under `supplementary/data/`; outputs and application-compatible workbooks are under `supplementary/results/`. The public software consists of the application and the standalone Figures 2–16 R script. See [Reproduction_Guide.md](Reproduction_Guide.md) for CSV execution, Excel regeneration and RStudio usage.

In the complementary-pair benchmark, CRITIC-TOPSIS produces constant closeness of 0.5 and therefore no discriminating ranking. The current comparison table marks its unique leaders and rank correlations undefined, correcting the earlier rounding-sensitive statistics. Other comparator results and the FES-MADM III rankings are retained. Figure 16 identifies this comparator as undefined for that design.

The complete R replication package, version 2.1.1, is archived at [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973). The version 2.0.0 DOI identifies the original archive only. Record the commit as well when using later repository changes.

---

## Version 2.0.0 — Major Scientific and Computational Revision

### Overview

Version 2.0.0 represents a substantial scientific, mathematical, and computational advancement of the Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III (FES-MADM III) framework.

This version accompanies the revised scientific manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

The revised implementation establishes an integrated interval-aware decision architecture, combining mathematical entropy certificates, constrained probability representations, information-driven weighting, uncertainty-aware ranking, comparative benchmarking, and multidimensional robustness assessment.

---

## 1. Mathematical and Methodological Advancements

The revised framework introduces significant enhancements to the underlying decision architecture:

- Fixed-affine normalization of heterogeneous benefit and cost criteria.
- Systematic propagation of fuzzy alpha-cut intervals.
- Sharp marginal conditional-probability bounds.
- Bounded-simplex probability enclosures.
- Exact bounded-simplex entropy maximization.
- Certified lower bounds for minimum entropy.
- Feasible entropy-minimum candidates and certificate-gap assessment.
- Refined objective and subjective criterion-weight integration.
- Constrained operational probability and weight representatives.
- Conservative alternative-score and rank enclosures.
- Certified pairwise ordering relationships.
- Explicit characterization of information-theoretic diagnostic dependencies.

These advancements extend the analytical framework from representative ranking generation toward mathematically structured uncertainty characterization and information-driven decision assessment.

---

## 2. New Computational Environment

The previous computational implementation has been replaced by a redesigned analytical application:

`FESMADMIII_App.R`

The application integrates:

- A self-contained mathematical computational engine.
- An interactive RStudio-based analytical environment.
- Structured Excel scenario input processing.
- Interval probability and entropy calculations.
- Integrated multicriteria evaluation.
- Supplier-score and ranking synthesis.
- Criterion-level information-theoretic analysis.
- Comparative benchmarking.
- Sensitivity and robustness experiments.
- Conditional Monte Carlo rank-acceptability analysis.
- Interactive numerical tables and graphical representations.
- Excel, CSV, PNG, and ZIP exports.

The revised computational architecture facilitates independent execution, methodological investigation, and adaptation to alternative multicriteria decision problems.

---

## 3. Expanded Sensitivity and Robustness Analysis

Version 2.0.0 incorporates a multidimensional analytical assessment covering:

- Six-level alpha-cut sensitivity analysis.
- Alternative subjective preference profiles.
- Performance uncertainty-radius variation.
- Alternative normalization specifications.
- Positive-shift sensitivity.
- Alternative operational probability representatives.
- Individual performance-center perturbations.
- Supplier-removal experiments.
- Dominated-alternative addition.
- Conditional Monte Carlo rank-acceptability analysis.
- Criterion correlation analysis.
- Conservative score and rank uncertainty assessment.

The integration of deterministic and conditional stochastic assessments provides complementary perspectives on decision stability, methodological sensitivity, and uncertainty exposure.

---

## 4. Comparative Benchmarking

The revised computational framework includes eight comparator specifications:

1. Matched crisp ES-MADM II core.
2. Entropy-weighted TOPSIS.
3. CRITIC-weighted TOPSIS.
4. Subjectively weighted TOPSIS.
5. TOPSIS with matched integrated weights.
6. Fuzzy TOPSIS.
7. VIKOR.
8. Fuzzy VIKOR.

Comparative assessment is supported by supplier-level results, ranking-agreement measures, and methodological divergence analysis.

Spearman rank correlation, Kendall rank correlation, and the WS similarity coefficient provide complementary measures of ranking correspondence.

---

## 5. Revised Scenario Input Architecture

The five scenario workbooks have been updated to support the revised mathematical and computational framework.

| Scenario | Input workbook |
| --- | --- |
| S0 — Baseline | `FESMADMIII_S0_INPUT.xlsx` |
| S1 — Inflation and Market Tightening | `FESMADMIII_S1_INPUT.xlsx` |
| S2 — Cyber Procurement Disruption | `FESMADMIII_S2_INPUT.xlsx` |
| S3 — Market Consolidation | `FESMADMIII_S3_INPUT.xlsx` |
| S4 — Budget Tightening | `FESMADMIII_S4_INPUT.xlsx` |

The updated input architecture incorporates central performance matrices, uncertainty radii, criterion orientations, subjective preference parameters, fixed normalization anchors, alternative preference profiles, and computational settings.

The controlled synthetic scenario datasets facilitate systematic numerical investigation and reproducible methodological comparison.

---

## 6. Expanded Computational Results

The previous consolidated result workbook has been replaced by five structured scenario-specific computational result workbooks.

The revised outputs include:

- Representative scores and rankings.
- Conservative score and rank enclosures.
- Criterion-level entropy certificates.
- Conditional-probability bounds.
- Objective, subjective, and integrated weights.
- Information-theoretic diagnostics.
- Alpha-grid sensitivity results.
- Comparative benchmark results.
- Alternative model specifications.
- Performance perturbation results.
- Supplier-set sensitivity results.
- Conditional rank-acceptability measures.
- Simulation-level scores and rankings.

The expanded result architecture strengthens computational traceability and supports detailed examination of the framework's numerical behavior.

---

## 7. Standalone Graphical Reproduction

A dedicated graphical reproduction module has been introduced:

`FESMADMIII_Figures_Standalone.R`

The script independently reproduces Figures 2–13 of the associated scientific manuscript using embedded numerical series corresponding to the reported results.

Supported graphical formats include PDF, PNG, and SVG.

The separation between numerical recomputation and graphical reproduction facilitates efficient scientific verification and dissemination.

---

## 8. Scientific Documentation

The repository documentation has been comprehensively revised to reflect the updated mathematical architecture and computational functionality.

Updated documentation includes:

- Main repository README.
- Computational implementation and user guide.
- Scenario input documentation.
- Computational result documentation.
- Methodological framework summary.
- Version history and release documentation.

The updated materials provide a structured foundation for scientific reuse, methodological inspection, and long-term computational reproducibility.

---

## 9. Scientific Significance

Version 2.0.0 strengthens the integration of information theory, fuzzy multicriteria decision analysis, interval uncertainty propagation, and robustness-oriented operational research.

The revised architecture enables decision-makers and researchers to examine representative rankings alongside mathematically certified uncertainty information, criterion-level informational contributions, and structured sensitivity assessments.

Its general mathematical formulation provides a transferable foundation for applications in procurement analytics, supply chain resilience, resource prioritization, engineering evaluation, risk-informed planning, and other complex multicriteria decision environments.

---

## 10. Version Compatibility and Scientific Archiving

Version 2.0.0 introduces substantive changes to the mathematical implementation, computational architecture, input schema, and analytical outputs.

The corresponding input datasets, executable scripts, and reference result workbooks should therefore be used together when reproducing the revised numerical study.

Historical releases remain available to preserve scientific traceability and the methodological evolution of the framework.

Version-specific archival and citation information is provided through the corresponding GitHub release and Zenodo record.

---

## Historical Releases

### Version 1.0.1 — Metadata Synchronization Release

Follow-up release supporting repository metadata synchronization and permanent scientific archiving through Zenodo.

### Version 1.0.0 — Initial Public Reproducibility Release

Initial public computational package of the FES-MADM III framework, including:

- Five structured scenario datasets.
- Original R-based Decision Studio.
- Consolidated computational results.
- Supporting methodological documentation.

---

## Scientific Attribution

Department of Physics

Democritus University of Thrace (DUTH)

Greece

FES-MADM III Research Framework
