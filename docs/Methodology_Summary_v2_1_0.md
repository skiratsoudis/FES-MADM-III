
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

This integration enables the examination of both decision outcomes and the informational conditions under which they are generated. Version 2.1.0 adds synthetic design checks and explicit decision examples while retaining the original mathematical model and reference data. The numerical study establishes methodological consequences under declared assumptions rather than empirical supplier superiority.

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

The reference multiplicative weighting architecture combines these complementary sources of decision information within a normalized multicriteria representation. Declared subjective importance centres are raw fusion inputs, not guaranteed final policy shares. Integrated weights can substantially amplify or suppress individual criteria; minimum-influence requirements or non-compensatory eligibility rules require an explicitly declared application policy.

The associated interval calculations provide conservative bounds for objective, subjective, and integrated criterion weights.

Alternative preference and weighting specifications enable systematic examination of the dependence of the final decision outcomes on the adopted importance architecture.

### 3.6. Operational Probability and Weight Representatives

Feasible operational probability and weight representatives are constructed through constrained simplex projections.

The reference specification employs projected midpoint representatives, providing a structured operational solution consistent with the corresponding bounded-simplex constraints.

Alternative representative constructions include:

- Maximum-entropy representatives.
- Projected-center representatives.
- Alternative operational weighting specifications.

Feasibility of the projected probability and weight representatives concerns their respective bounded-simplex outer sets. It does not establish that all selected representatives share one underlying raw-data and preference realization. This distinction supports interpretation of operational point scores alongside conservative uncertainty information.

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
- Criteria Effectiveness Score (CES).
- Alternatives Distinction Index (ADI).
- Integrated Criteria Importance (ICI).

These quantities characterize complementary aspects of the underlying informational structure, including criterion discrimination, aggregate score concentration, and information transfer between criteria and alternatives.

CES summarizes integrated-weighted within-criterion contrast, while ADI summarizes concentration of the final score distribution. NMI is a derived quantity: `NMI = (CES - ADI) / (1 - ADI)` when `ADI < 1`. These diagnostics are not independent validation measures and are not combined into a composite index.

ICI weights the operational diversification of each criterion by its representative integrated weight. It describes contrast across suppliers, rather than the contribution of that criterion to a particular supplier's score. The signed S21–S32 decomposition instead uses the integrated weight multiplied by the difference in the two suppliers' conditional probabilities. Opposing contributions can nearly cancel; a contribution divided by a near-zero net score gap is not a stable percentage allocation.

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

The original scenario transformations use a shared supplier severity factor for most changed centres and scenario-wide multipliers for changed radii: 1.45, 1.55, 1.50 and 1.35 for S1–S4. Severity is strongly negatively associated with the original baseline score, favouring the initially stronger suppliers. The disclosed algebraic rules and severity values reproduce the archived input matrices. The historical generation seed and contemporaneous design rationale are not documented; the numerical reconstruction does not establish historical or empirical provenance.

Version 2.1.0 therefore adds independent criterion–supplier disruptions, conflicting-criterion cases, random-weight references and affine-anchor sensitivity. These broaden the methodological assessment while remaining synthetic experiments.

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

The benchmark architecture provides a comparative basis for examining the distinctive analytical behavior of FES-MADM III and identifying the decision implications of different methodological assumptions. The original criteria are positively correlated after preference orientation, so high rank agreement is evaluated against a random-weight reference. Comparator concordance alone does not establish empirical accuracy or superiority.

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

This component supports the identification of stable decision options and alternatives whose relative performance is particularly sensitive to preference or uncertainty specifications. Performance interval half-widths depend on the product of the radius multiplier and `(1 - alpha)`. The alpha-grid and performance-radius tests therefore overlap substantially, although the alpha-grid also changes the importance intervals and the performance-radius-only test holds those fixed.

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

### 6.7. Affine-Anchor Domain Sensitivity

The reference coverage multiplier of two covers the largest performance-radius multiplier in the original deterministic perturbation design. The 10% padding is a declared convention, not an empirically calibrated optimum.

Coverage and padding vary jointly over `{1, 1.5, 2} × {0.01, 0.05, 0.10}`. Each anchor pair is constructed across the five original input sets and then held fixed across their comparisons. Coverage affects anchor construction; performance inputs and their radii remain unchanged. Six of eight alternatives to the original `(2, 0.10)` setting select S32 in S2, whereas all nine settings retain S21 in the other original scenarios. The experiment exposes domain sensitivity without selecting an optimal setting or preferred winner.

### 6.8. Independently Assigned Disruptions

One hundred additional cases use PCG64 seed `20261229`. Each criterion–supplier cell receives an independent `U(0,1)` severity. Its adverse centre shift equals 0.10 times the original anchor span times that severity: cost centres increase and benefit centres decrease. Independent radius multipliers follow `U(1,1.8)`. Assignment uses neither baseline scores nor the recovered common severity factor.

Before sampling, each original anchor is extended outward by 0.10 of its span plus 0.8 times the criterion's largest S0 radius. This fixed domain covers the declared perturbation envelope, and S0 is recomputed on the same domain as the comparison reference. No severity vector or case is filtered according to its realized correlation or leader. Finite-sample correlations are reported rather than forced to zero. The experiment does not estimate an operational resilience probability, and the original supplier centres can still favour the leading group.

### 6.9. Conflicting Criteria and Random-Weight References

For each original scenario, 1,000 independent `Dirichlet(1,...,1)` vectors are applied to fixed representative probabilities, using PCG64 seed `20261228`. Median Spearman agreement is 0.9560–0.9618, demonstrating that high concordance on aligned inputs does not require the proposed weighting construction.

A separate twenty-case suite uses PCG64 seed `20261230`, forty suppliers and ten criteria arranged in five complementary pairs. Oriented centres are `z` and `1 - z`, with independent `z ~ U(0.15,0.85)` across suppliers and pairs, yielding within-pair Pearson correlation −1. Raw values preserve cost/benefit orientations. External anchors are `[0,1]`, radii follow independent `U(0.04,0.08)`, and the original subjective importance centres and radii are retained.

Each case uses alpha = 0.60 and the same eight comparators. Its input draws precede 1,000 Dirichlet reference draws on the retained stream; no case is selected by its outcome. Pooled median random-weight agreement falls to 0.0623. This demonstrates sensitivity to criterion conflict and aggregation conventions without identifying a more accurate or useful selection method.

### 6.10. Explicit Decision Consequences

The matched crisp core and interval framework retain close overall rankings. Nevertheless, at alpha = 0.60, case C04 changes the first-ranked supplier from crisp S13 to interval S19, and C11 changes S06 to S21. These are the two first-place disagreements in the twenty-case suite and demonstrate point-selection consequences without establishing empirical superiority.

A separate sufficient-certification policy approves the point winner only when its outer lower score exceeds every rival's outer upper score; otherwise it defers an irreversible award and seeks further information. Applied to the original S2 case at alpha = 0.60, this policy defers the representative choice of S21. Failure of the sufficient test does not identify a superior rival.

The first stored S2 simulation draw additionally provides an admissible underlying realization selecting S32 above S21. Its 400 performance values and ten importance values lie within their declared alpha = 0.60 intervals. This feasible reversal is distinct from outer interval overlap and does not establish joint attainability of every enclosed rank.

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

The numerical study employs controlled synthetic data, assumed weights and radii, and constructed scenario magnitudes. It contains no real procurement application, formal expert elicitation, practitioner validation or out-of-sample assessment. The conflicting-criterion suite is deliberately artificial. Outer score and rank enclosures can be conservative, and overlap alone proves neither reversibility nor joint attainability of the enclosed ranks. Monte Carlo rank frequencies depend on the stipulated sampling law; they are not empirical supplier-success probabilities or fuzzy membership grades.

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
| `supplementary/data/` | Full-precision additional input matrices, retained stochastic design draws and the small worked example. |
| `supplementary/results/` | Additional numerical CSV outputs and application-compatible workbooks. |

The principal computational implementation is provided through:

`FESMADMIII_App.R`

The application integrates the mathematical engine, interactive analytical environment, sensitivity experiments, benchmarking procedures, robustness calculations, graphical analysis, and structured result exports.

Independent graphical reproduction is supported through:

`FESMADMIII_Figures_Standalone.R`

The complete standalone script reproduces **Figures 2–16** from embedded numerical series. In RStudio, Source draws all fifteen images in the Plots pane, with the last image showing Figure 16 and the preceding images available through the Plots Back/Forward arrows. Figure 1 is the separate methodological workflow diagram.

From the repository root:

```r
source("code/FESMADMIII_Figures_Standalone.R", encoding="UTF-8")
```

`fes_plot(14)` displays an individual image. `fes_export(format="pdf")` exports fifteen PDFs; `fes_export(format="all", dpi=300)` exports 45 PDF/PNG/SVG files. SVG requires Cairo support. No additional R packages, input workbooks or network connection are required for the standalone plotting script.

The current integrated R application recomputes the additional numerical analyses from the complete design inputs under `supplementary/data/`. Twenty conflicting cases and the first four independent-disruption cases are also supplied as application-compatible workbooks. The batch entry point recomputes all 100 independent cases and 25,000 random-weight comparisons; `--excel` additionally regenerates the 26 additional workbooks. The [reproduction guide](Reproduction_Guide.md) provides commands, dependencies and the complete input specifications. Retained PCG64 seeds identify the original design streams; exact R reproduction reads their supplied draws rather than substituting a different random-number generator.

In the complementary-pair benchmark, CRITIC gives equal within-pair weights and TOPSIS closeness is constant at 0.5. No unique ranking or rank correlation is defined for that comparator in this design; the current supplementary table records those quantities as undefined rather than interpreting rounding differences as orderings.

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
