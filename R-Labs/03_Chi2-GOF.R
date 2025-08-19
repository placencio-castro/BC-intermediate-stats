

# List of packages to install
packages_to_install <- c("tidyverse", "foreign", "readstata13", 
                         "psych", "naniar", "car", "arsenal", "MASS", "forcats")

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
  MCAS <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/MCAS.dta"))
  

  
  # MCAS$combint <- as.numeric(MCAS$classint) 
  # MCAS$combint <- ifelse(MCAS$combint == 4, 3, MCAS$combint)
  
  table_race <- tableby( ~ race2 , data = MCAS, test = F) 
  summary(table_race, title = "Race Sample Distribution", text = T)


  # Assigning a vector with the frequencies
  obs_freqs <- as.vector(table(MCAS$race2))
    
  # Assigning a Vector with the expected values in each cell 
  exp <- (635/7)/635
  exp_freqs <- rep(exp,7) 
  
  # Run the Test
  chi_test <- chisq.test(c(obs_freqs), p=c(exp_freqs))
  print(chi_test)
  

  # Compute Standardized residuals
  stdresiduals <- (chi_test$observed - chi_test$expected) / sqrt(chi_test$expected)
  
  # Build a reporting table (as in SPSS)
  chi_table <- data.frame(race=c("Asian", "Black", "Hispanic", "Multicultural",
                                 "Native American",  "Other", "White"),
                          observed=chi_test$observed,
                          expected=chi_test$expected,
                          residuals=(chi_test$observed-chi_test$expected),
                          stdresidual=stdresiduals
                          )


  knitr::kable(chi_table,
               col.names = c("Race", "Observed Freq.", "Expected Freq.",
                             "Residuals", "Std. Residual")
               )

  # Build a US Census Frequency Table
  us_census <- data.frame(race=c("Asian", "Black", "Hispanic", "Multicultural", 
                                 "Native American",  "Other", "White"),
                          us_exp_prop=c(0.056, 0.122, 0.153, 0.014, 0.02, 0.005, 0.63),
                          us_exp_count=c(0.056*635, 0.122*635, 0.153*635, 0.014*635, 
                                         0.02*635, 0.005*635, 0.63*635)
                          )
  # Print the Table
  knitr::kable(us_census, 
               col.names = c("Race", "Expected Proportion", "Expected Count"))
  

  chi_test2 <- chisq.test(c(obs_freqs), p=c(us_census$us_exp_prop))
  chi_test2

  chi_table2 <- data.frame(race=c("Asian", "Black", "Hispanic", "Multicultural", 
                                 "Native American",  "Other", "White"),
                          us_exp_prop=c(0.056, 0.122, 0.153, 0.014, 0.02, 0.005, 0.63),
                          us_exp_count=c(0.056*635, 0.122*635, 0.153*635, 0.014*635, 
                                         0.02*635, 0.005*635, 0.63*635),
                          residuals=chi_test2$observed-chi_test2$expected,
                          std_residuals=c(chi_test2$residuals)
                          )
  

  knitr::kable(chi_table2,
               col.names = c("Race", "Expected Proportion", 
                             "Expected Count", "Residuals", "Std. Residuals"))

