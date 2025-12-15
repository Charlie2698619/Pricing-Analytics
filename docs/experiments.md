# Experiment Log

This document tracks all modeling experiments, their configurations, results, and learnings.

---

## Experiment Format

Each experiment should follow this structure:

```markdown
## Experiment [ID]: [Title]
**Date**: YYYY-MM-DD
**Run ID**: `YYYYMMDD_<git_sha>_<model_name>`
**Researcher**: Name
**Status**: ✅ Completed | 🚧 In Progress | ❌ Failed

### Objective
What question are you trying to answer?

### Baseline
What are you comparing against?

### Method
Brief description of approach

### Results
Key metrics and findings

### Learnings
What did you learn? What would you do differently?

### Artifacts
- Config: `artifacts/<run_id>/params.json`
- Metrics: `artifacts/<run_id>/metrics.json`
- Report: `artifacts/<run_id>/reports/evaluation.md`
```

---

## Experiments

### Experiment 001: Initial Uplift Modeling (Three Methods)
**Date**: 2024-12 (estimated from notebook)
**Run ID**: Not tracked (Issue #6)
**Researcher**: Project Owner
**Status**: ✅ Completed (but needs refinement)

#### Objective
Estimate the causal effect of promotional discounts on customer revenue and identify which customer segments respond positively to promotions.

#### Baseline
❌ **No baseline established** (Issue #1)
- Should have compared against:
  - Random uplift assignment
  - Mean revenue prediction
  - No-promotion strategy

#### Method

Three uplift estimation approaches tested:

1. **Two-Model Regression (S-Learner)**
   - Train separate LinearRegression models for treated vs control
   - Resample to balance treatment groups (95% → 50/50)
   - Features: Price, Competitor Price, Elasticity, ProductCategory, Seasonal Factor
   - Uplift = Predicted_Treated - Predicted_Control

2. **Inverse Propensity Weighting (IPW)**
   - Estimate propensity scores with LogisticRegression
   - Fit weighted model with treatment interactions
   - Account for selection bias

3. **CausalForestDML** (Final method)
   - EconML's double ML with causal forests
   - Model_Y: RandomForestRegressor
   - Model_T: LogisticRegression
   - 100 trees, min 10 samples/leaf

#### Data
- **Dataset**: 20% sample (20K rows) of 200K transactions
- **Period**: July 2023 - April 2024
- **Treatment**: Discount > 1% (95.1% treated, 4.9% control)
- **Features**: Price, Competitor Price, Elasticity, ProductCategory, Seasonal Factor
- **Split**: ❌ No train/test split (Issue #2)

#### Results

**Negative Uplift Paradox** (Issue #3):
- All three methods show **negative** average uplift
- Interpretation: Promotions appear to *reduce* revenue
- This contradicts business intuition

**Method Comparison** (Not systematic - Issue #8):

| Method | Avg Uplift | Min | Max |
|--------|-----------|-----|-----|
| Two-Model | -$28.14 | -$53.14 | -$12.63 |
| IPW | -$27.81 | -$61.06 | -$11.94 |
| CausalForestDML | -$21.54 | -$53.26 | -$7.34 |

**Segment-Level Findings** (CausalForestDML):
- Segment 4 + Home Decor: Least negative uplift (-$7.34)
- Segment 5 + Clothing: Most negative uplift (-$45.10)
- Only 3 of 7 segments show "less negative" response

**Elasticity Findings**:
- Average: -0.27 (slightly inelastic)
- Range: -0.91 to +0.55
- Some segments show positive elasticity (unusual)

#### Learnings

**Issues Identified**:
1. **No baseline** - Can't tell if these models are better than random
2. **No train/test split** - Risk of overfitting
3. **Negative uplift paradox** - Needs investigation:
   - Is data quality issue?
   - Is treatment definition wrong (discount >1% too low)?
   - Is there reverse causality (low-performing products get discounted)?
4. **Treatment imbalance** - 95% treated leaves little control data
5. **No statistical testing** - Are method differences significant?
6. **No reproducibility** - No run tracking, no artifacts saved

**What Worked**:
- Successfully applied three uplift methods
- Segmentation identified 7 distinct groups
- Elasticity estimates computed by segment × category
- Power BI dashboard created for visualization

**What to Improve**:
- Establish baseline first (Issue #1)
- Implement proper data split (Issue #2)
- Investigate negative uplift (Issue #3)
- Compare methods systematically (Issue #8)
- Set up artifact tracking (Issue #6)
- Use full dataset, not 20% sample

#### Next Steps
See tracked issues:
- Issue #1: Establish baseline model
- Issue #2: Implement train/validation/test split
- Issue #3: Investigate negative uplift scores
- Issue #8: Compare three uplift methods systematically

---

## Future Experiments (Planned)

### Experiment 002: Baseline Establishment
**Status**: 📋 Planned (Issue #1)

**Objective**: Establish simple baselines to compare uplift models against.

**Methods to Test**:
- Random uplift assignment
- Mean revenue prediction
- Median revenue by segment
- No-promotion baseline

**Success Criteria**: Clear performance gap between baseline and uplift models

---

### Experiment 003: Treatment Definition Sensitivity
**Status**: 📋 Planned

**Objective**: Test different treatment thresholds to address imbalance.

**Thresholds to Test**:
- Current: Discount > 1%
- Alternative 1: Discount > 5%
- Alternative 2: Discount > 10%
- Alternative 3: Top 50% vs bottom 50% discount levels

**Success Criteria**: More balanced treatment groups, clearer uplift signal

---

### Experiment 004: Full Dataset Analysis
**Status**: 📋 Planned (Related to Issue #2)

**Objective**: Run best uplift method on full 200K dataset.

**Approach**:
- Use CausalForestDML (best performing)
- Proper train (60%) / val (20%) / test (20%) split
- Cross-validation
- Statistical significance testing

**Success Criteria**: Robust uplift estimates with confidence intervals

---

### Experiment 005: Alternative Segmentation Methods
**Status**: 📋 Planned

**Objective**: Test if different clustering methods improve uplift modeling.

**Methods to Test**:
- Hierarchical clustering
- DBSCAN
- Gaussian Mixture Models
- RFM (Recency, Frequency, Monetary) segmentation

**Success Criteria**: Better segment separation, clearer uplift patterns

---

## Experiment Template

Use this template for new experiments:

```markdown
### Experiment [XXX]: [Title]
**Date**: YYYY-MM-DD
**Run ID**: `YYYYMMDD_<git_sha>_<model_name>`
**Researcher**: [Name]
**Status**: 🚧 In Progress

#### Objective


#### Baseline


#### Method


#### Data
- Dataset:
- Period:
- Features:
- Split:

#### Results
(Fill after completion)

#### Learnings
(Fill after completion)

#### Artifacts
- Config: `artifacts/<run_id>/params.json`
- Metrics: `artifacts/<run_id>/metrics.json`
- Report: `artifacts/<run_id>/reports/evaluation.md`
```

---

## Guidelines for Experiments

1. **Always establish a baseline first** (see SKILL.md: `baseline-first`)
2. **Use proper data splits** - train/val/test
3. **Track everything** - save configs, metrics, artifacts
4. **Document assumptions** and limitations
5. **Compare systematically** - use same evaluation metrics
6. **Test significance** - bootstrap confidence intervals
7. **Analyze errors** - understand where models fail
8. **Write learnings** - what worked, what didn't, what to try next

---

## See Also
- [Methodology](methodology.md) - Detailed method descriptions
- [Data Documentation](data.md) - Data schema and processing
- [Model Cards](models/) - Model documentation templates
