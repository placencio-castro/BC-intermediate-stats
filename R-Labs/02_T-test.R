

# List of packages to install
packages_to_install <- c("tidyverse", "foreign", "readstata13", 
                         "psych", "naniar", "car", "arsenal")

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

package

# This line is defining the working directory. Don't forget to update your working 
# directory when using this code
  setwd("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/2024_02-Spr_MESA_IntermediateStats/03_RLabs")
  
# Here you are loading the data into the object called MCAS 
  MCAS <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/MCAS.dta"))

# Note that the code below is using the describe function, inside the subset function, 
# which is keeping only the relevant columns and putting them into the object 
# "descriptives"
  descriptives <- subset(psych::describe(MCAS), select = -c(1,6:7)) 
  descriptives

# When putting variables in a function, you must identify the variables in from the 
# dataset by separating the dataset name and the variable name with a "$"

t.test(MCAS$naepread, mu=255, alternative="two.sided")


# Make the subsample by excluding all cases from district 2.

  subsample<-subset(MCAS, MCAS$district!=2)

# Now you can view the subsample to see that there are less cases. 

  View(subsample)

table_indep <- tableby(district ~ naepread , data = subsample, test = F) 
summary(table_indep, title = "NAEP reading scores by District", text = T)


  subsample$district <- as.factor(subsample$district)

  ggplot(subsample) +
    geom_histogram(aes(x = naepread, fill = district),
                   binwidth = 10,
                   alpha = 0.5,
                   position = "identity") +
    labs(title = "NAEP reading scores by District",
         x = "Values",
         y = "Frequency") 

# Recoding district variable in the subsample dataset as strings
  districtString <- replace(subsample$district, list=c(1,3), values=c("1", "3"))
  
# Run Levene's test
  leveneTest(subsample$naepread~districtString, center="median")
  

t.test(naepread~district, alternative="two.sided", data=subsample)



# Here you are loading the data into the object called MCAS 
  WEIGHT <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/weight.dta"))
  View(WEIGHT)

table_paired <- tableby( ~ Before + After , data = WEIGHT, test = F) 
summary(table_paired, title = "Before and After Descriptives", text = T)

# This tests the paired sample correlations, which is by default included in the SPSS output
  cor.test(WEIGHT$After, WEIGHT$Before)



  t.test(WEIGHT$After, WEIGHT$Before, alternative="two.sided", paired=TRUE)
  
