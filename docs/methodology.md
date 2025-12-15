# Methodology

This document outlines the analytical approach, modeling techniques, and evaluation methods used in the Pricing Analytics project.

---

## Project Objective

**Goal**: Identify customer segments and estimate the causal impact of promotional discounts on sales revenue to optimize marketing campaigns.

**Key Questions**:
1. How do customers differ in their shopping behavior?
2. Which customers respond positively to promotions?
3. What is the price elasticity for each segment and product category?
4. How much incremental revenue do promotions generate?

---

## Analytical Framework

### 1. Customer Segmentation

**Purpose**: Group customers by behavioral patterns to enable targeted marketing.

**Method**: KMeans Clustering
- **Algorithm**: KMeans with k=7 clusters
- **Features**:
  - Transactional: Quantity, Price, TotalAmount, DiscountApplied(%)
  - Contextual: Competitor Price, Seasonal Factor
  - Categorical: ProductID, PaymentMethod, ProductCategory (one-hot encoded)
- **Preprocessing**: StandardScaler normalization
- **Evaluation**:
  - Elbow method (inertia)
  - Silhouette score

**Output**: Segment labels (0-6) assigned to each customer.

**Limitations**:
- No feature engineering beyond one-hot encoding
- No hierarchical or alternative clustering methods tested
- Segment interpretation not deeply analyzed

### 2. Persona Assignment

**Purpose**: Create business-friendly labels for segments based on behavioral rules.

**Method**: Rule-Based Classification (in Power BI/DAX)

**Personas**:
- **Loyal Spenders**: High spend (≥$300), low discount usage (<10%), low elasticity (>-0.2)
- **Bargain Hunters**: Low spend (<$150), high discount (≥10%), high elasticity (<-0.4)
- **Functional Deal Seekers**: Moderate discount (5-15%), high elasticity (<-0.5)
- **Impulse Buyers**: High discount (≥10%), very high elasticity (<-0.6), low spend (<$100)
- **General Shoppers**: All others

**Note**: Persona logic implemented in Power BI, not in Python. Should be moved to data pipeline for reproducibility.

### 3. Price Elasticity Estimation

**Purpose**: Measure how quantity demanded responds to price changes for each segment × product category.

**Method**: Log-Log Regression

**Model**:
```
log(Quantity) = α + β × log(Price) + ε
```

Where:
- **β** (elasticity coefficient): % change in quantity for 1% change in price
- **α** (intercept): baseline demand
- **ε** (error term)

**Implementation**:
```python
def estimate_elasticity(df):
    log_q = np.log(df['Quantity'])
    log_p = np.log(df['Price'])
    X = sm.add_constant(log_p)
    model = sm.OLS(log_q, X).fit()
    return model.params[1]  # Return β
```

**Interpretation**:
- **β < 0**: Normal goods (negative relationship between price and quantity)
- **|β| > 1**: Elastic (quantity very responsive to price)
- **|β| < 1**: Inelastic (quantity not very responsive to price)

**Findings**:
- Average elasticity: -0.27 (slightly inelastic)
- Range: -0.91 to +0.55
- Positive elasticity for some segments (unusual - may indicate data quality issues)

### 4. Uplift Modeling

**Purpose**: Estimate the causal effect of promotions on revenue at the individual customer level.

**Treatment Definition**:
```python
Treatment = 1 if DiscountApplied(%) > 1 else 0
```

**Outcome**: `TotalAmount` (revenue)

#### Approach 1: Two-Model Regression (S-Learner)

**Method**: Train separate models for treated and control groups.

1. **Split data** by treatment status
2. **Resample** minority class to balance (95% treated → 50/50 split)
3. **Train models**:
   - Model_Treated: LinearRegression on treated data
   - Model_Control: LinearRegression on control data
4. **Predict** both outcomes for all customers
5. **Calculate uplift**:
   ```python
   Uplift = Predicted_Treated - Predicted_Control
   ```

**Features**: Price, Competitor Price, Elasticity, ProductCategory, Seasonal Factor

#### Approach 2: Inverse Propensity Weighting (IPW)

**Method**: Weighted regression to adjust for treatment selection bias.

1. **Estimate propensity scores**:
   ```python
   P(Treatment = 1 | X) = LogisticRegression(X).predict_proba()
   ```
2. **Compute IPW weights**:
   ```python
   w = 1/p if treated else 1/(1-p)
   ```
3. **Fit weighted model** with treatment interactions:
   ```python
   Revenue ~ X + Treatment + X × Treatment
   ```
4. **Predict** counterfactuals and calculate uplift

#### Approach 3: CausalForestDML (Final Method)

**Method**: Double machine learning with causal forests.

**Algorithm**: EconML's CausalForestDML
- **Model_Y**: RandomForestRegressor for outcome
- **Model_T**: LogisticRegression for treatment
- **Forest**: 100 trees, min 10 samples per leaf
- **Discrete treatment**: True (binary)

**Advantages**:
- Handles high-dimensional features
- Captures heterogeneous treatment effects
- Less sensitive to model misspecification

**Implementation**:
```python
from econml.dml import CausalForestDML

est = CausalForestDML(
    model_y=RandomForestRegressor(n_estimators=100),
    model_t=LogisticRegression(),
    n_estimators=100,
    min_samples_leaf=10,
    discrete_treatment=True
)
est.fit(Y=revenue, T=treatment, X=features)
uplift = est.effect(X=features)
```

**Output**: Individual-level uplift scores (CATE - Conditional Average Treatment Effect)

---

## Evaluation Strategy

### Current State (Issues to Address)

**Missing Baselines** (Issue #1):
- ❌ No random baseline
- ❌ No mean revenue baseline
- ❌ No comparison to "no promotion" strategy

**No Train/Test Split** (Issue #2):
- ❌ Models evaluated on training data
- ❌ No cross-validation
- ❌ Risk of overfitting

**No Model Comparison** (Issue #8):
- ❌ Three uplift methods tested, but not systematically compared
- ❌ No statistical significance testing
- ❌ No confidence intervals

**No Error Analysis**:
- ❌ No diagnostic plots
- ❌ No subgroup analysis
- ❌ No residual analysis

### Planned Evaluation Framework

#### 1. Baseline Models
- Random uplift assignment
- Mean revenue prediction
- No-promotion baseline

#### 2. Cross-Validation
- 5-fold cross-validation
- Temporal validation (if applicable)
- Stratified by segment

#### 3. Metrics
- **Uplift-specific**:
  - Qini curve / Qini coefficient
  - Uplift curve
  - AUUC (Area Under Uplift Curve)
- **Business metrics**:
  - Incremental revenue
  - ROI of promotions
  - Targeting efficiency

#### 4. Model Comparison
- Statistical significance tests
- Confidence intervals via bootstrapping
- Comparison table with pros/cons

---

## Reproducibility

### Random Seeds
```python
np.random.seed(42)
random_state=42
```

### Version Tracking
- **Code**: Git commit hash
- **Data**: Dataset snapshot/version
- **Config**: Experiment parameters

### Artifact Structure
```
artifacts/<run_id>/
├── metrics.json       # Performance metrics
├── params.json        # Hyperparameters
├── model.pkl          # Trained model
└── reports/
    ├── evaluation.md  # Evaluation report
    └── plots/         # Visualizations
```

**Note**: Artifact structure not yet implemented (Issue #6).

---

## Limitations & Assumptions

### Data Limitations
1. **Simulated features**: Competitor price and seasonal factors are derived, not observed
2. **Sample size**: Using 20% sample (20K rows) of full dataset
3. **Observational data**: Not from randomized experiment
4. **Treatment imbalance**: 95% treated, 5% control

### Modeling Assumptions
1. **Causal assumptions**:
   - No unmeasured confounders
   - Positivity (all customers have non-zero probability of treatment)
   - SUTVA (no interference between customers)
2. **Linear elasticity**: Log-log model assumes constant elasticity
3. **Segment stability**: Customer segments assumed fixed over time
4. **Treatment consistency**: All promotions treated equally (ignoring discount magnitude variations)

### Business Assumptions
1. **Revenue focus**: Doesn't account for profit margins
2. **Short-term effects**: Long-term customer lifetime value not considered
3. **No cannibalization**: Doesn't model substitution effects across products

---

## Future Improvements

1. **Establish baselines** before complex models
2. **Implement proper train/val/test split**
3. **Compare uplift methods systematically**
4. **Add confidence intervals and significance tests**
5. **Conduct error analysis by segment/category**
6. **Test on full dataset (200K rows)**
7. **Explore alternative segmentation methods** (hierarchical, DBSCAN)
8. **Incorporate profit margins** for true ROI
9. **Model long-term effects** with survival analysis or propensity score matching

---

## References

### Methods
- [Causal Inference for Statistics](https://www.cambridge.org/core/books/causal-inference-for-statistics-social-and-biomedical-sciences/71126BE90C58F1A431FE9B2DD07938AB)
- [EconML Library](https://econml.azurewebsites.net/)
- [Uplift Modeling](https://arxiv.org/abs/1804.00503)

### Implementation
- [CausalForestDML Documentation](https://econml.azurewebsites.net/spec/estimation/dml.html#causal-forest-dml)
- [Price Elasticity Estimation](https://en.wikipedia.org/wiki/Price_elasticity_of_demand)

---

## See Also
- [Data Documentation](data.md)
- [Experiment Log](experiments.md)
- [Model Cards](models/)
