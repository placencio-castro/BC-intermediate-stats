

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
  

Table=table(MCAS$gender, MCAS$classint)
Table

  chi_1 <- chisq.test(Table)
  
  chi_1$expected



  # Create Numerical Variable and recode it
  MCAS$combint <- car::recode(as.numeric(MCAS$classint) , "1=1; 2=2; 3=3; 4=3") 

  MCAS$combint <- factor(MCAS$combint, 
                      levels = c(1,2,3), 
                      labels = c("<=219", "220-239", "240-280")) 


  Table2 <- table(MCAS$gender, MCAS$combint)
  Table2

table_chi1 <- tableby(gender ~ combint , data = MCAS, test = T, numeric.test="fe", total=TRUE) 
summary(table_chi1, title = "ELA achievement levels by gender", text = T)

  chi_2 <- chisq.test(Table2)
  chi_2
  

  male_obs <- chi_2$observed[1,]
  male_exp <- chi_2$expected[1,]
  male_stdres <- chi_2$stdres[1,]
  female_obs <- chi_2$observed[2,]
  female_exp <- chi_2$expected[2,]
  femmale_stdres <- chi_2$stdres[2,]
  
  
  chi_2tab <- data.frame(#cat=c("<=219","220-239", "240-280"),
                         male_obs=male_obs,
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
  
  ?kable
