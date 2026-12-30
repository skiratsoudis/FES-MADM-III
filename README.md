# FES-MADM III

## Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III


**Original v2.0.0 archival DOI**

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24664497.svg)](https://doi.org/10.5281/zenodo.24664497)


**An interval-aware information-theoretic framework for advanced multicriteria decision analysis under uncertainty**

![Replication Package](https://img.shields.io/badge/Replication_package-2.1.0-blue)
![Language](https://img.shields.io/badge/Language-R-276DC3)
![Python](https://img.shields.io/badge/Supplementary_analysis-Python-3776AB)
![License](https://img.shields.io/badge/License-MIT-green)
![Research](https://img.shields.io/badge/Research-Information%20Theory-purple)
![Methodology](https://img.shields.io/badge/Methodology-Fuzzy%20MCDM-orange)
![Reproducibility](https://img.shields.io/badge/Research-Reproducibility-teal)

**Department of Physics | Democritus University of Thrace (DUTH) | Greece**

---

## Supplementary Computational Package — Version 2.1.0

[**Download the complete v2.1.0 replication package**](FESMADMIII_v2.1.0_Public.zip?raw=true)

Version 2.1.0 supplies the additional synthetic experiments, complete numerical results, input workbooks, executable analysis and Figures 14–16 accompanying the manuscript. The package is self-contained and includes the original R implementation and S0–S4 reference materials under `original_R1/`.

The existing repository directories retain the original R workflow. The standalone R plotting script reproduces all Figures 2–16. The additional analyses and their execution instructions are contained in the ZIP. Its extraction creates `FESMADMIII_v2.1.0_Public/`.

The DOI above identifies the original v2.0.0 archive. It must not be interpreted as an archival identifier for the v2.1.0 supplementary package.

---

## Overview

FES-MADM III is an advanced information-theoretic multicriteria decision-making framework developed to support mathematically structured, uncertainty-aware, and transparent decision analysis in complex environments.

The framework integrates fuzzy input representation, interval probability modeling, Shannon entropy, constrained optimization, integrated criterion weighting, uncertainty-aware ranking, and multidimensional robustness assessment within a unified computational architecture.

Its distinctive methodological contribution lies in extending conventional point-based multicriteria evaluation through the systematic integration of representative rankings, mathematical entropy certificates, conservative uncertainty enclosures, and information-theoretic diagnostics.

FES-MADM III provides a comprehensive analytical environment for examining both decision outcomes and the informational mechanisms through which they are generated. The numerical study is methodological and uses synthetic supplier profiles; it does not establish empirical supplier quality or comparative selection accuracy.

This repository contains the computational research package accompanying the scientific manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

---

## 1. Scientific Contributions

### Interval-Aware Decision Architecture

- Systematic propagation of fuzzy alpha-cut intervals.
- Fixed-affine normalization of heterogeneous decision criteria.
- Sharp marginal conditional-probability bounds.
- Bounded-simplex probability enclosures.
- Structured representation of decision uncertainty.

### Information-Theoretic Assessment

- Exact entropy maximization over bounded probability simplexes.
- Certified lower bounds for minimum entropy.
- Feasible entropy-minimum candidates and certificate-gap assessment.
- Entropy-based criterion discrimination.
- Integration of objective and subjective criterion importance.
- Criterion-level informational contribution analysis.

### Uncertainty-Aware Ranking

- Constrained operational probability and weight representatives.
- Representative multicriteria scores and rankings.
- Conservative score and rank enclosures.
- Certified pairwise ordering relationships.
- Identification of stable leading alternatives.

### Robustness and Decision Intelligence

- Multidimensional sensitivity analysis.
- Comparative MCDM benchmarking.
- Normalization and preference sensitivity.
- Alternative-set stability and rank-reversal assessment.
- Conditional Monte Carlo rank-acceptability analysis.
- Information-theoretic interpretation of decision behavior.

The integration of these components establishes a coherent mathematical and computational architecture for multicriteria evaluation under imprecise information.

---

## 2. Methodological Architecture

```mermaid
flowchart TD
    A["Decision Problem and Fuzzy Inputs"]
    B["Alpha-Cut Interval Representation"]
    C["Fixed-Affine Normalization"]
    D["Sharp Marginal Probability Bounds"]
    E["Bounded-Simplex Enclosures"]
    F["Entropy Certificates and Diversification"]
    G["Integrated Criterion Weighting"]
    H["Feasible Operational Representatives"]
    I["Representative Scores and Rankings"]
    J["Conservative Score and Rank Enclosures"]
    K["Information-Theoretic Diagnostics"]
    L["Sensitivity, Benchmarking and Robustness"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    E --> H
    G --> H
    H --> I
    E --> J
    G --> J
    H --> K
    I --> L
    J --> L
    K --> L
```

The framework preserves the distinction between exact bounded-simplex results, certified conservative bounds, feasible operational representatives, and conditional stochastic assessments.

For a detailed methodological overview, consult:

[Methodological Framework](docs/Methodology_Summary.md)

---

## 3. FES-MADM III Decision Studio

### Integrated Computational Environment

The revised framework is implemented through:

`code/FESMADMIII_App.R`

The application provides an interactive analytical environment integrating the mathematical engine, computational experiments, visualization, and structured result exports.

### Core Functionalities

| Analytical component | Functionality |
| --- | --- |
| Input processing | Structured Excel scenario datasets |
| Fuzzy representation | Alpha-cut interval calculations |
| Normalization | Fixed-affine and comparative specifications |
| Probability modeling | Conditional probabilities and bounded simplexes |
| Entropy analysis | Entropy certificates and diversification |
| Weighting | Objective and subjective importance integration |
| Ranking | Representative scores and uncertainty enclosures |
| Diagnostics | Information-theoretic analytical measures |
| Benchmarking | Eight comparative MCDM specifications |
| Robustness | Deterministic and conditional stochastic experiments |
| Visualization | Interactive analytical charts and tables |
| Export | Excel, CSV, PNG, and ZIP |

The application operates locally within RStudio and provides a computational environment for reproducible numerical experimentation.

---

## 4. Repository Architecture

The original R implementation, reference inputs and numerical outputs remain in the directories below. The supplementary ZIP provides a separate, self-contained execution environment for the additional experiments.


### Repository Navigation

| Location | Description |
| --- | --- |
| [code/](code/) | Executable computational implementation and user guide |
| [data/](data/) | Structured scenario datasets and modeling parameters |
| [results/](results/) | Reference numerical results and robustness analyses |
| [docs/](docs/) | Scientific, methodological, and version-specific documentation |
| [verification/](verification/) | Independent constrained optimization verification and reproducibility materials |
| [FESMADMIII_v2.1.0_Public.zip](FESMADMIII_v2.1.0_Public.zip?raw=true) | Complete v2.1.0 computational package, including the original implementation and additional experiments |

---

## 5. Numerical Evaluation Framework

The reference numerical study employs a controlled multi-scenario experimental architecture designed to investigate the mathematical properties, computational behavior, and comparative performance of FES-MADM III.

| Parameter | Reference specification |
| --- | --- |
| Supplier profiles | 40 |
| Decision criteria | 10 |
| Operating scenarios | 5 |
| Fuzzy representation | Symmetric triangular fuzzy numbers |
| Reference normalization | Fixed-affine normalization |
| Reference membership level | Alpha = 0.60 |
| Membership-level grid | 0.00, 0.20, 0.40, 0.60, 0.80, 1.00 |
| Comparator specifications | 8 |
| Monte Carlo realizations | 1,000 per reference scenario |

### Scenario Configuration

| Scenario | Operating environment |
| --- | --- |
| S0 | Baseline |
| S1 | Inflation and Market Tightening |
| S2 | Cyber Procurement Disruption |
| S3 | Market Consolidation |
| S4 | Budget Tightening |

The controlled synthetic scenario architecture facilitates systematic methodological investigation, transparent comparison of alternative specifications, and reproducible assessment under different hypothetical operating conditions.

---

### Additional Synthetic Experiments

| Experiment | Specification and principal result |
| --- | --- |
| Affine-anchor sensitivity | Nine coverage/padding settings; six of eight alternatives to (2, 0.10) select S32 in S2, while all nine retain S21 in the other original scenarios |
| Independently assigned disruptions | 100 cases with independent criterion–supplier severities and radius multipliers, generated without baseline-strength assignment; S21 leads 96 cases and S32 four |
| Original random-weight reference | 1,000 Dirichlet weight vectors per scenario; median Spearman agreement 0.9560–0.9618 |
| Conflicting-criterion benchmark | Twenty forty-supplier cases with five complementary criterion pairs, all eight comparators and 1,000 reference weight vectors per case; pooled median random-weight agreement 0.0623 |
| Point-selection consequences | The interval representative and matched crisp core select different first-ranked suppliers in two conflicting-criterion cases |
| Criterion decomposition | Signed S21–S32 contributions and the amplification or suppression of declared importance, including X5 |
| Scenario construction | Disclosed original centre transformations, common severity values and radius factors; the historical generation seed and contemporaneous design rationale are not documented |
| Decision consequences | An explicit sufficient-certification policy and a feasible underlying S2 realization reversing the representative ordering |

The original shifted-ratio experiments select S32 in 35 runs and S04 in five; S21 leads none of the forty runs. High concordance on the aligned original criteria is interpreted against the random-weight reference rather than as evidence of superiority. The independent disruptions remain synthetic stress experiments, and the conflicting benchmark tests sensitivity to criterion conflict and aggregation conventions.

The package README documents distributions, retained PCG64 seeds, anchor construction and random-stream order. No additional case is filtered to obtain a preferred leader or correlation. Twenty conflicting cases and the first four independent-disruption cases are supplied as application-compatible workbooks; all 100 independent cases are reproducible from the disclosed seed. `docs/Experiment_Map.md` inside the package maps analyses to manuscript locations and output files.

---

## 6. Information-Theoretic Decision Analytics

FES-MADM III complements conventional multicriteria ranking with a structured examination of the underlying informational architecture.

The analytical components include:

- Marginal and conditional Shannon entropies.
- Joint entropy.
- Mutual information.
- Normalized mutual information (NMI).
- Criterion diversification.
- Integrated Criteria Importance (ICI).
- CES and ADI diagnostics.

These quantities characterize the relationship between criterion-level discriminatory information, integrated weighting, and aggregate decision outcomes.

Their mathematical relationships are explicitly recognized, supporting coherent interpretation of the underlying decision structure.

---

## 7. Comparative Benchmarking

The framework incorporates eight comparator specifications:

1. Matched crisp ES-MADM II core.
2. Entropy-weighted TOPSIS.
3. CRITIC-weighted TOPSIS.
4. Subjectively weighted TOPSIS.
5. TOPSIS with matched integrated weights.
6. Fuzzy TOPSIS.
7. VIKOR.
8. Fuzzy VIKOR.

Comparative assessment includes supplier-level scores, rankings, leading alternatives, and ranking-agreement measures.

Ranking correspondence is examined through Spearman rank correlation, Kendall rank correlation, and the WS similarity coefficient.

This comparative architecture facilitates investigation of the influence of alternative information, weighting, normalization, and aggregation mechanisms on multicriteria decision outcomes.

---

## 8. Sensitivity and Robustness Assessment

FES-MADM III integrates deterministic uncertainty characterization with structured sensitivity and conditional stochastic assessment.

| Analytical dimension | Implemented assessment |
| --- | --- |
| Fuzzy uncertainty | Alpha-cut sensitivity |
| Subjective preferences | Alternative importance profiles |
| Performance uncertainty | Uncertainty-radius multipliers |
| Normalization | Alternative rules and positive-shift sensitivity |
| Operational representation | Alternative feasible representatives |
| Performance sensitivity | Individual performance-center perturbations |
| Alternative-set stability | Supplier removal and dominated-alternative addition |
| Conditional stochastic robustness | Monte Carlo rank-acceptability analysis |
| Deterministic uncertainty | Conservative score and rank enclosures |
| Criterion information structure | Entropy and correlation analysis |

The combined analytical architecture supports the identification of stable decision options, uncertainty-sensitive alternatives, influential criteria, and mathematically supported comparative preferences.

A particularly important methodological feature is the distinction between representative first-ranked alternatives, stable leading groups, and certified ordering relationships.

---

## 9. Quick Start

### Step 1 — Download the Computational Package

Download the repository or clone it using:

```bash
git clone https://github.com/skiratsoudis/FES-MADM-III.git
```

### Step 2 — Install the Required R Packages

Open RStudio and execute:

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

### Step 3 — Launch FES-MADM III

From the repository root, execute:

```r
source("code/FESMADMIII_App.R", encoding = "UTF-8")
```

The analytical application launches through RStudio's local Shiny window integration.

### Step 4 — Execute the Computational Analysis

1. Select an Excel scenario workbook from `data/`.
2. Select the membership level.
3. Specify the number of simulation draws.
4. Retain the reference scenario configuration for numerical reproduction.
5. Select Compute.
6. Inspect and export the computational results.

For reproduction of the reference numerical study, use alpha = 0.60 and 1,000 simulation realizations, preserving the supplied scenario-specific settings.

The application processes one scenario workbook per computation.

Repeat the procedure for all five scenarios to reproduce the complete reference numerical study.

Detailed instructions:

[Computational Implementation and User Guide](code/README.md)

---

### Additional Experiments — Python Workflow

Download and extract [FESMADMIII_v2.1.0_Public.zip](FESMADMIII_v2.1.0_Public.zip?raw=true). From the extracted `FESMADMIII_v2.1.0_Public` directory, using Python 3.12, execute:

```bash
python -m pip install -r requirements.txt
python code/fes_r2_analysis.py --source original_R1 --output results
python code/generate_recovered_originals.py
python code/export_workbooks.py --results results
python code/reproduce_figures.py --results results --output figures
```

These commands reproduce the additional numerical analyses, reconstruct the disclosed original scenario rules, regenerate the Excel workbooks from typed numerical records and reproduce Figures 14–16. R is not required for this workflow. The original R application can load the supplied workbooks in `results/App_Compatible_Inputs/`; its mathematical implementation and original reference data are retained in `original_R1/`.

The package README also documents optional R utilities for Excel export and comparison-only copies of the original inputs. Dependency versions are recorded in `requirements.txt` and `environment_versions.json`.

---

## 10. Standalone Graphical Reproduction

The complete script `code/FESMADMIII_Figures_Standalone.R` reproduces **Figures 2–16** using standard R, version 4.0 or later. No additional packages, input workbooks, Python or network connection are required. The same script is included under `code/` and `original_R1/code/` in the supplementary ZIP. Figure 1 is the separate methodological workflow diagram.

| Figures | Content |
| --- | --- |
| 2–13 | Original score, weight, diagnostic, sensitivity, comparator and uncertainty plots |
| 14 | Affine-anchor sensitivity of the signed S2 score gap |
| 15 | S21–S32 criterion contributions and X5 integrated weights |
| 16 | Random-weight reference distributions and conflicting-case comparator agreement |

### Display in RStudio

Open the complete R script and click **Source**. All fifteen figures are drawn in the **Plots** pane, with progress shown in the console. The last displayed image is Figure 16; use the Plots Back/Forward arrows for the preceding images. The equivalent source command is:

```r
source("code/FESMADMIII_Figures_Standalone.R", encoding="UTF-8")
```

Use `fes_plot(14)` for an individual figure, or `fes_show_all()` to display the series again. `fes_plot()` previews Figure 2. To import the functions without previews, set `options(fes.figures.display_on_source=FALSE)` before Source.

### Export All Fifteen Figures

```r
fes_export(directory="fes_figures_2_16", format="pdf")
```

This writes **15 PDF files**, showing progress and the absolute output path. `fes_export(format="all", dpi=300)` writes **45 files**: fifteen PDF, fifteen PNG and fifteen SVG exports. For 600-dpi PNGs, use `fes_export(format="png", dpi=600)`. SVG requires Cairo support.

### Command-Line Export

```bash
Rscript code/FESMADMIII_Figures_Standalone.R fes_figures_2_16 pdf
```

All plotted numerical series are embedded. Figure 16 includes all 5,000 original-scenario and 20,000 conflicting-case random-weight observations, stored losslessly in compact form. The script renders study results; model execution is provided by the corresponding computational workflows. `code/reproduce_figures.py` in the supplementary package remains an alternative for Figures 14–16.

---

## 11. Scientific and Operational Applicability

The general mathematical formulation of FES-MADM III provides a transferable analytical foundation for complex multicriteria decision problems across diverse scientific and operational domains.

Potential application areas include:

- Strategic sourcing and procurement analytics.
- Supplier evaluation and monitoring.
- Supply chain resilience.
- Logistics and operational planning.
- Engineering and infrastructure evaluation.
- Risk-informed decision-making.
- Resource allocation and prioritization.
- Project evaluation and investment prioritization.
- Human resource management.
- Strategic and organizational decision support.

The modular computational architecture facilitates adaptation to application-specific performance measurements, preference parameters, uncertainty representations, and operational requirements.

By integrating representative rankings with entropy certificates, conservative uncertainty enclosures, and structured robustness assessments, FES-MADM III provides an analytical foundation for transparent, interpretable, and mathematically supported decision-making.

Empirical applications can build upon this foundation using independently validated datasets and context-specific parameterization.

---

## 12. Reproducibility and Open Research

The repository is structured to facilitate:

- Independent numerical recomputation.
- Transparent examination of modeling assumptions.
- Reproduction of reference computational outputs.
- Methodological benchmarking.
- Structured sensitivity experimentation.
- Graphical reproduction.
- Scientific reuse and methodological extension.

For reproducible execution, the original scenario workbooks, normalization anchors, computational settings, random-seed configuration, and software environment should be preserved.

The scenario-specific reference outputs provide a structured basis for comparison with independently reproduced numerical results.

The computational materials support transparent scientific investigation and further development of information-theoretic multicriteria decision methodologies.

### Independent Entropy-Bound Verification

Supplementary computational verification is available in the [verification directory](verification/README.md).

The assessment covers 50 criterion-specific bounded probability simplexes reconstructed from the reporting-precision supplementary inputs across five synthetic scenarios at alpha = 0.60. It comprises:

- Sequential Least-Squares Programming (SLSQP) verification of the maximum Shannon entropy.
- HiGHS linear programming verification of the chord-based lower entropy certificate.
- Exhaustive vertex enumeration for the three-alternative worked example.

The recorded numerical results show successful SLSQP convergence in all 50 cases and maximum absolute discrepancies in normalized entropy of 1.07 × 10⁻¹² and 3.33 × 10⁻¹⁶ for the maximum and lower certificate, respectively. Full results and the tested software environment are provided in [verification_summary.txt](verification/verification_summary.txt) and the associated CSV files.

The verification package is self-contained and uses Python, NumPy, and SciPy. To reproduce the supplementary checks, execute the following commands from the repository root:

```bash
cd verification
python -m pip install numpy scipy
python verify_entropy_bounds.py
```

The script uses the included [verification_inputs.json](verification/verification_inputs.json); no Word manuscript or supplementary document is required. Detailed scope, dependencies, and reproduction instructions are provided in [README.txt](verification/README.txt).

Verification of the linear lower certificate does not establish the exact global minimum of Shannon entropy for the general 40-alternative problems. The exhaustive minimum-entropy verification is limited to the small worked example. The numerical comparisons are performed in floating-point arithmetic and do not constitute directed-rounding interval certificates.

The verification materials complement the original v2.0.0 archive and are also included under `original_R1/verification/` in the v2.1.0 supplementary package. The v2.0.0 DOI identifies the original archival release.

The study uses synthetic data, assumed weights and radii, and constructed scenario magnitudes. No practitioner or out-of-sample validation is available. Deterministic outer bounds can be conservative; overlap alone proves neither reversibility nor joint attainability of the enclosed ranks. Monte Carlo rank frequencies depend on the stipulated sampling law and are not empirical supplier-success probabilities or fuzzy membership grades.

---

## 13. Version History and Scientific Archiving

### Version 2.1.0 — Supplementary Synthetic Experiments

The [complete computational package](FESMADMIII_v2.1.0_Public.zip?raw=true) adds affine-anchor sensitivity, independent disruptions, conflicting-criterion and random-weight benchmarks, disclosed original scenario rules, S21–S32 decomposition, weight analysis, decision examples and Figures 14–16. It retains the original mathematical implementation and reference numerical data and includes a standalone R script covering Figures 2–16. Its own README, experiment map and release notes are included in the ZIP.

The existing v2.0.0 DOI does not identify this supplementary package. Until a version-specific archival identifier is assigned, the uploaded package is identified by [commit 4bbffce](https://github.com/skiratsoudis/FES-MADM-III/commit/4bbffce96a3e8f37ada60d821700614873961e66).

### Version 2.0.0 — Original Archival Release

Major mathematical, scientific, and computational revision introducing the interval entropy certificate architecture, expanded uncertainty-aware ranking, comparative benchmarking, and multidimensional robustness assessment.

**Version-specific archival DOI:**

[10.5281/zenodo.24664497](https://doi.org/10.5281/zenodo.24664497)

Supplementary entropy-bound verification materials are available in the [verification directory](verification/) and in the v2.1.0 package.

### Version 1.0.1

Metadata synchronization and scientific archival release.

### Version 1.0.0

Initial public computational reproducibility release.

### Historical Archival Record

[10.5281/zenodo.19651093](https://doi.org/10.5281/zenodo.19651093)

### Release Documentation

[Detailed Release Notes](docs/Release_Notes.md)

---

## 14. Scientific Attribution

FES-MADM III forms part of the research programme on advanced information-theoretic multicriteria decision-making methodologies developed at:

**Department of Physics**

**Democritus University of Thrace (DUTH)**

**Greece**

The framework contributes to the integration of fuzzy decision analysis, Shannon information theory, interval uncertainty characterization, constrained optimization, and robustness-oriented operational research.

---

## 15. Citation

Cite the computational version used in the analysis.

**Original implementation and reference numerical materials — version 2.0.0:**

[10.5281/zenodo.24664497](https://doi.org/10.5281/zenodo.24664497)

**Additional synthetic experiments — version 2.1.0:**

Use the version-specific archival identifier once assigned. Until then, identify [commit 4bbffce](https://github.com/skiratsoudis/FES-MADM-III/commit/4bbffce96a3e8f37ada60d821700614873961e66), which contains [FESMADMIII_v2.1.0_Public.zip](FESMADMIII_v2.1.0_Public.zip). The original DOI must not be used to imply that the additional package is contained in the v2.0.0 archive. Software citation metadata for the additional package are included in its `CITATION.cff`.

When using the entropy-bound verification materials, identify the computational version or commit containing those files. Historical releases remain available to preserve reproducible attribution.

---

## 16. License

The computational implementation is distributed under the MIT License.

See the [LICENSE](LICENSE) file for the applicable terms.

---

## Research Perspective

FES-MADM III advances the integration of information theory and fuzzy multicriteria decision analysis through an explicit interval-aware mathematical and computational architecture.

Its scientific contribution lies in extending conventional ranking generation toward a structured characterization of decision uncertainty, informational discrimination, methodological sensitivity, and comparative decision stability.

The framework provides a mathematically grounded and computationally accessible foundation for further research in information-theoretic decision analytics, robust multicriteria evaluation, uncertainty quantification, and scenario-based decision support.

**From information to uncertainty-aware decisions.**
