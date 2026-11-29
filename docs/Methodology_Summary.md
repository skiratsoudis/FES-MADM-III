
# FES-MADM III | Methodological Framework

## 1. Overview

Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III (FES-MADM III) is an interval-aware multicriteria decision-analytics framework developed to support mathematically structured, information-driven, and uncertainty-aware decision-making in complex environments.

The framework integrates fuzzy input representation, interval probability modeling, entropy-based criterion assessment, constrained optimization, integrated weighting, and robustness-oriented ranking within a unified computational architecture.

The revised framework accompanies the scientific manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

Its central methodological objective is to extend conventional point-based multicriteria evaluation through the systematic integration of mathematical uncertainty certificates, operational decision representatives, information-theoretic diagnostics, and structured robustness assessment.

---

## 2. Methodological Contribution and Innovation

FES-MADM III extends the entropy–synergy decision architecture by introducing an explicit interval computational workflow that preserves uncertainty information throughout the principal stages of multicriteria evaluation.

The methodological contribution is structured around the following interconnected components:

- Systematic propagation of fuzzy alpha-cut intervals.
- Fixed-affine normalization of heterogeneous decision criteria.
- Sharp marginal conditional-probability bounds.
- Bounded-simplex probability representations.
- Exact bounded-simplex entropy maximization.
- Certified lower bounds for minimum entropy.
- Feasible entropy-minimum candidates and certificate-gap assessment.
- Constrained construction of operational probability and weight representatives.
- Integrated objective and subjective criterion weighting.
- Conservative supplier-score and rank enclosures.
- Information-theoretic interpretation of criterion contributions.
- Structured sensitivity, comparative benchmarking, and conditional robustness assessment.

The distinctive methodological contribution lies in the integration of these components into a coherent decision architecture capable of producing representative rankings alongside mathematically structured uncertainty information.

This integration enables the examination of both decision outcomes and the informational conditions under which they are generated.

---

## 3. Mathematical Architecture

### 3.1. Decision Problem and Fuzzy Representation

The decision problem comprises a finite set of alternatives evaluated against a finite set of heterogeneous benefit and cost criteria.

Performance uncertainty is represented through symmetric triangular fuzzy numbers characterized by central values and nonnegative uncertainty radii.

Subjective criterion-importance parameters may likewise be represented through fuzzy intervals, allowing preference uncertainty to be incorporated into the weighting architecture.

The alpha-cut transformation provides interval-valued representations at prescribed membership levels and establishes a structured foundation for subsequent uncertainty propagation.

The membership parameter controls the width of the corresponding fuzzy support intervals and facilitates systematic examination of the transition between broader uncertainty representations and the crisp limiting configuration.

### 3.2. Fixed-Affine Normalization

Raw performance intervals are transformed into preference-oriented, dimensionless utility intervals using fixed criterion-specific normalization anchors.

The normalization architecture provides:

- Consistent treatment of heterogeneous measurement scales.
- Preservation of benefit and cost preference directions.
- Numerical stability in the presence of zero-valued observations.
- Comparable scaling across prescribed sensitivity experiments.
- Transparent definition of criterion-specific normalization domains.

The fixed-affine specification establishes a stable computational foundation for subsequent probability construction and entropy-based analysis.

Alternative ratio-based and vector-based normalization specifications are incorporated into the comparative sensitivity architecture, enabling systematic examination of normalization-dependent decision behavior.

### 3.3. Conditional-Probability Bounds

The normalized utility intervals induce sharp marginal bounds on criterion-conditional probabilities.

These probabilities provide an information-theoretic representation of the relative performance structure of the alternatives under each criterion.

The marginal probability bounds are combined with probability-simplex constraints to construct bounded-simplex enclosures.

The resulting mathematical representation preserves probability feasibility and provides an explicit outer characterization of the attainable conditional-probability distributions.

The distinction between sharp marginal bounds and joint attainability ensures a rigorous interpretation of interval-valued probability information.

### 3.4. Entropy Certificates

Criterion-level Shannon entropy is evaluated over the corresponding bounded probability simplex.

The computational architecture determines:

- The exact entropy maximum over the bounded simplex.
- A certified lower bound for the entropy minimum.
- Feasible candidates for minimum entropy.
- The certificate gap between the lower bound and the best retained feasible candidate.

Entropy maximization is obtained through constrained probability-simplex projection.

The lower certificate for minimum entropy is constructed through an affine chord relaxation of the entropy function and linear optimization over the bounded simplex.

The entropy of a feasible candidate supplies an upper bound on the corresponding unknown minimum.

This architecture provides a mathematically transparent characterization of entropy uncertainty while preserving the distinction between exact extrema, certified bounds, and feasible approximations.

All Shannon entropy quantities are evaluated using base-2 logarithms.

### 3.5. Diversification and Integrated Weighting

Criterion entropy bounds induce diversification bounds that characterize the discriminatory capacity of individual criteria.

The framework integrates objective information derived from the entropy structure with supplied subjective criterion-importance parameters.

The reference multiplicative weighting architecture combines these complementary sources of decision information within a normalized multicriteria representation.

The associated interval calculations provide conservative bounds for objective, subjective, and integrated criterion weights.

Alternative preference and weighting specifications enable systematic examination of the dependence of the final decision outcomes on the adopted importance architecture.

### 3.6. Operational Probability and Weight Representatives

Feasible operational probability and weight representatives are constructed through constrained simplex projections.

The reference specification employs projected midpoint representatives, providing a structured operational solution consistent with the corresponding bounded-simplex constraints.

Alternative representative constructions include:

- Maximum-entropy representatives.
- Projected-center representatives.
- Alternative operational weighting specifications.

The separation between feasible representatives and the underlying attainable sets provides a transparent foundation for interpreting point-based computational outputs alongside conservative uncertainty information.

### 3.7. Score Aggregation and Ranking

Representative alternative scores are obtained through weighted aggregation of criterion-conditional probabilities.

The resulting normalized scores establish an operational ranking that integrates criterion-specific performance information and the adopted importance structure.

The framework complements representative scores with conservative score enclosures, retaining uncertainty information beyond conventional point estimates.

Rank enclosures and certified pairwise ordering relationships are subsequently derived from the score bounds.

This architecture enables the distinction between:

- Operationally preferred alternatives.
- Stable leading groups.
- Mathematically certified pairwise preferences.
- Alternatives whose relative ordering remains unresolved by the available uncertainty bounds.

The simultaneous availability of representative rankings and uncertainty enclosures constitutes a central feature of the FES-MADM III decision architecture.

### 3.8. Information-Theoretic Diagnostics

The diagnostic architecture is based on the joint probability distribution induced by operational criterion weights and conditional alternative probabilities.

The framework incorporates:

- Marginal Shannon entropies.
- Conditional Shannon entropies.
- Joint entropy.
- Mutual information.
- Normalized mutual information (NMI).
- CES and ADI diagnostics.
- Individual criterion contributions (ICI).

These quantities characterize complementary aspects of the underlying informational structure, including criterion discrimination, aggregate score concentration, and information transfer between criteria and alternatives.

Their mathematical relationships are explicitly established within the framework, facilitating coherent interpretation and reducing the risk of redundant diagnostic conclusions.

The diagnostic architecture therefore extends conventional ranking analysis through an information-theoretic examination of the mechanisms contributing to the final decision outcomes.

---

## 4. Numerical Evaluation Design

The numerical evaluation employs a structured multi-scenario experimental architecture designed to investigate the mathematical properties, computational behavior, and comparative performance of the framework.

| Component | Reference specification |
| --- | --- |
| Alternatives | 40 illustrative supplier profiles |
| Criteria | 10 |
| Operating scenarios | 5 |
| Fuzzy representation | Symmetric triangular fuzzy numbers |
| Reference normalization | Fixed-affine normalization |
| Reference membership level | Alpha = 0.60 |
| Membership-level grid | 0.00, 0.20, 0.40, 0.60, 0.80, 1.00 |
| Comparator specifications | 8 |
| Monte Carlo realizations | 1,000 per reference scenario |

The five scenarios comprise:

- S0 — Baseline.
- S1 — Inflation and Market Tightening.
- S2 — Cyber Procurement Disruption.
- S3 — Market Consolidation.
- S4 — Budget Tightening.

The controlled synthetic scenario architecture facilitates systematic investigation of the framework under different hypothetical operating conditions and supports transparent comparison of alternative computational specifications.

---

## 5. Comparative Methodological Assessment

The revised framework incorporates an extensive comparative assessment against established multicriteria decision-making approaches.

The benchmark architecture comprises eight comparator specifications:

1. Matched crisp ES-MADM II core.
2. Entropy-weighted TOPSIS.
3. CRITIC-weighted TOPSIS.
4. Subjectively weighted TOPSIS.
5. TOPSIS with matched integrated weights.
6. Fuzzy TOPSIS.
7. VIKOR.
8. Fuzzy VIKOR.

The comparative evaluation examines:

- Supplier-level scores.
- Alternative rankings.
- Leading decision options.
- Methodological agreement.
- Ranking divergences.
- Sensitivity to alternative weighting and aggregation architectures.

Ranking agreement is assessed through:

- Spearman rank correlation.
- Kendall rank correlation.
- WS ranking similarity coefficient.

The benchmark architecture provides a comparative basis for examining the distinctive analytical behavior of FES-MADM III and identifying the decision implications of different methodological assumptions.

---

## 6. Sensitivity and Robustness Architecture

A central feature of FES-MADM III is the systematic integration of sensitivity and robustness assessment into the computational decision workflow.

The framework examines decision behavior across multiple complementary dimensions of uncertainty and methodological variation.

### 6.1. Membership-Level Sensitivity

The prescribed alpha grid enables examination of the evolution of:

- Alternative scores.
- Operational rankings.
- Criterion weights.
- Entropy quantities.
- Information-theoretic diagnostics.
- Score and rank uncertainty enclosures.

This assessment provides insight into the influence of fuzzy support width on the resulting decision structure.

### 6.2. Preference and Uncertainty Sensitivity

Alternative subjective preference profiles and uncertainty-radius multipliers are examined to characterize the dependence of the decision outcomes on the supplied modeling assumptions.

This component supports the identification of stable decision options and alternatives whose relative performance is particularly sensitive to preference or uncertainty specifications.

### 6.3. Normalization and Representative Sensitivity

Alternative normalization rules, positive-shift specifications, and feasible representative constructions are evaluated within the comparative computational architecture.

The resulting analyses provide insight into the influence of foundational mathematical choices on criterion discrimination, integrated weighting, and final rankings.

### 6.4. Performance Perturbation Analysis

Individual performance-center perturbations are introduced to examine local sensitivity within the decision matrix.

The associated outputs facilitate identification of influential performance entries and assessment of ranking behavior under controlled input variation.

### 6.5. Supplier-Set Sensitivity

Supplier-removal experiments and dominated-alternative addition are incorporated to examine rank-reversal behavior and the dependence of the decision structure on the composition of the alternative set.

These experiments provide an additional dimension of robustness assessment relevant to dynamic decision environments.

### 6.6. Conditional Monte Carlo Rank Acceptability

The computational architecture incorporates Monte Carlo realizations under explicitly prescribed sampling assumptions.

The associated analytical outputs include:

- Simulated alternative scores.
- Simulated rankings.
- First-rank frequencies.
- Rank distributions.
- Mean ranks.
- Rank variability.
- Wilson confidence intervals for first-rank frequencies.

Conditional rank-acceptability measures complement deterministic uncertainty enclosures by providing an additional perspective on decision behavior under the adopted stochastic specification.

The combined deterministic and stochastic assessment enhances the interpretability of ranking stability and supports a more comprehensive characterization of decision uncertainty.

---

## 7. Scientific Interpretation and Decision Intelligence

FES-MADM III integrates four complementary levels of decision evidence:

1. Representative operational scores and rankings.
2. Mathematical entropy certificates and conservative uncertainty enclosures.
3. Structured sensitivity to alternative modeling specifications.
4. Conditional stochastic rank-acceptability measures.

The framework consequently extends the analytical objective beyond the identification of a single preferred alternative.

It enables systematic examination of:

- The informational structure underlying the decision.
- The discriminatory contribution of individual criteria.
- The influence of uncertainty on ranking behavior.
- The stability of leading alternatives.
- The sensitivity of decisions to methodological assumptions.
- The mathematical support available for comparative preferences.

The distinction between a stable leading group and a mathematically certified first-ranked alternative provides a particularly important perspective for decision environments in which uncertainty, transparency, and accountability are central considerations.

---

## 8. Scientific Scope and Methodological Applicability

FES-MADM III provides a mathematically structured and computationally reproducible framework for multicriteria decision analysis under uncertainty, integrating entropy-based information assessment, interval propagation, constrained probability representations, and robustness-oriented ranking.

Its methodological strength lies in the ability to complement conventional point-based rankings with mathematically certified uncertainty information, thereby supporting more transparent, interpretable, and defensible decision-making.

The numerical study employs controlled synthetic scenario datasets to systematically examine the mathematical properties, computational behavior, sensitivity, and comparative performance of the framework under different modeling specifications.

The methodological architecture is not restricted to supplier evaluation. Its general formulation provides a transferable analytical foundation for applications in:

- Strategic sourcing and procurement analytics.
- Supply chain resilience assessment.
- Risk-informed decision-making.
- Resource allocation and prioritization.
- Operational and strategic planning.
- Engineering and infrastructure evaluation.
- Project evaluation and investment prioritization.
- Human resource management.
- Complex multicriteria assessment under uncertainty.

The modular computational architecture facilitates adaptation to application-specific datasets, decision preferences, uncertainty representations, and operational requirements.

By integrating representative rankings with entropy certificates, conservative uncertainty enclosures, and structured robustness assessments, FES-MADM III provides a comprehensive analytical environment for examining both decision outcomes and the informational conditions under which they are produced.

Empirical applications can build upon this foundation through independently validated performance measurements and context-specific parameterization.

---

## 9. Computational Architecture and Reproducibility

The methodological framework is supported by an integrated computational package designed to facilitate transparent execution, independent verification, and scientific reuse.

The repository architecture comprises:

| Component | Scientific and computational purpose |
| --- | --- |
| `data/` | Structured scenario input datasets and modeling parameters. |
| `code/` | Executable analytical application and standalone figure-generation script. |
| `results/` | Scenario-specific reference computational outputs. |
| `docs/` | Methodological, technical, and version-specific documentation. |

The principal computational implementation is provided through:

`FESMADMIII_App.R`

The application integrates the mathematical engine, interactive analytical environment, sensitivity experiments, benchmarking procedures, robustness calculations, graphical analysis, and structured result exports.

Independent graphical reproduction is supported through:

`FESMADMIII_Figures_Standalone.R`

The standalone script reproduces Figures 2–13 of the associated manuscript using embedded numerical series corresponding to the reported study results.

The separation between numerical model execution and graphical reproduction supports computational transparency, methodological inspection, and efficient scientific dissemination.

Version-controlled implementation files, structured input datasets, documented computational parameters, and archived reference outputs establish the foundation for independent reproducibility and future methodological development.

---

## 10. Scientific Significance and Research Perspective

FES-MADM III advances the integration of fuzzy multicriteria decision analysis and information theory through an explicit interval-aware computational architecture.

By combining entropy certificates, constrained probability representations, integrated weighting, uncertainty-aware aggregation, and multidimensional robustness assessment, the framework provides a structured methodological foundation for examining complex decision problems under imprecise information.

Its scientific significance lies in the transition from conventional ranking generation toward a more comprehensive characterization of decision uncertainty, informational discrimination, methodological sensitivity, and comparative decision stability.

The framework provides a computationally accessible foundation for further research in information-theoretic decision analytics, uncertainty quantification, robust multicriteria evaluation, and scenario-based decision support.

---

## 11. Scientific Attribution

FES-MADM III forms part of the research programme on advanced information-theoretic multicriteria decision-making methodologies developed at:

**Department of Physics**

**Democritus University of Thrace (DUTH)**

**Greece**

The complete theoretical development, formal mathematical definitions, analytical procedures, comparative evaluation, and numerical interpretation are presented in the associated scientific manuscript.

Version-specific citation instructions, licensing information, and archival metadata are provided through the main repository documentation and the corresponding Zenodo record.
