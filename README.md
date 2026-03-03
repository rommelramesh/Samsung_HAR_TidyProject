# Samsung HAR Tidy Data Project

## Overview
This repository contains the analysis of the Samsung wearable accelerometer dataset.  
The goal was to create a **tidy dataset** with the average of each mean and standard deviation measurement for each subject and activity.

## Files

- **run_analysis.R** – R script that:
  1. Merges training and test datasets.
  2. Extracts mean and standard deviation measurements.
  3. Adds descriptive activity names.
  4. Cleans and labels variable names.
  5. Creates a tidy dataset with averages per subject and activity.

- **tidy_data.txt** – The tidy dataset produced by `run_analysis.R`.

- **CodeBook.md** – Describes the variables, dataset, and transformations applied.

## How to Run

1. Download and unzip the dataset from:  
   [UCI HAR Dataset](http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones)  
   into the same folder as `run_analysis.R`. Make sure the folder is named **UCI HAR Dataset**.

2. Open RStudio (or R console) and set the working directory to this folder.

3. Run the script:

```r
source("run_analysis.R")