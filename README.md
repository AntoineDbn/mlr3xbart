# mlr3xbart

[![R-CMD-check](https://github.com/AntoineDbn/mlr3xbart/actions/workflows/check.yaml/badge.svg)](https://github.com/AntoineDbn/mlr3xbart/actions/workflows/check.yaml)
`mlr3xbart` is an extension for the [mlr3](https://mlr3.mlr-org.com/) ecosystem that integrates the **Accelerated BART (XBART)** algorithm for regression tasks.

## Installation

Before installing this package, you must ensure that the `XBART` engine is installed on your system.

### Prerequisites (Windows)
The installation of `XBART` requires the **GSL** (GNU Scientific Library). On Windows, make sure you have installed `mingw-w64-x86_64-gsl` via Rtools45 (using the `pacman` command in the Rtools Bash).

### Installing the Package
```R
# 1. Install the engine from GitHub
remotes::install_github("JingyuHe/XBART")

# 2. Install the mlr3 interface
remotes::install_github("AntoineDbn/mlr3xbart")