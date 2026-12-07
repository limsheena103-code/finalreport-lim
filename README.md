# ELOVL2 Methylation, Age, and Alzheimer's Disease

This project examines DNA methylation at cg16867657, a CpG site in the *ELOVL2*
gene whose methylation is believed to increase with age. It regresses
methylation on chronological age and Alzheimer's status to see whether
Alzheimer's samples show accelerated aging.

## Data

The data come from the Kaggle dataset
[Age Assessment & Disease Risk Prediction](https://www.kaggle.com/datasets/marquis03/age-assessment-and-disease-risk-prediction).
The full download is too large to include in this repository (about 9.5 GB
compressed and 61 GB uncompressed), so two smaller files are included instead:

- `data/trainmap.csv`: sample ID, age, gender, sample type, and disease status
  for each training sample, extracted from the Kaggle download.
- `output/elovl2.rds`: methylation values at cg16867657 for every training
  sample, created by `code/01_clean_data.R` from `traindata.csv` in the Kaggle
  download.

Note: `output/elovl2.rds` is included because the full methylation file is too
large for GitHub.

## Building the Report with Docker

### Docker Image

The image is public on DockerHub:
https://hub.docker.com/r/sheenalim/elovl2-report

To build the image yourself, run from the project folder:

```
docker build -t sheenalim/elovl2-report .
```

You don't need to build it to run the report. The command below downloads the
image from DockerHub automatically the first time.

### Running the Automated Report

Run the command for your system from the project folder:

Mac or Linux:

```
make docker-run-mac
```

Windows (Git Bash):

```
make docker-run-windows
```

Windows uses a separate command because Git Bash needs an extra `/` at the
start of the mounted folder path.

This runs the container with the `report` folder mounted. When it finishes,
the compiled report is saved as `report/finalproject2_Lim.html`.

## Building the Report without Docker

### Synchronizing the Package Environment

This project uses [renv](https://rstudio.github.io/renv/) to record the exact
versions of the R packages used to create the report. The versions are listed
in `renv.lock`.

Before building the report for the first time, run this from the project
folder:

```
make install
```

This runs `renv::restore()`, which installs the package versions listed in
`renv.lock` into a library for this project only. It does not change the
packages installed elsewhere on your computer. The first time, renv may install
itself automatically before restoring the other packages.

### Building the Report

Run from the project folder to create `finalproject2_Lim.html`:

```
make
```

Run to delete generated outputs:

```
make clean
```

Note: `elovl2.rds` is not deleted.

## Files in Repo

- `code/01_clean_data.R`: Extracts cg16867657 from the raw data, joins it to
  identifying sample information, and saves it as `output/data_clean.rds`
- `code/02_make_table.R`: Fits the regression model and saves
  `output/table_one.rds` and `output/fit.rds`
- `code/03_make_figure.R`: Makes the scatterplot of methylation by age and
  saves `output/figure_one.png`
- `finalproject2_Lim.Rmd`: R Markdown report that creates the `.html`
- `makefile`: Runs the scripts in order to make the report
- `Dockerfile`: Build the Docker image that creates the
  report
- `report/`: Where the Docker commands save the compiled report