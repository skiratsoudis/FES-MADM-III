
# FES-MADM III

### Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III

**An interval-aware, information-theoretic framework for multicriteria decision analysis under uncertainty**

![Version](https://img.shields.io/badge/Version-2.0.0-blue)
![Language](https://img.shields.io/badge/Language-R-276DC3)
![License](https://img.shields.io/badge/License-MIT-green)
![Framework](https://img.shields.io/badge/Framework-MCDM-orange)
![Research](https://img.shields.io/badge/Research-Information%20Theory-purple)

**Institution:** Department of Physics, Democritus University of Thrace (DUTH), Greece

**Historical DOI Archive:** https://doi.org/10.5281/zenodo.19651093

---

## Overview

FES-MADM III (Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III) is an advanced information-theoretic multicriteria decision-analytics framework developed to support mathematically structured, uncertainty-aware, and transparent decision-making in complex environments.

The framework integrates fuzzy input representation, interval probability modeling, entropy-based criterion assessment, constrained optimization, integrated weighting, and multidimensional robustness analysis within a unified computational architecture.

Its distinctive methodological contribution lies in extending conventional point-based decision analysis through the systematic integration of representative rankings, mathematical entropy certificates, conservative uncertainty enclosures, and information-theoretic diagnostics.

FES-MADM III provides a structured analytical environment for examining both decision outcomes and the informational conditions under which they are generated.

This repository contains the computational reproducibility package accompanying the scientific manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

---

## 1. Scientific Contributions

The methodological architecture of FES-MADM III encompasses the following principal contributions.

### Interval-Aware Decision Analysis

- Systematic propagation of fuzzy alpha-cut intervals throughout the decision workflow.
- Fixed-affine normalization of heterogeneous benefit and cost criteria.
- Sharp marginal conditional-probability bounds.
- Bounded-simplex probability enclosures.

### Information-Theoretic Assessment

- Exact entropy maximization over bounded probability simplexes.
- Certified lower bounds for minimum entropy.
- Feasible minimum-entropy candidates and certificate-gap assessment.
- Entropy-based criterion discrimination and objective weighting.
- Integration of objective and subjective criterion importance.

### Uncertainty-Aware Ranking

- Constrained operational probability and weight representatives.
- Representative multicriteria scores and rankings.
- Conservative score and rank enclosures.
- Certified pairwise ordering relationships.
- Distinction between stable leading alternatives and mathematically certified preferences.

### Robustness and Methodological Transparency

- Structured sensitivity analysis across multiple modeling dimensions.
- Comparative evaluation against established MCDM methods.
- Supplier-set sensitivity and rank-reversal assessment.
- Conditional Monte Carlo rank-acceptability analysis.
- Explicit interpretation of information-theoretic diagnostic relationships.

The integration of these components establishes a coherent decision architecture that combines operational interpretability with mathematical uncertainty characterization.

---

## 2. Mathematical Architecture

The computational workflow comprises the following interconnected analytical stages:

```mermaid
flowchart TD
    A["Decision Problem and Fuzzy Inputs"]
    B["Alpha-Cut Interval Representation"]
    C["Fixed-Affine Normalization"]
    D["Conditional-Probability Bounds"]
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
    I --> K
    I --> L
    J --> L
    K --> L
```

The workflow distinguishes exact bounded-simplex extrema, certified conservative bounds, feasible operational representatives, and conditional simulation-based assessments.

Detailed mathematical documentation is provided in:

[Methodological Framework](Methodology_Summary.md)

---

## 3. Computational Architecture

The repository provides two complementary computational components.

### FES-MADM III Decision Studio

`code/FESMADMIII_App.R`

A self-contained R-based analytical application integrating:

- Mathematical model execution.
- Interactive analytical interface.
- Structured scenario input processing.
- Interval and entropy-based computations.
- Multicriteria evaluation and ranking.
- Methodological benchmarking.
- Sensitivity and robustness experiments.
- Conditional Monte Carlo analysis.
- Interactive tables and graphical outputs.
- Structured computational exports.

The application operates locally within RStudio and provides an integrated environment for numerical experimentation and decision analysis.

### Standalone Figure Reproduction

`code/FESMADMIII_Figures_Standalone.R`

An independent Base R implementation supporting reproduction of Figures 2–13 of the associated scientific manuscript.

The script uses embedded numerical series corresponding to the reported study results and supports graphical export in multiple formats.

Numerical recomputation and graphical reproduction are maintained as distinct computational processes.

---

## 4. Repository Structure

```text
FES-MADM-III/
│
├── code/
│   ├── FESMADMIII_App.R
│   ├── FESMADMIII_Figures_Standalone.R
│   └── README.md
│
├── data/
│   ├── FESMADMIII_S0_INPUT.xlsx
│   ├── FESMADMIII_S1_INPUT.xlsx
│   ├── FESMADMIII_S2_INPUT.xlsx
│   ├── FESMADMIII_S3_INPUT.xlsx
│   ├── FESMADMIII_S4_INPUT.xlsx
│   └── README.md
│
├── results/
│   ├── FESMADMIII_S0_Results.xlsx
│   ├── FESMADMIII_S1_Results.xlsx
│   ├── FESMADMIII_S2_Results.xlsx
│   ├── FESMADMIII_S3_Results.xlsx
│   ├── FESMADMIII_S4_Results.xlsx
│   └── README.md
│
├── docs/
│   ├── Methodology_Summary.md
│   ├── Release_Notes.md
│   └── README.md
│
├── LICENSE
└── README.md
```

| Directory | Description |
| --- | --- |
| [code/](../code/) | Executable implementation and computational instructions |
| [data/](../data/) | Structured scenario datasets and modeling parameters |
| [results/](../results/) | Reference numerical results and robustness outputs |
| [docs/](./) | Scientific, methodological, and version-specific documentation |

---

## 5. Numerical Evaluation Architecture

The reference numerical study employs a controlled multi-scenario experimental design to examine the mathematical properties, computational behavior, and comparative performance of the framework.

| Component | Reference specification |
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

The numerical evaluation uses synthetic illustrative supplier profiles, explicitly specified preference parameters, and prescribed uncertainty radii.

This controlled experimental architecture facilitates systematic methodological comparison, sensitivity investigation, and reproducible assessment under alternative hypothetical operating conditions.

---

## 6. Comparative Benchmarking

FES-MADM III is evaluated against eight comparator specifications:

1. Matched crisp ES-MADM II core.
2. Entropy-weighted TOPSIS.
3. CRITIC-weighted TOPSIS.
4. Subjectively weighted TOPSIS.
5. TOPSIS with matched integrated weights.
6. Fuzzy TOPSIS.
7. VIKOR.
8. Fuzzy VIKOR.

Comparative assessment is supported by supplier-level scores, rankings, leading alternatives, and ranking-agreement measures.

Ranking similarity is evaluated through Spearman rank correlation, Kendall rank correlation, and the WS coefficient.

The benchmark architecture provides a structured basis for examining the influence of alternative information, weighting, and aggregation mechanisms on multicriteria decision outcomes.

---

## 7. Sensitivity and Robustness Analysis

The computational framework incorporates complementary deterministic and conditional stochastic assessments.

| Analytical dimension | Implemented assessment |
| --- | --- |
| Fuzzy uncertainty | Six-level alpha-cut sensitivity |
| Preference uncertainty | Alternative subjective importance profiles |
| Performance uncertainty | Uncertainty-radius multipliers |
| Normalization | Alternative normalization and positive-shift specifications |
| Operational representation | Alternative feasible representatives |
| Input sensitivity | Individual performance-center perturbations |
| Alternative-set stability | Supplier removal and dominated-alternative addition |
| Conditional stochastic robustness | Monte Carlo rank-acceptability analysis |
| Deterministic uncertainty | Conservative score and rank enclosures |
| Information structure | Entropy, mutual information, and criterion-level diagnostics |

The combined analytical architecture supports systematic investigation of ranking stability, uncertainty exposure, criterion influence, and methodological sensitivity.

A central feature is the distinction between an operationally leading alternative, a stable leading group, and an ordering certified by the available uncertainty bounds.

---

## 8. Quick Start

### Step 1 — Obtain the Repository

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

### Step 3 — Launch the Application

From the repository root, execute:

```r
source("code/FESMADMIII_App.R", encoding = "UTF-8")
```

The application launches through RStudio's local Shiny window integration.

### Step 4 — Execute a Scenario

1. Select an Excel scenario workbook from `data/`.
2. Set the membership level to alpha = 0.60.
3. Set the number of simulation draws to 1,000.
4. Preserve the reference scenario configuration.
5. Select Compute.
6. Inspect and export the computational results.

The application processes one scenario workbook per computation.

Repeat the procedure for all five scenarios to reproduce the complete reference numerical study.

Detailed operational instructions are provided in:

[Computational Implementation and User Guide](../code/README.md)

---

## 9. Graphical Reproduction

Figures 2–13 of the associated manuscript can be reproduced independently using the standalone figure-generation script.

From the repository root:

```r
source(
  "code/FESMADMIII_Figures_Standalone.R",
  encoding = "UTF-8"
)
```

To display an individual figure:

```r
fes_plot(10)
```

To export the supported manuscript figures:

```r
fes_plot(
  2:13,
  directory = "fes_figures",
  format = "pdf"
)
```

The standalone script requires Base R version 4.0 or later and operates without additional packages, external input files, or network access.

The embedded numerical series support direct graphical reproduction, while independent numerical recomputation is performed through the main analytical application.

---

## 10. Scientific and Operational Applicability

The general mathematical architecture of FES-MADM III provides a transferable foundation for multicriteria decision analysis across a broad range of research and operational domains.

Potential application areas include:

- Strategic sourcing and procurement analytics.
- Supplier evaluation and monitoring.
- Supply chain resilience assessment.
- Logistics and operational planning.
- Risk-informed decision-making.
- Resource allocation and prioritization.
- Engineering and infrastructure evaluation.
- Project assessment and investment prioritization.
- Human resource management.
- Strategic and organizational decision support.

The modular computational architecture facilitates adaptation to application-specific performance measurements, decision preferences, uncertainty representations, and operational requirements.

By integrating representative rankings with entropy certificates, conservative uncertainty enclosures, and structured robustness assessments, FES-MADM III provides a comprehensive analytical environment for examining complex decision problems under imprecise information.

Empirical applications can build upon this foundation using independently validated datasets and context-specific parameterization.

---

## 11. Reproducibility and Scientific Transparency

The repository is structured to support:

- Independent numerical recomputation.
- Transparent inspection of modeling assumptions.
- Reproduction of reference computational outputs.
- Comparative methodological evaluation.
- Structured sensitivity experimentation.
- Graphical reproduction of reported findings.
- Scientific reuse and methodological extension.

For reproducible execution, the original input workbooks, normalization anchors, computational settings, random-seed configuration, and software environment should be preserved.

The scenario-specific reference outputs provide a structured basis for comparing independently reproduced numerical results.

---

## 12. Scientific Attribution

FES-MADM III forms part of the research programme on advanced information-theoretic multicriteria decision-making methodologies developed at:

**Department of Physics**

**Democritus University of Thrace (DUTH)**

**Greece**

The framework contributes to the broader integration of fuzzy decision analysis, Shannon information theory, mathematical uncertainty characterization, and robustness-oriented operational research.

---

## 13. Citation and Archival Information

The computational materials are maintained through version-controlled GitHub releases and permanent research archiving.

For the revised computational package, users should cite the corresponding version-specific archival record once available.

The earlier public computational release remains accessible through the historical DOI:

https://doi.org/10.5281/zenodo.19651093

Version history and methodological changes are documented in:

[Release Notes](Release_Notes.md)

---

## 14. License

The computational implementation is distributed under the MIT License.

See the [LICENSE](../LICENSE) file for the applicable terms.

---

## Research Perspective

FES-MADM III advances the integration of information theory and fuzzy multicriteria decision analysis through an explicit interval-aware computational architecture.

Its methodological significance lies in extending conventional ranking generation toward a structured characterization of decision uncertainty, informational discrimination, methodological sensitivity, and comparative decision stability.

The framework provides a mathematically grounded and computationally accessible foundation for further research in information-theoretic decision analytics, uncertainty quantification, robust multicriteria evaluation, and scenario-based decision support.


## Current numerical reproduction

The [reproduction guide](Reproduction_Guide.md) documents the integrated R application batch entry point, full-precision retained input draws, additional Excel exports and constant-score comparator interpretation. The [experiment map](Experiment_Map.md) links additional outputs to manuscript locations. The public implementation consists of the application and the standalone Figures 2–16 R script.
