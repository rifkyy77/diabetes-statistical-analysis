# Diabetes Statistical Analysis

A statistical analysis of diabetes data in R, using descriptive statistics, charts, and hypothesis tests.

University team project for the Probability and Statistics course at Universitas Multimedia Nusantara (UMN).

**Live report:** https://rifkyy77.github.io/diabetes-statistical-analysis/

## Data

`diabetes.csv` has 50 records, 25 with diabetes and 25 without. The data comes from the [Diabetes Dataset on Kaggle](https://www.kaggle.com/datasets/mathchi/diabetes-data-set).

## Results

The significance level is 0.05.

| Question | Method | Result |
|---|---|---|
| Is glucose normally distributed? | Shapiro-Wilk | No (W = 0.951, p = 0.039) |
| Is the average glucose different from 100? | One-sample t-test | Yes, the average is 127.38 (p < 0.001) |
| Is the average BMI different between the two groups? | Two-sample t-test (Welch) | No significant difference (p = 0.081) |
| Does blood pressure change with age? | Simple linear regression | Yes, but age explains only about 14% of the variation (R² = 0.137, p = 0.008) |
| Is a BMI above 30 associated with diabetes? | Chi-square | Yes (p = 0.022) |

![Glucose by diabetes outcome](images/glucose_by_outcome.png)

![Age and blood pressure](images/age_blood_pressure.png)

## Limitations

- The sample is small, with only 50 records.
- Some values are recorded as 0, such as BMI (2 records) and blood pressure (3 records). These are probably missing values, and they were not removed.
- The results show associations, not causes.

This is a student project and is not medical advice.

## How to run

Open the folder in RStudio, install the packages, then run `analysis.R` for the tests or `plots.R` for the charts.

To rebuild the web report in `docs/`, knit `report.Rmd` or run:

```r
rmarkdown::render("report.Rmd", output_file = "index.html", output_dir = "docs")
```

```r
install.packages(c("dplyr", "ggplot2", "moments", "rmarkdown"))
```

The code comments are in Indonesian.

## Team

Mochamad Rifky Fauzan, Revand Anrian Putra, Vilbert Nusantara
