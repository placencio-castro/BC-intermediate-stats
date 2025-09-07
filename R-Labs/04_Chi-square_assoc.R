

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
  setwd("SET THE DIRECTORY TO YOUR  THE FOLDER WHERE THE MCAS.dta file is")
  
# Here you are loading the data into the object called MCAS 
  MCAS <- as_tibble(read.dta13("MCAS.dta"))
  

  
  # Create a cross tab for the variables of interest
  table=table(MCAS$gender, MCAS$classint)
  table

  chi_1 <- chisq.test(table)
  
  chi_1$expected



  # Create Numerical Variable and recode it
  MCAS$combint <- car::recode(as.numeric(MCAS$classint) , "1=1; 2=2; 3=3; 4=3") 

  MCAS$combint <- factor(MCAS$combint, 
                      levels = c(1,2,3), 
                      labels = c("<=219", "220-239", "240-280")) 


  table2 <- table(MCAS$gender, MCAS$combint)
  table2

  # Create a table displaying group poportions and the chi-square p-value
  table_chi1 <- tableby(gender ~ combint , data = MCAS, test = T, numeric.test="fe", total=TRUE) 
  summary(table_chi1, title = "ELA achievement levels by gender", text = T)

  # Run only the chi-square test
  chi_2 <- chisq.test(table2)
  chi_2
  
  
  # From the chi_2 object, retrieve observed and expected for all the groups.
  male_obs <- chi_2$observed[1,]
  male_exp <- chi_2$expected[1,]
  male_stdres <- chi_2$stdres[1,]
  female_obs <- chi_2$observed[2,]
  female_exp <- chi_2$expected[2,]
  femmale_stdres <- chi_2$stdres[2,]
  
  
  # Create a table with expected frequencies
  chi_2tab <- data.frame(male_obs=male_obs,
                         male_exp=male_exp,
                         male_stdres=male_stdres,
                         female_obs=female_obs,
                         female_exp=female_exp,
                         femmale_stdres=femmale_stdres)
  
  # Print the Table
  knitr::kable(chi_2tab, 
               col.names = c("Male Obs.", "Male Exp.", "Male Std. Res.", 
                             "Female Obs.", "Female Exp.", "Female Std. Res."),
               digits = 3)
  
  
