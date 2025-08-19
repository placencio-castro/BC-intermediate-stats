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
                         "kableExtra",
                         "stargazer") 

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
  data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/MCAS.dta"))
  


  correlation <- cor.test(data$sscaleds, data$mscaleds, method = "pearson")
  
  cor_results <- data.frame(corr = correlation$estimate,
                            pvalue = correlation$p.value,
                            sampsize = length(data$mscaleds))
  
  kable(cor_results, digits=3, row.names = F)



  # Perform linear regression
lm_model <- lm(mscaleds ~ sscaleds, data = data)

#Compute the R2
r_squared <- correlation$estimate^2


# Calculate standard error of the estimate
se_estimate <- summary(lm_model)$sigma

# Calculate predicted values from the regression model
data$predicted <- predict(lm_model)

# Calculate lines 2 SD above and below the regression line
data$upper_line <- data$predicted + 2 * se_estimate
data$lower_line <- data$predicted - 2 * se_estimate

# Scatter plot with regression line and 95% confidence interval
ggplot(data, aes(x = sscaleds, y = mscaleds)) +
  geom_point() + # Adding points
  geom_smooth(method = "lm", se = FALSE) + # Adding regression line with 95% CI
  geom_line(aes(y = upper_line), color = "red", linetype = "dashed") + 
  geom_line(aes(y = lower_line), color = "red", linetype = "dashed") +
  labs(x = "Science Scaled Scores", 
         y = "Math Scaled Scores", 
         title = "Scatter Plot of Science and Math Scores") +
  annotate("text", x = max(data$mscaleds), 
           y = min(data$sscaleds), 
           label = paste("r² =", round(r_squared, 2)), hjust = 1) +
  theme_minimal() # Optional: Applying a minimal theme





table_desc <- tableby( ~ mscaleds + sscaleds,    
                       test = F, 
                       numeric.test = "anova",
                       data = data)

summary(table_desc, title = "Descriptive Statistics", 
        text = T, digits = 2)



reg_model <- lm(mscaleds ~ sscaleds, data = data)

stargazer(reg_model, title="Results", header = F, type = 'html')

  data <- data %>%
    mutate(gender_dum = as.numeric(ifelse(gender == "Male", 0, 1)))


  

  # Create District Dummy 1
  data <- data %>% mutate(dist_dum1 = case_when(
                            district == 1 ~ 1,
                            district > 1 ~ 0))
  table(data$dist_dum1) 
    

  # Create District Dummy 2
  data <- data %>% mutate(dist_dum2 = case_when(
                            district == 1 ~ 0,
                            district == 2 ~ 1,
                            district == 3 ~ 0))

  table(data$dist_dum2) 


  data$read_gen <- (data$naepread)*(as.numeric(data$gender_dum))

  head(data$read_gen)
