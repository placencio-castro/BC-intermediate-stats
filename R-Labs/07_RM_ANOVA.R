  knitr::opts_chunk$set(echo = TRUE, comment = ">")
  options(repos = c(CRAN = "https://cloud.r-project.org"))
  rm(list = ls())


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
  data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/ADHD_mph.dta"))

table_indep <- tableby(Gender ~ D0 + D15 + D30 + D60,    
                       test = F, 
                       numeric.test = "anova",
                       data = data)

names(data)

summary(table_indep, title = "Descriptive Statistics - Dosage by Gender", 
        text = T, digits = 2)


### This dataset is in Wide format. First we need to reshape into long format so we can use the aov() function.
  
  # Create an individual ID.
  data$id <- 1:24
  
  # Reshape from wide to long
  long_data <- pivot_longer(
    data = data,
    cols = starts_with("D"),
    names_to = "Dosage",
    values_to = "Responses"
  )


  ez_model <- ezANOVA(data = long_data, dv = .(Responses), wid = .(id), within = .(Dosage), return_aov = TRUE)
  
  print(ez_model$`Mauchly's Test for Sphericity`)
  

  # Convert to an ANOVA model using aov_ez
  aov_model <- aov_ez("id", "Responses", long_data, within = "Dosage")

  summary(aov_model)
  

  # Convert to an ANOVA model using aov_ez


  summary(aov_model)
  
  # Obtain emmeans from the ANOVA model
  emmeans_table <- emmeans(aov_model, "Dosage", adjust = "bonferroni")
  summary(emmeans_table)
  
  # Perform pairwise comparisons
  pairwise_comparisons <- pairs(emmeans_table, adjust = "bonferroni" )
  
  # Print the pairwise comparisons
  print(pairwise_comparisons, digits = 2)
  




custom_y_limits <- c(39, 45)

plotmeans(Responses~Dosage, mean.labels=TRUE, data = long_data,
           barwidth=2, ylim = c(39,45), 
           main=c("Mean number of correct responses by Dosage"),
           xlab="Dosage",
           ylab="Number of Correct Responses", 
           bars = F,
           digits = 1)


# Calculate mean and standard error for the groups
  summary_data <- long_data %>%
    group_by(Dosage) %>%
    summarise(mean_responses = mean(Responses),
              se_responses = sd(Responses) / sqrt(n()))

# Create the plot
  means_plot <-  ggplot(summary_data, aes(x = Dosage, y = Responses)) +
    geom_errorbar(data = summary_data, aes(y = mean_responses, ymin = mean_responses - se_responses, ymax = mean_responses + se_responses),
                  width = 0.2, color = "blue") +
    geom_point(data = summary_data, aes(y = mean_responses), size = 5, color = "black", shape = 18) +
    labs(title = "Mean number of correct responses by Dosage",
         x = "Dosage",
         y = "Number of Correct Responses") +
    ylim(33,48)
  
  means_plot
