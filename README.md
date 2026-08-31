# World Bank Economic Classification in R

![QDA decision boundaries](images/qda_decision_boundaries.png)

## Project overview

This project uses World Bank indicators to investigate whether developing countries can be classified by broader geographical region and by trade-bloc membership. It combines data wrangling, exploratory diagnostics, quadratic discriminant analysis (QDA) and logistic regression.

**Tools:** R, tidyverse, ggplot2, MASS, klaR, broom, R Markdown.

## Data

The analysis covers **24 developing countries** across Asia, Africa and Latin America over **2000-2022**. The final modelling data contains indicators for:

- GDP growth
- GDP per capita
- foreign direct investment
- carbon-emission intensity
- methane emissions
- government health expenditure
- measles immunisation

The World Bank CSV is included in `data/` and the source is documented in `data/README.md`.

## Modelling approach

### Regional classification

QDA was used to test whether GDP growth and carbon-emission intensity could classify observations into Africa, Asia or Latin America. The QDA decision-boundary plot reports an apparent training error rate of 51.8%, while evaluation on the held-out test set produced a 43.94% misclassification rate. This indicates that regional classification using GDP growth and carbon-emission intensity remained relatively weak overall, although the model performed better for Latin American observations than for Asian or African observations.

### Trade-bloc classification

A logistic-regression model used time and seven economic, environmental and health indicators to predict trade-bloc membership. On the test data, the reported classification performance was:

- **Sensitivity:** 94.85%
- **Specificity:** 91.89%
- **Misclassification rate:** 14.39%

GDP growth was not statistically significant in the fitted trade-bloc model, while several health, environmental and GDP-per-capita indicators were associated with classification.

![Trade-bloc carbon intensity](images/trade_bloc_carbon_intensity.png)

## Repository structure

```text
world-bank-economic-classification-r/
├── world_bank_economic_classification.Rmd
├── README.md
├── packages.R
├── .gitignore
├── data/
│   ├── README.md
│   └── Indicators.csv
├── images/
│   ├── qda_decision_boundaries.png
│   ├── regional_classification_results.png
│   └── trade_bloc_carbon_intensity.png
└── report/
    └── world_bank_economic_classification.pdf
```

## Reproducing the report

In R/RStudio:

```r
source("packages.R")
rmarkdown::render("world_bank_economic_classification.Rmd")
```

## Interpretation and limitations

This is an observational classification study and does not establish causal effects of trade-bloc membership or geography. The QDA analysis also has important distributional limitations that are discussed directly in the report, including non-normality/outliers and uneven classification performance across regions.
