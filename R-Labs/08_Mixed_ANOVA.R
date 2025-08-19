
  options(repos = c(CRAN = "https://cloud.r-project.org"))
  rm(list = ls())


knitr::purl(input = "08_Mixed_ANOVA.Rmd", output = "MixedAnova.R", documentation = 2L)

# List of packages to install
packages_to_install <- c("tidyverse",   # Multipurpose package
                         "readstata13", # to read Stata data sets
                         "DescTools",   # for ScheffeTest function
                         "psych", 
                         "car",         # Levene's and contrast
                         "rstatix",     # Games-Howell Test
                         "arsenal",     # tableby function
                         "MASS", 
                         "gplots",      # means plot
                         "ez",          # RM ANOVA
                         "lsmeans",     # pairwise comparisons
                         "afex",        #ezAOV function
                         "kableExtra") 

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
  data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/GradMarks.dta"))
  
  
  names(data) <- c("ID","Gender","Dr.Field", "Dr.Smith", "Dr.Welch", "Dr.Death")

table_indep <- tableby(Gender ~ Dr.Field + Dr.Smith + Dr.Welch + Dr.Death,    
                       test = F, 
                       numeric.test = "anova",
                       data = data)

summary(table_indep, title = "Descriptive Statistics - Dosage by Gender", 
        text = T, digits = 2)


### This dataset is in Wide format. First we need to reshape into long format so we can use the aov() function.

  # Reshape from wide to long
  long_data <- pivot_longer(
    data = data,
    cols = c("Dr.Field","Dr.Smith", "Dr.Welch", "Dr.Death"),
    names_to = "Grader",
    values_to = "Score"
  )

  # Run The ANOVA model
  mixed_anova <- ezANOVA(data = long_data,
                       dv = .(Score), # Replace 'DV' with the name of your 
                                      # dependent variable column
                       wid = .(ID), # Subject identifier
                       within = .(Grader), # Within-subjects factor
                       between = .(Gender), # Between-subjects factor
                       detailed = TRUE)
  
  print(mixed_anova$`Mauchly's Test for Sphericity`)
  
  

  # Run Levene's test across the four levels of Grader using a user defined function.
  levene_results <- by(long_data, long_data$Grader, function(my_grader) {
    leveneTest(Score ~ Gender, data = my_grader, center = "mean")
  })
  
  # Print the results
  print(levene_results)

    mixed_anova <- ezANOVA(data = long_data,
           dv = .(Score), # Replace 'DV' with the name of your 
                          # dependent variable column
           wid = .(ID), # Subject identifier
           within = .(Grader), # Within-subjects factor
           between = .(Gender), # Between-subjects factor
           detailed = TRUE)
  
  kable(mixed_anova$ANOVA, digits = 3,
        caption = "Mixed ANOVA Table")
  
  # Sphericity not assumed - Adjusted p-values 
  print(mixed_anova$`Sphericity Corrections`)

  # Extract means for each combination of Grader and Gender
  interaction_means <- aggregate(Score ~ Gender + Grader, data = long_data, FUN = mean)

  ggplot(interaction_means, aes(x = Gender, y = Score, group = Grader, color = Grader)) +
    geom_line() +
    geom_point() +
    labs(x = "Gender", y = "Mean Score", color = "Grader") +
    theme_minimal()



  ggplot(interaction_means, aes(x = Grader, y = Score, group = Gender, color = Gender)) +
    geom_line() +
    geom_point() +
    labs(x = "Gender", y = "Mean Score", color = "Grader") +
    theme_minimal()


  # Define the same anova model to extract the means (Results are equivalent to prior mod)
  aov_model <- aov_ez("ID", "Score", long_data, within = "Grader", between = "Gender")

  # Obtain emmeans from the ANOVA model
  emmeans_table <- emmeans(aov_model, "Grader")
  summary(emmeans_table)
  
  # Perform pairwise comparisons
  pairwise_comparisons <- pairs(emmeans_table, adjust = "bonferroni" )
  
  # Print the pairwise comparisons
  print(pairwise_comparisons, digits = 2)
  

