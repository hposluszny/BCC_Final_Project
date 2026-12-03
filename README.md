# Body Composition Calibration Study: DATA 550 Final Project

**Author:** Hannah Posluszny

## Project Overview

This project demonstrates a reproducible workflow for evaluating agreement between body composition assessment methods using synthetic data.

The analysis is based on the structure of the Body Composition Calibration (BCC) Study conducted in Guatemala City, Guatemala.

The analysis compares fat mass estimates obtained using:

- Dual-energy X-ray absorptiometry (DXA)
- Bioelectrical impedance analysis (BIA)
- Deuterium oxide dilution (D2O)
- Air displacement plethysmography (ADP)

DXA serves as the reference method.

## Data

The project uses a fully synthetic dataset containing 80 fictional participants.

The synthetic data preserve the variable structure of the original BCC dataset but contain no actual participant measurements.

File: `data/BCC_synthetic.csv`

All results are illustrative and do not represent actual findings from the BCC Study.

## Project Organization

- `data/BCC_synthetic.csv`: Synthetic participant data
- `code/00_clean_data.R`: Data preparation and cleaning
- `code/01_table1.R`: Code for generating Table 1
- `code/02_figure1_bland_altman.R`: Code for generating Figure 1
- `code/03_render_report.R`: Code for rendering the report
- `BCC_Analysis.Rmd`: R Markdown report
- `Makefile`: Automated workflow
- `output/`: Generated tables, figures, and report

## Analysis

### Table 1: Participant Characteristics and Body Composition

Table 1 presents descriptive statistics by sex, including age, anthropometric measurements, fat mass, and fat-free mass.

The code used to generate Table 1 is located in:

`code/01_table1.R`

### Figure 1: Bland-Altman Analysis

Figure 1 evaluates agreement between fat mass estimates obtained using BIA, D2O dilution, and ADP compared with DXA.

The plots display mean differences and 95% limits of agreement for each method.

The code used to generate Figure 1 is located in:

`code/02_figure1_bland_altman.R`

## Reproducing the Analysis

The project requires R, GNU Make, and Pandoc. The lockfile records R 4.6.1. RStudio includes Pandoc. If the terminal cannot find it, add Pandoc to `PATH` or set `RSTUDIO_PANDOC` to the folder containing it.

On Windows, use Git Bash with Chocolatey’s GNU Make. If `which make` shows that Git Bash is using Rtools Make, run this first:

```bash
export PATH="/c/ProgramData/chocolatey/bin:$PATH"
```

From the project directory, run:

```bash
make install
make
```

`make install` restores the package versions recorded in `renv.lock`. Run it again whenever you pull changes to `renv.lock` to synchronize your project library.

`make` generates `data/clean/BCC_analysis.rds` from the included synthetic CSV, then builds the table, figure, and final report. Open `output/BCC_Analysis.html` to view the report.

## Build the Docker image

Start Docker Desktop on Windows or macOS, or Docker Engine on Linux. From the repository root, run:

```bash
docker build -t bcc-final-project:test .
```

The Dockerfile restores the R packages from `renv.lock`. A prebuilt image is available in the [public Docker Hub repository](https://hub.docker.com/r/hposluszny/bcc-final-project).

## Generate the report with Docker

From the repository root, run:

```bash
make report
```

On Windows, run this in Git Bash with Chocolatey’s GNU Make. You can also invoke it directly:

```bash
/c/ProgramData/chocolatey/bin/make.exe report
```

The target pulls the published image, creates the local `report` folder if needed, and mounts it into the container. When the run finishes, open `report/BCC_Analysis.html`. The target requires no local Docker build or R installation.


## Notes

This project was developed for DATA 550 at Emory University.

The dataset and results are synthetic and are intended solely to demonstrate reproducible data analysis.