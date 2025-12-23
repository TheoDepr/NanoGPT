# Repo-Init

[![CI](https://github.com/username/repo-init/workflows/CI/badge.svg)](https://github.com/username/repo-init/actions)
[![codecov](https://codecov.io/gh/username/repo-init/branch/main/graph/badge.svg)](https://codecov.io/gh/username/repo-init)
[![Python 3.12+](https://img.shields.io/badge/python-3.12+-blue.svg)](https://www.python.org/downloads/)
[![Code style: ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)](https://github.com/astral-sh/ruff)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

A perfect starting point to build Python side projects with modern development practices. Only step needed is to remove the .git folder and use the Makefile to initialize a new project.

## Features

- 🚀 **Modern Python setup** with `pyproject.toml` and `uv`
- ⚡ **Fast dependency management** with `uv` (replaces pip/pip-tools)
- 🧹 **Code quality tools**: Ruff for linting and formatting
- 🔒 **Security scanning** with Bandit
- ✅ **Testing** with pytest and coverage reporting
- 🔄 **Pre-commit hooks** for automated code quality checks
- 🤖 **GitHub Actions CI/CD** pipeline
- 📦 **Dependency management** with Dependabot
- 🎯 **Make commands** for common development tasks

## Quick Start

1. **Clone and setup**:

   ```bash
   git clone <your-repo-url>
   cd repo-init
   make setup
   ```

2. **Start developing**:

   ```bash
   # Run tests
   make test

   # Format and lint code
   make format
   make lint

   # Security check
   make security-check

   # Run all checks
   make all
   ```

## Development

### Prerequisites

- Python 3.12+
- [uv](https://docs.astral.sh/uv/) (for fast dependency management)
- Git

### Setup Development Environment

```bash
# Install uv (if not already installed)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install development dependencies
make install-dev

# Install pre-commit hooks
uv run pre-commit install

# Run all checks
make all
```

### Available Make Commands

- `make setup` - Set up the development environment with uv
- `make test` - Run tests with coverage
- `make lint` - Run linting checks
- `make format` - Format code with ruff
- `make security-check` - Run security checks with bandit
- `make clean` - Clean up build artifacts
- `make all` - Run all checks (format, lint, security, test)

### Manual uv Commands

```bash
# Sync dependencies
uv sync --dev

# Add a new dependency
uv add requests

# Add a development dependency
uv add --dev mypy

# Run commands in the virtual environment
uv run pytest
uv run ruff check .
```

### Project Structure

```text
repo-init/
├── src/
│   └── repo_init/
│       ├── __init__.py
│       └── main.py
├── tests/
│   ├── __init__.py
│   └── test_main.py
├── .github/
│   ├── workflows/
│   │   ├── ci.yml
│   │   └── pr_agent.yml
│   └── dependabot.yml
├── .pre-commit-config.yaml
├── pyproject.toml
├── uv.lock
├── Makefile
└── README.md
```

## CI/CD

This project uses GitHub Actions for continuous integration:

- **Code Quality**: Runs ruff linting and formatting checks
- **Security**: Bandit security scanning
- **Testing**: pytest with coverage reporting
- **Multi-Python**: Tests against Python 3.12 and 3.13

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run the test suite: `make all`
5. Commit your changes (pre-commit hooks will run automatically)
6. Push to your fork and create a pull request

## License

See [LICENSE](LICENSE) file for details.
