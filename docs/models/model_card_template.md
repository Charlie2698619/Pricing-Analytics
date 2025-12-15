# Model Card: [Model Name]

## Model Details

**Model Name**: [e.g., CausalForestDML Uplift Model]
**Version**: [e.g., v1.0]
**Date**: [YYYY-MM-DD]
**Model Type**: [e.g., Causal Inference, Classification, Regression]
**Framework**: [e.g., EconML, scikit-learn, PyTorch]
**Developed By**: [Name/Team]
**Run ID**: `[YYYYMMDD_<git_sha>_<model_name>]`

---

## Intended Use

### Primary Use Case
[Describe the main purpose of this model]

Example: *Estimate individual-level treatment effects of promotional discounts on customer revenue to enable targeted marketing campaigns.*

### Intended Users
[Who should use this model?]

Example: *Marketing analysts, campaign managers, and data scientists optimizing promotion strategies.*

### Out-of-Scope Uses
[What this model should NOT be used for]

Example:
- Should not be used for customer credit scoring
- Should not be applied to different product categories without retraining
- Should not be used for long-term customer lifetime value prediction

---

## Training Data

### Source
- **Dataset**: [Name and source]
- **Size**: [Number of rows]
- **Period**: [Date range]
- **Sampling**: [Full data or sample?]

### Features
| Feature | Type | Description |
|---------|------|-------------|
| Feature1 | float | Description |
| Feature2 | categorical | Description |

### Treatment & Outcome
- **Treatment**: [Variable name and definition]
- **Outcome**: [Variable name and what it measures]
- **Treatment prevalence**: [X% treated, Y% control]

### Data Split
- **Train**: [X%]
- **Validation**: [Y%]
- **Test**: [Z%]
- **Split method**: [Random, temporal, stratified]

---

## Model Architecture

### Algorithm
[Brief description of the modeling approach]

Example: *Double machine learning with causal forests (CausalForestDML). Uses RandomForestRegressor for outcome modeling and LogisticRegression for treatment propensity, combined with 100-tree causal forest.*

### Hyperparameters
```python
{
    "n_estimators": 100,
    "min_samples_leaf": 10,
    "max_depth": None,
    "random_state": 42
}
```

### Training Procedure
[How was the model trained?]

---

## Evaluation

### Metrics
| Metric | Value | Baseline | Interpretation |
|--------|-------|----------|----------------|
| AUUC | [X] | [Y] | Area under uplift curve |
| Qini Coefficient | [X] | [Y] | Targeting efficiency |
| Mean Uplift | [X] | [Y] | Average treatment effect |

### Baseline Comparison
[What was the model compared against?]

Example: *Compared against random uplift assignment and mean revenue prediction.*

### Cross-Validation
[How was the model validated?]

Example: *5-fold cross-validation with stratification by customer segment.*

### Confidence Intervals
[Statistical uncertainty]

Example: *Bootstrap 95% CI: [$X, $Y]*

---

## Performance by Subgroup

### Segment-Level Performance
| Segment | Uplift | Count | Confidence |
|---------|--------|-------|------------|
| Segment 0 | [X] | [N] | [CI] |
| Segment 1 | [X] | [N] | [CI] |

### Product Category Performance
| Category | Uplift | Count | Confidence |
|----------|--------|-------|------------|
| Clothing | [X] | [N] | [CI] |
| Electronics | [X] | [N] | [CI] |

---

## Ethical Considerations

### Fairness
[Are there any fairness concerns?]

Example:
- Model may under-predict uplift for low-frequency customers due to data scarcity
- No demographic fairness checks performed (demographic data not available)

### Privacy
[How is customer privacy protected?]

Example:
- Customer IDs are anonymized
- Individual predictions should not be reverse-engineered to identify customers
- Aggregate reporting recommended

### Potential Biases
[Known biases or limitations]

Example:
- Model trained on discount >1% threshold - may not generalize to other promo types
- Historical bias: Past promotional strategies may affect current predictions

---

## Limitations

### Data Limitations
- [List data-related limitations]

Example:
- Observational data, not from randomized experiment
- 95% treatment prevalence limits control group learning
- Competitor price is simulated, not observed

### Model Limitations
- [List model-related limitations]

Example:
- Assumes no unmeasured confounders (strong causal assumption)
- Does not capture long-term effects beyond immediate transaction
- Treats all discounts equally regardless of magnitude

### Applicability Constraints
- [When this model should not be used]

Example:
- Do not use for product categories not in training data
- Do not use for time periods > 3 months after training (model drift)
- Do not use for customers with <3 historical transactions

---

## Recommendations

### Deployment Guidelines
[How should this model be used in production?]

Example:
1. Target customers with predicted uplift > $10
2. Monitor uplift distribution weekly for drift
3. Retrain model quarterly with fresh data
4. A/B test targeting strategy before full rollout

### Monitoring
[What should be monitored?]

Example:
- **Model performance**: Track actual uplift vs predicted
- **Data drift**: Monitor feature distributions
- **Treatment prevalence**: Ensure sufficient control group
- **Business metrics**: ROI of targeted campaigns

### Retraining Triggers
[When should the model be retrained?]

Example:
- Every 3 months (scheduled)
- If model performance drops >10%
- If treatment strategy changes significantly
- If new product categories introduced

---

## Artifacts

### Saved Files
```
artifacts/<run_id>/
├── model.pkl              # Trained model
├── params.json            # Hyperparameters
├── metrics.json           # Evaluation metrics
├── feature_importance.csv # Feature contributions
└── reports/
    ├── evaluation.md      # Full evaluation report
    ├── uplift_curve.png   # Uplift visualization
    └── segment_analysis.png
```

### Reproducibility
- **Git commit**: [hash]
- **Random seed**: 42
- **Python version**: 3.9
- **Key dependencies**: econml==0.15.1, scikit-learn==1.5.1

---

## References

### Documentation
- [Methodology](../methodology.md)
- [Experiment Log](../experiments.md)
- [Data Documentation](../data.md)

### Papers
- [List relevant papers/resources]

---

## Contact

**Model Owner**: [Name]
**Questions**: [Open an issue](https://github.com/Charlie2698619/Pricing-Analytics/issues)

---

**Last Updated**: [YYYY-MM-DD]
**Version History**:
- v1.0 (YYYY-MM-DD): Initial release
