# Environment Setup

This guide will help you set up the development environment for the Pricing Analytics project.

---

## Prerequisites

- Python 3.9 or higher
- Git
- (Optional) Anaconda/Miniconda for conda environments

---

## Installation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/Charlie2698619/Pricing-Analytics.git
cd Pricing-Analytics
```

### 2. Create Virtual Environment

#### Option A: Using Conda (Recommended)

```bash
conda create -n pricing-analytics python=3.9
conda activate pricing-analytics
```

#### Option B: Using venv

```bash
python -m venv venv

# On macOS/Linux
source venv/bin/activate

# On Windows
venv\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

**Note**: The current `requirements.txt` is a conda export with 649 packages. A minimal requirements file is planned (see Issue #5).

### 4. Verify Installation

```bash
python -c "import pandas, numpy, sklearn, statsmodels, econml; print('All dependencies installed successfully!')"
```

### 5. Set Up Jupyter (Optional)

```bash
# Install Jupyter if not already installed
pip install jupyter jupyterlab

# Register the environment as a kernel
python -m ipykernel install --user --name=pricing-analytics --display-name="Pricing Analytics"

# Launch Jupyter
jupyter lab
```

---

## Development Tools (Optional)

### Pre-commit Hooks

Install pre-commit hooks for automated code quality checks:

```bash
pip install pre-commit
pre-commit install
```

This will automatically:
- Clear Jupyter notebook outputs
- Format code with Black
- Sort imports with isort
- Check for trailing whitespace
- Validate YAML/JSON files

### Code Formatters

```bash
pip install black isort flake8
```

Usage:
```bash
# Format code
black .

# Sort imports
isort .

# Lint code
flake8 .
```

---

## Project Structure

After setup, your directory should look like:

```
Pricing-Analytics/
├── .github/              # GitHub templates and workflows
├── data/                 # Data files (large files gitignored)
├── docs/                 # Documentation (you are here!)
├── notebooks/            # Jupyter notebooks
├── src/                  # Python modules (to be created)
├── tests/                # Unit tests (to be created)
├── .gitignore
├── CONTRIBUTING.md
├── README.md
└── requirements.txt
```

---

## Troubleshooting

### Import Errors

If you encounter import errors:
1. Ensure you activated the virtual environment
2. Reinstall dependencies: `pip install -r requirements.txt`
3. Check Python version: `python --version` (should be 3.9+)

### Jupyter Kernel Not Found

```bash
# List available kernels
jupyter kernelspec list

# Reinstall kernel
python -m ipykernel install --user --name=pricing-analytics
```

### Package Conflicts

If you have package version conflicts:

```bash
# Create fresh environment
conda env remove -n pricing-analytics
conda create -n pricing-analytics python=3.9
conda activate pricing-analytics
pip install -r requirements.txt
```

---

## Next Steps

- Read the [Data Guide](data.md) to understand data sources
- Review the [Methodology](methodology.md) for analysis approach
- Check [CONTRIBUTING.md](../CONTRIBUTING.md) for development workflow
- Browse [experiments.md](experiments.md) to see past analyses

---

## Getting Help

- Open an issue using the [bug report template](../.github/ISSUE_TEMPLATE/bug_report.md)
- Check existing [GitHub issues](https://github.com/Charlie2698619/Pricing-Analytics/issues)
- Review [CONTRIBUTING.md](../CONTRIBUTING.md) for development guidelines
