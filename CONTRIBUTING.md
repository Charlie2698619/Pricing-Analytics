# Contributing to Pricing Analytics

Thank you for contributing to this project! This guide will help you get started.

---

## Development Setup

### 1. Clone the Repository

```bash
git clone https://github.com/Charlie2698619/Pricing-Analytics.git
cd Pricing-Analytics
```

### 2. Create a Virtual Environment

```bash
# Using conda (recommended)
conda create -n pricing-analytics python=3.9
conda activate pricing-analytics

# Or using venv
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Install Pre-commit Hooks (Optional but Recommended)

```bash
pip install pre-commit
pre-commit install
```

---

## Workflow Guidelines

### Branch Naming Conventions

Use descriptive branch names with prefixes:

- `feature/` - New features or enhancements
  - Example: `feature/add-prophet-forecasting`
- `bugfix/` - Bug fixes
  - Example: `bugfix/fix-elasticity-calculation`
- `experiment/` - Experimental analysis or modeling
  - Example: `experiment/test-xgboost-uplift`
- `docs/` - Documentation updates
  - Example: `docs/add-setup-guide`
- `refactor/` - Code refactoring
  - Example: `refactor/extract-preprocessing-module`

### Commit Message Guidelines

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks
- `experiment`: Experimental work

**Examples:**
```
feat(modeling): Add CausalForestDML uplift estimation

- Implement causal forest for heterogeneous treatment effects
- Add comparison with two-model approach
- Update evaluation metrics

Closes #8
```

```
fix(data): Remove data leakage in feature engineering

- Move competitor price calculation to post-split
- Add temporal validation checks
- Update documentation

Fixes #12
```

---

## Code Standards

### Follow CLAUDE.md Guidelines

This project adheres to the standards defined in `CLAUDE.md`:

- **Reproducibility**: Always set random seeds (`random_seed=42`)
- **Baseline-first**: Establish a baseline before complex models
- **Artifact structure**: Save outputs to `artifacts/<run_id>/`
- **Modularity**: Extract reusable code to `src/` modules
- **Documentation**: Document assumptions, limitations, and decisions

### Python Code Style

- Follow PEP 8
- Use Black for formatting (line length: 88)
- Use isort for import sorting
- Use type hints for function signatures
- Add docstrings to functions and classes

**Example:**
```python
def calculate_price_elasticity(
    quantity: pd.Series,
    price: pd.Series,
    min_samples: int = 10
) -> float:
    """Calculate price elasticity using log-log regression.

    Args:
        quantity: Product quantity purchased
        price: Product price
        min_samples: Minimum samples required for estimation

    Returns:
        Estimated price elasticity (beta coefficient)

    Raises:
        ValueError: If insufficient samples
    """
    if len(quantity) < min_samples:
        raise ValueError(f"Need at least {min_samples} samples")

    # Implementation...
    return elasticity
```

### Jupyter Notebooks

- **Clear outputs before committing**
  ```bash
  jupyter nbconvert --clear-output --inplace notebooks/*.ipynb
  ```
- Ensure notebooks run top-to-bottom without errors
- Use markdown cells to explain methodology and decisions
- Extract complex logic to modules in `src/`
- Keep notebooks focused on narrative and exploration

### Data Handling

- **Never commit large data files** - they're gitignored
- Use sample data for examples (`data/sample_data.csv`)
- Document data sources, versions, and collection dates
- Always check for data leakage in feature engineering
- Validate data quality before modeling

---

## Pull Request Process

### 1. Create a Branch

```bash
git checkout main
git pull origin main
git checkout -b feature/your-feature-name
```

### 2. Make Your Changes

- Follow code standards above
- Add/update tests if applicable
- Update documentation
- Clear notebook outputs

### 3. Test Your Changes

```bash
# Run linters
black .
isort .
flake8 .

# Clear notebooks
jupyter nbconvert --clear-output --inplace notebooks/*.ipynb

# Run tests (if available)
pytest tests/
```

### 4. Commit and Push

```bash
git add .
git commit -m "feat(scope): your change description"
git push -u origin feature/your-feature-name
```

### 5. Create Pull Request

1. Go to GitHub and create a PR
2. Fill out the PR template completely
3. Link related issues
4. Request review

### 6. Address Review Feedback

- Respond to all comments
- Make requested changes
- Push updates to your branch
- Re-request review when ready

### 7. Merge

Once approved:
- Squash and merge (preferred) or merge commit
- Delete your feature branch

---

## DS/ML Experiment Guidelines

### Before Starting an Experiment

1. **Define the objective** - What question are you answering?
2. **Establish a baseline** - What are you comparing against?
3. **Plan metrics** - How will you measure success?
4. **Create an issue** - Use the experiment proposal template

### During the Experiment

1. **Use experiment tracking**
   ```python
   run_id = f"{date}_{git_sha}_{model_name}"
   ```

2. **Save artifacts** to `artifacts/<run_id>/`:
   ```
   artifacts/<run_id>/
   ├── metrics.json
   ├── params.json
   ├── model.pkl
   └── reports/
       ├── evaluation.md
       └── plots/
   ```

3. **Document assumptions** in code and notebooks
4. **Track data version** used for the experiment

### After the Experiment

1. **Compare to baseline** - Did it improve?
2. **Statistical testing** - Is the improvement significant?
3. **Document findings** in experiment log (`docs/experiments.md`)
4. **Create PR** with evaluation report

---

## Testing

### Unit Tests

Place tests in `tests/` directory:

```python
# tests/test_preprocessing.py
import pytest
from src.preprocessing import calculate_elasticity

def test_elasticity_calculation():
    # Test implementation
    assert calculate_elasticity(...) == expected
```

Run tests:
```bash
pytest tests/ -v
```

### Data Validation

Add data quality checks:
```python
# src/validation.py
def validate_schema(df: pd.DataFrame) -> None:
    required_cols = ['CustomerID', 'Price', 'Quantity']
    missing = set(required_cols) - set(df.columns)
    if missing:
        raise ValueError(f"Missing columns: {missing}")
```

---

## Project Structure

```
Pricing-Analytics/
├── .github/              # GitHub templates and workflows
├── artifacts/            # Experiment outputs (gitignored)
├── data/                 # Data files (gitignored except samples)
├── docs/                 # Documentation
├── notebooks/            # Jupyter notebooks
├── src/                  # Reusable Python modules
├── scripts/              # Utility scripts
├── tests/                # Unit tests
├── CLAUDE.md             # Project contract for Claude Code
├── SKILL.md              # Reusable DS/ML workflows
├── CONTRIBUTING.md       # This file
├── README.md             # Project overview
└── requirements.txt      # Dependencies
```

---

## Getting Help

- **Questions**: Open a [discussion](https://github.com/Charlie2698619/Pricing-Analytics/discussions)
- **Bugs**: Use the [bug report template](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=bug_report.md)
- **Features**: Use the [feature request template](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=feature_request.md)
- **Experiments**: Use the [experiment proposal template](https://github.com/Charlie2698619/Pricing-Analytics/issues/new?template=experiment_proposal.md)

---

## Code of Conduct

- Be respectful and professional
- Provide constructive feedback
- Focus on the code, not the person
- Help others learn and grow

---

Thank you for contributing! 🚀
