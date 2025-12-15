# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Complete GitHub repository setup
  - Issue templates (bug, experiment, data issue, feature request)
  - Pull request template with DS/ML checklist
  - GitHub Actions workflows (notebook check, linting, data validation)
  - CONTRIBUTING.md with development guidelines
  - Comprehensive documentation in `docs/` directory
- Documentation structure
  - Setup guide (`docs/setup.md`)
  - Data documentation (`docs/data.md`)
  - Methodology documentation (`docs/methodology.md`)
  - Experiment log (`docs/experiments.md`)
  - Model card template (`docs/models/model_card_template.md`)
- Development tooling
  - Pre-commit hooks configuration
  - EditorConfig for consistent coding styles
  - Project metadata (pyproject.toml)
  - Makefile for common commands
- Enhanced README with badges, quick start, and roadmap
- Project contracts (CLAUDE.md, SKILL.md)

### Changed
- Updated .gitignore to exclude data files properly
- Removed committed CSV files from git tracking
- Enhanced .gitignore with ML artifacts patterns

### Fixed
- Data file tracking issue (files now properly gitignored)

---

## [0.1.0] - 2024-12 (Initial Release)

### Added
- Initial analysis implementation
  - Customer segmentation using KMeans (k=7)
  - Price elasticity estimation by segment × product category
  - Three uplift modeling approaches:
    - Two-Model regression
    - Inverse Propensity Weighting (IPW)
    - CausalForestDML
- Data processing pipeline
  - Simulated competitor pricing
  - Seasonal factor extraction
  - One-hot encoding for categorical variables
- Power BI dashboard
  - Marketing overview
  - Sales overview
  - Promo effect overview
  - Customer segmentation profile
  - Strategic recommendations matrix
- Jupyter notebook with complete analysis workflow
- README with project overview and methodology

### Known Issues
- No baseline model established (Issue #1)
- No train/validation/test split (Issue #2)
- All uplift scores are negative - needs investigation (Issue #3)
- Code not modularized - all in notebook (Issue #4)
- Requirements.txt is bloated conda export (Issue #5)
- No artifact structure (Issue #6)
- No data validation checks (Issue #7)
- Uplift methods not systematically compared (Issue #8)

---

## Release Notes Format

Each release should follow this structure:

### [Version] - YYYY-MM-DD

#### Added
- New features

#### Changed
- Changes to existing functionality

#### Deprecated
- Features that will be removed in future releases

#### Removed
- Features that have been removed

#### Fixed
- Bug fixes

#### Security
- Security-related changes

---

## Version History

- **v0.1.0** - Initial release with exploratory analysis
- **Unreleased** - GitHub setup and documentation

---

## Links

- [GitHub Releases](https://github.com/Charlie2698619/Pricing-Analytics/releases)
- [Issue Tracker](https://github.com/Charlie2698619/Pricing-Analytics/issues)
- [Project Board](https://github.com/Charlie2698619/Pricing-Analytics/projects)
