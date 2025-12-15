# Pricing Analytics

# 🛍️ Customer Segmentation & Uplift Modeling for Retail Promotion Strategy

[![Python](https://img.shields.io/badge/python-3.9+-blue.svg)](https://www.python.org/downloads/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Code style: black](https://img.shields.io/badge/code%20style-black-000000.svg)](https://github.com/psf/black)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

---

## 📌 Project Overview

This project leverages historical retail transaction data to identify customer segments and evaluate the impact of promotional discounts on sales. By combining unsupervised learning (KMeans clustering) with rule-based personas and uplift modeling, we generate insights to optimize targeting, timing, and discount strategy for personalized marketing.

---

## 🧠 Objectives

- Segment customers based on transactional behavior and demographics
- Estimate price elasticity for each segment and product category
- Evaluate uplift in revenue from promotional discounts
- Present findings through an interactive Power BI dashboard

---

## 🗂️ Data Sources

The dataset is sourced from [Kaggle Retail Transaction Dataset](https://www.kaggle.com/datasets/fahadrehman07/retail-transaction-dataset) and includes:

- `CustomerID`, `ProductID`, `ProductCategory`
- `Quantity`, `Price`, `TotalAmount`, `DiscountApplied(%)`
- `Competitor Price`, `Seasonal Factor`, `TransactionDate`

---

## 🔍 Methodology

### 1. **Data Preparation**
- Cleaned and standardized transaction data
- One-hot encoded categorical variables
- Engineered features: `Revenue`, `Treatment`, `Elasticity`, `Uplift`

### 2. **Customer Segmentation**
- Applied KMeans clustering (k=7) on normalized behavioral features
- Labeled each customer with a `Segment`

### 3. **Rule-Based Persona Assignment**
- Defined personas using spend level, discount sensitivity, elasticity, and category preference:

Each customer was classified into a persona using the following logic:

DAX
Persona = 
SWITCH(TRUE(),
    [Avg Spend] >= 300 && [Avg Discount%] < 10 && [Avg Elasticity] > -0.2, "Loyal Spenders",
    [Avg Spend] < 150 && [Avg Discount%] >= 10 && [Avg Elasticity] < -0.4, "Bargain Hunters",
    [Avg Discount%] >= 5 && [Avg Discount%] < 15 && [Avg Elasticity] < -0.5, "Functional Deal Seekers",
    [Avg Discount%] >= 10 && [Avg Elasticity] < -0.6 && [Avg Spend] < 100, "Impulse Buyers",
    "General Shopper"
)


### 4. **Uplift Modeling**
- Two-model regression approach:
  - Model 1: Revenue for treated group (promo applied)
  - Model 2: Revenue for control group (no promo)
- Computed uplift as: `Predicted_Treated - Predicted_Control`

### 5. **Persona × Product Strategy Mapping**
- Mapped each persona to their best-performing product category
- Identified combinations with high uplift and low elasticity loss

---

## 📊 Power BI Dashboard

The final output includes a multi-page Power BI report featuring:

- 🔹 Marketing Overview
- 🔹 Sales Overview 
- 🔹 Promo Effect Overview
- 🔹 Customer Segmentation profile
- 🔹 Strategic recommendations matrix

---

## 📦 Files Included

| File                          | Description                          |
|-------------------------------|--------------------------------------|
| `retail_sales.csv`            | Cleaned retail transaction dataset   |
| `customer_profiles.csv`       | Aggregated customer-level summary    |
| `uplift_summary.csv`          | Uplift scores by segment/category    |
| `retail_uplift_ready.csv`     | Final dataset for Power BI dashboard |
| `PowerBI_Dashboard.pbix`      | Interactive report (not in repo — see release) |

---

## 🚀 Key Results

- Identified 7 distinct customer segments with unique behaviors
- Uplift modeling revealed that only 3 of 7 segments respond positively to promos
- Segment-persona matching improved campaign targeting accuracy
- Persona × Category × Season insights support a smarter promo calendar

---

## 🚀 Quick Start

### Prerequisites
- Python 3.9 or higher
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/Charlie2698619/Pricing-Analytics.git
cd Pricing-Analytics

# Create virtual environment
conda create -n pricing-analytics python=3.9
conda activate pricing-analytics

# Install dependencies
pip install -r requirements.txt

# (Optional) Install pre-commit hooks
pip install pre-commit
pre-commit install
```

### Running the Analysis

```bash
# Open Jupyter notebook
jupyter lab

# Navigate to notebooks/Segmentation and pricing elasticity.ipynb
```

For detailed setup instructions, see [docs/setup.md](docs/setup.md).

---

## 📚 Documentation

- **[Setup Guide](docs/setup.md)** - Environment setup and installation
- **[Data Documentation](docs/data.md)** - Data sources, schema, and processing
- **[Methodology](docs/methodology.md)** - Analysis approach and modeling techniques
- **[Experiment Log](docs/experiments.md)** - Tracked experiments and findings
- **[Model Cards](docs/models/)** - Model documentation templates
- **[Contributing Guide](CONTRIBUTING.md)** - How to contribute to this project

---

## 📂 Project Structure

```
Pricing-Analytics/
├── .github/              # GitHub templates and workflows
│   ├── ISSUE_TEMPLATE/   # Issue templates (bug, experiment, data, feature)
│   ├── workflows/        # GitHub Actions (notebook check, linting)
│   └── pull_request_template.md
├── data/                 # Data files (gitignored)
├── docs/                 # Documentation
│   ├── setup.md
│   ├── data.md
│   ├── methodology.md
│   ├── experiments.md
│   └── models/
├── notebooks/            # Jupyter notebooks
│   └── Segmentation and pricing elasticity.ipynb
├── powerbi/              # Power BI assets
│   └── Segmentation and Price Elasticity.pdf
├── src/                  # Python modules (to be created)
├── tests/                # Unit tests (to be created)
├── CLAUDE.md             # Project contract for Claude Code
├── SKILL.md              # Reusable DS/ML workflows
├── CONTRIBUTING.md       # Contributing guidelines
├── README.md             # This file
└── requirements.txt      # Dependencies
```

---

## 🔨 Development

### Running Tests
```bash
# Coming soon - tests not yet implemented
pytest tests/
```

### Code Quality
```bash
# Format code
black .
isort .

# Lint code
flake8 .

# Clear notebook outputs
jupyter nbconvert --clear-output --inplace notebooks/*.ipynb
```

### Creating Issues
Use our issue templates for:
- [🐛 Bug Report](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=bug_report.md)
- [🧪 Experiment Proposal](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=experiment_proposal.md)
- [📊 Data Issue](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=data_issue.md)
- [✨ Feature Request](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=feature_request.md)

---

## 🤝 Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for:
- Development setup
- Workflow guidelines
- Code standards
- Pull request process

**Quick contribution workflow**:
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes following our code standards
4. Commit using conventional commits (`git commit -m 'feat: add amazing feature'`)
5. Push to your branch (`git push origin feature/amazing-feature`)
6. Open a Pull Request

---

## 📈 Roadmap

### Current Focus (v1.0 - Foundation)
- [ ] Establish baseline model (Issue #1)
- [ ] Implement train/validation/test split (Issue #2)
- [ ] Investigate negative uplift scores (Issue #3)

### Next Steps (v2.0 - Reproducibility)
- [ ] Extract notebook code to `src/` modules (Issue #4)
- [ ] Create clean requirements.txt (Issue #5)
- [ ] Set up artifact structure per CLAUDE.md (Issue #6)
- [ ] Add data validation checks (Issue #7)

### Future Enhancements (v3.0+)
- [ ] Compare uplift methods systematically (Issue #8)
- [ ] Add segment profiling and interpretation (Issue #9)
- [ ] Create model evaluation reports and cards (Issue #10)

See [GitHub Projects](https://github.com/Charlie2698619/Pricing-Analytics/projects) for detailed tracking.

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 📬 Contact

**Project Maintainer**: Charlie Chen
🌐 [LinkedIn](https://www.linkedin.com/in/charliechen2698619/)
📧 [Open an Issue](https://github.com/Charlie2698619/Pricing-Analytics/issues)

---

## 🙏 Acknowledgments

- Data source: [Kaggle Retail Transaction Dataset](https://www.kaggle.com/datasets/fahadrehman07/retail-transaction-dataset)
- EconML library for causal inference tools
- Community contributors and reviewers

---

**Built with Claude Code** 🤖

