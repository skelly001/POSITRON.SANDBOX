# POSITRON.SANDBOX

R package for collaborative data science workflow in Positron/VSCode.

## Overview

This package enables a dual-sandbox workflow where:
- **Script Sandbox** (`r_script_sandbox`) contains R scripts tracked by git/GitHub
- **Data Sandbox** (`data_sandbox`) contains output files shared via OneDrive (not git-tracked)

Both sandboxes maintain identical folder structures, making it easy to switch between them while keeping code and data separate.

## Installation

```r
# Install dependencies first
install.packages(c("glue", "stringr", "crayon", "this.path", "rprojroot"))

# Install from local source
devtools::install_local("path/to/POSITRON.SANDBOX")
```

## Configuration

Set environment variables in your `.Renviron` file or VSCode settings:

```
SCRIPT_PATH=C:/Users/username/dev/r_script_sandbox
DATA_PATH=C:/Users/username/OneDrive - PNNL/Documents/data_sandbox
```

For VSCode, add to `settings.json`:
```json
{
  "positron.sandbox.scriptPath": "C:/Users/username/dev/r_script_sandbox",
  "positron.sandbox.dataPath": "C:/Users/username/OneDrive - PNNL/Documents/data_sandbox"
}
```

## Usage

### Basic Functions

```r
library(POSITRON.SANDBOX)

# Switch between script and data directories
# Call from within your R script
switch_data_script_wd_positron(this.path::this.dir())

# Get data directory path without changing wd
data_dir <- data_wd_positron(this.path::this.dir(), set_wd = FALSE)

# Get script directory path without changing wd
script_dir <- script_wd_positron(this.path::this.dir(), set_wd = FALSE)

# Convenience function to get data directory
data_path <- dd()

# Synchronize folder structures
synchronize_folder_structure()

# Setup sandbox environment (run on startup)
setup_sandbox_positron()
```

### With VSCode Extension

This package is designed to work with the `positron-sandbox-workflow` VSCode extension, which provides:
- Keyboard shortcuts for directory switching
- Command palette integration
- Project selection UI
- Automatic folder synchronization

## Key Differences from ADDINS.PNNL

This package is adapted for Positron/VSCode and differs from the RStudio version:

1. **No RStudio API dependency** - Uses `this.path::this.dir()` instead
2. **Works with VSCode extension** - Designed to be called from TypeScript
3. **Environment variable flexibility** - Can use VSCode settings or .Renviron
4. **No Shiny GUI** - UI handled by VSCode extension

## Requirements

- R >= 3.5.0
- Positron IDE or VSCode with R extension
- Required packages: glue, stringr, crayon, this.path, rprojroot

## License

Artistic-2.0

## Authors

PNNL Data Science Team
