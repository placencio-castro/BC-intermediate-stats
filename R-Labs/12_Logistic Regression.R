#knitr::purl(input = "Lab10_MultReg.Rmd", output = "Lab10_MultReg.R", documentation = 0)
# List of packages to install
packages_to_install <- c("tidyverse",   # Multipurpose package
                         "readstata13", # to read Stata data sets
                         "psych", 
                         "car",         # Levene's and contrast
                         "kableExtra",
                         "stargazer",
                         "xtable",
                         "arsenal",     # tableby function
                         "broom",
                         "faraway") # REG Diagnostic 

# Loop through each package
  for (package in packages_to_install) {

    # Check if the packages are not installed
    if (!require(package, character.only = TRUE)) {
    
    # Install the packages (if needed)
    install.packages(package, dependencies = TRUE)
    
    # Load the packages
    library(package, character.only = TRUE)
    }
  }



# This line is defining the working directory. Don't forget to update your working 
# directory when using this code
  setwd("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/2024_02-Spr_MESA_IntermediateStats/03_RLabs")
  
# Here you are loading the data into the object called MCAS 
  data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/GSS2018.dta"), convert.factors = T )


  table_indep <- tableby( ~ as.factor(poorhealth) + race + sex + educ + age , data = data,
                       test = F, numeric.test = "anova")

summary(table_indep, title = "Descriptive Statistics", text = T, digits = 2)


  mod1 <- glm(poorhealth ~ race, 
              family = binomial(link = "logit"), data = data)
  mod2 <- glm(poorhealth ~ race + sex + educ + age, 
              family = binomial(link = "logit"), data = data)



  summary(mod2)
  glance(mod1)
  
  model_summary <- tidy(mod2, exponentiate = TRUE, conf.int = TRUE)
  model_summary

  summary(mod2) 

  glance(mod2) # Model Fit Statistics
  


  # Get the coefficients
  coef_estimates <- coef(mod2)
  
  # Convert coefficients to odds ratios
  odds_ratios <- exp(coef_estimates)
  
  # Get confidence intervals for coefficients
  conf_intervals <- confint(mod2)
  
  # Convert confidence intervals to odds ratios
  odds_ratios_confint <- exp(conf_intervals)

  # Create a summary data frame
  summary_table <- data.frame(
    Coefficient = coef_estimates,
    Odds_Ratio = odds_ratios,
    CI_Lower = odds_ratios_confint[, 1],
    CI_Upper = odds_ratios_confint[, 2]
  )

# Display the summary table
print(summary_table)
  

  mod2_orsummary <- tidy(mod2, exponentiate = TRUE, conf.int = TRUE)
  print(xtable(mod2_orsummary,
             caption = "Odds Ratios and Confidence Intervals"), 
      type = "latex", 
      include.rownames = FALSE,
      comment=FALSE)

anova(mod1, mod2)
?anova


# Extract coefficients
coefficients <- coef(mod2)

# Convert coefficients to odds ratios
odds_ratios <- exp(coefficients)

# Calculate the percentage change in odds
percent_change_in_odds <- (odds_ratios - 1) * 100

# Combine into a data frame for easy viewing
result <- data.frame(
  Predictor = names(coefficients),
  Coefficient = coefficients,
  Odds_Ratio = odds_ratios,
  Percent_Change_in_Odds = percent_change_in_odds
)

# Display the result
print(result, row.names = F)
