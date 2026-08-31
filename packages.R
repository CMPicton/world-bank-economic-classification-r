packages <- c("tidyverse", "ggplot2", "dplyr", "knitr", "kableExtra", "MASS", "broom", "klaR")
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing)
