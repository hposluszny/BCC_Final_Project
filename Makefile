# DATA 550 Final Project
# Reproducible BCC analysis using synthetic data

all: output/BCC_Analysis.html

.PHONY: all install report

install:
	Rscript -e "renv::restore(prompt = FALSE)"

output:
	mkdir output

# Step 1: Clean synthetic data
data/clean/BCC_analysis.rds: data/BCC_synthetic.csv code/00_clean_data.R
	Rscript -e 'source("code/00_clean_data.R")'

# Step 2: Generate Table 1
output/table1.rds: data/clean/BCC_analysis.rds code/01_table1.R | output
	Rscript -e 'source("code/01_table1.R")'

# Step 3: Generate Bland-Altman figure
output/figure1_bland_altman_fm_vs_dxa.png: data/clean/BCC_analysis.rds code/02_figure1_bland_altman.R | output
	Rscript -e 'source("code/02_figure1_bland_altman.R")'

# Step 4: Render final HTML report
output/BCC_Analysis.html: BCC_Analysis.Rmd code/03_render_report.R output/table1.rds output/figure1_bland_altman_fm_vs_dxa.png data/clean/BCC_analysis.rds
	Rscript -e 'source("code/03_render_report.R")'

# Generate the report using the published Docker image
ifeq ($(OS),Windows_NT)
SHELL := bash
endif

report:
	mkdir -p report
ifeq ($(OS),Windows_NT)
	MSYS_NO_PATHCONV=1 docker run --rm --pull=always --mount "type=bind,source=$$(pwd -W)/report,target=/report" hposluszny/bcc-final-project:latest
else
	docker run --rm --pull=always --mount "type=bind,source=$(CURDIR)/report,target=/report" hposluszny/bcc-final-project:latest
endif