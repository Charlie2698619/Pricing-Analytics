# Data Documentation

This document describes the data sources, schema, and processing steps for the Pricing Analytics project.

---

## Data Source

**Primary Dataset**: [Kaggle Retail Transaction Dataset](https://kaggle.com/datasets/fahadrehman07/retail-transaction-dataset)

- **Size**: 200,000 transactions
- **Period**: July 2023 - April 2024 (10 months)
- **Format**: CSV

---

## Data Schema

### Raw Dataset

| Column | Type | Description | Example |
|--------|------|-------------|---------|
| `CustomerID` | int | Unique customer identifier | 589267 |
| `ProductID` | str | Product category code (A-D) | B |
| `Quantity` | int | Units purchased (1-9) | 5 |
| `Price` | float | Unit price in USD | 39.44 |
| `TransactionDate` | datetime | Transaction timestamp | 2023-12-25 08:52:00 |
| `PaymentMethod` | str | Payment type | Credit Card, Debit Card, PayPal, Cash |
| `ProductCategory` | str | Product type | Clothing, Electronics, Books, Home Decor |
| `DiscountApplied(%)` | float | Discount percentage (0-20%) | 10.19 |
| `TotalAmount` | float | Total transaction value | 137.97 |
| `StoreLocation` | str | Store address | Dropped in processing |

### Engineered Features

| Column | Type | Description | Source |
|--------|------|-------------|--------|
| `Competitor Price` | float | Simulated competitor pricing | Monte Carlo simulation (±10% volatility) |
| `Seasonal Factor` | str | Seasonal category | Time series decomposition (Low/Medium/High) |
| `Segment` | int | Customer segment (0-6) | KMeans clustering |
| `Elasticity` | float | Price elasticity by segment × category | Log-log regression |
| `Treatment` | int | Promotion indicator (0/1) | Discount > 1% threshold |
| `Uplift Score` | float | Estimated treatment effect | CausalForestDML |

---

## Data Processing Pipeline

### 1. Data Loading

```python
retail_df = pd.read_csv('Retail_Transaction_Dataset.csv', parse_dates=['TransactionDate'])
retail_df = retail_df.sample(frac=0.2, random_state=42)  # 20% sample for runtime
```

**Note**: Current analysis uses 20% sample (20,000 rows). Full dataset processing is planned.

### 2. Feature Engineering

#### Competitor Pricing (Simulated)
```python
def simulate_competitor_pricing(prices, volatility=0.1):
    return prices * np.random.normal(1, volatility, len(prices))
```

#### Seasonal Factors
- Extracted from quantity time series
- Seasonal decomposition (multiplicative, period=4)
- Z-score binning: Low (z ≤ -1), Medium (|z| < 1), High (z ≥ 1)

#### One-Hot Encoding
- Applied to: `ProductID`, `PaymentMethod`, `ProductCategory`, `Seasonal Factor`
- Method: `OneHotEncoder(sparse_output=False, handle_unknown='ignore')`

### 3. Customer Segmentation

**Method**: KMeans clustering (k=7)

**Features Used**:
- Quantity
- Price
- DiscountApplied(%)
- TotalAmount
- Competitor Price
- One-hot encoded categorical features

**Preprocessing**: StandardScaler normalization

### 4. Elasticity Estimation

**Method**: Log-log regression by Segment × ProductCategory

```python
log(Quantity) = α + β × log(Price) + ε
```

Where β is the price elasticity.

### 5. Treatment Definition

```python
Treatment = 1 if DiscountApplied(%) > 1 else 0
```

**Distribution**:
- Treated (discount >1%): 95.1%
- Control (discount ≤1%): 4.9%

⚠️ **Note**: Severe imbalance - addressed with resampling in uplift models.

---

## Data Quality Issues

### Known Issues

1. **Treatment Imbalance** (Issue #3)
   - 95% treated vs 5% control
   - May affect uplift model reliability
   - Resampling applied, but limited control data

2. **Simulated Features** (Limitation)
   - Competitor Price is simulated (not real)
   - Seasonal Factor derived from same dataset
   - May not reflect true market dynamics

3. **Sample Size** (Issue #2)
   - Using 20% sample (20K rows) of 200K dataset
   - Runtime optimization, but may miss patterns
   - Full dataset analysis planned

4. **Missing Baseline** (Issue #1)
   - No baseline model for comparison
   - Can't assess if uplift models are better than simple alternatives

5. **No Train/Test Split** (Issue #2)
   - Models evaluated on training data
   - Risk of overfitting
   - Cross-validation not applied

### Data Validation Checks (Planned)

- [ ] Schema validation
- [ ] Missing value checks
- [ ] Outlier detection
- [ ] Distribution monitoring
- [ ] Data leakage checks

---

## Data Files

### Available Files

| File | Rows | Description | Status |
|------|------|-------------|--------|
| `Retail_Transaction_Dataset (raw data).csv` | 200,000 | Original Kaggle dataset | Gitignored |
| `retail_uplift.csv` | 20,000 | Processed with Two-Model uplift | Gitignored |
| `retail_uplift_causalforestDML.csv` | 20,000 | Final output with CausalForest uplift | Gitignored |
| `dim_time.csv` | 19,590 | Time dimension for Power BI | Gitignored |

**Note**: Data files are gitignored. Download from [Kaggle](https://kaggle.com/datasets/fahadrehman07/retail-transaction-dataset).

---

## Data Privacy & Ethics

- **Source**: Publicly available Kaggle dataset
- **PII**: Customer IDs are anonymized
- **Usage**: Educational/analytical purposes only
- **Compliance**: No real customer data used

---

## Future Improvements

1. Use full 200K row dataset
2. Add real competitor pricing data (if available)
3. Implement proper train/validation/test split
4. Add data quality monitoring
5. Document data versioning strategy
6. Create data validation tests

---

## References

- [Kaggle Dataset](https://kaggle.com/datasets/fahadrehman07/retail-transaction-dataset)
- [Methodology Documentation](methodology.md)
- [Experiment Log](experiments.md)
