 

#knitr::purl(input = "10_MultReg.Rmd", output = "MixedAnova.R", documentation = 0)
# List of packages to install
packages_to_install <- c("tidyverse",   # Multipurpose package
                         "readstata13", # to read Stata data sets
                         "DescTools",   # for ScheffeTest function
                         "psych", 
                         "car",         # Levene's and contrast
                         "kableExtra",
                         "stargazer",
                         "xtable",
                         "sjPlot") 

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
  


  # Create Gender Dummy
  data <- data %>%
    mutate(gender_dum = as.numeric(ifelse(gender == "Male", 0, 1)))

  # Create District Dummy 1
  data <- data %>% mutate(dist_dum1 = case_when(
                            district == 1 ~ 1,
                            district > 1 ~ 0))
  
  # Create District Dummy 2
  data <- data %>% mutate(dist_dum2 = case_when(
                            district == 1 ~ 0,
                            district == 2 ~ 1,
                            district == 3 ~ 0))
  
  data$read_gen <- (data$naepread)*(as.numeric(data$gender_dum))

  
  
  corr1 <- cor.test(data$escaleds, data$gender_dum, method = "pearson")
  
  r_sq1 <- corr1$estimate^2

  ggplot(data, aes(x = gender_dum, y = escaleds, color = gender_dum)) +
    geom_point() +
    geom_smooth(method = "lm", se = FALSE) + # Adding regression line with 95% CI
    labs(title = "ELA scaled scores on gender",
         x = "Gender", 
         y = "ELA scaled scores", 
         color = "Gender") +
    annotate("text", x = 0.5, 
             y = 240, 
           label = paste("r² =", round(r_sq1, 3)), hjust = 1)+
    theme_minimal()


  corr2 <- cor.test(data$escaleds, data$dist_dum1, method = "pearson")
  
  r_sq2 <- corr2$estimate^2

  ggplot(data, aes(x = dist_dum1, y = escaleds, color = dist_dum1)) +
    geom_point() +
    geom_smooth(method = "lm", se = FALSE) + # Adding regression line with 95% CI
    labs(title = "ELA scaled scores on District 1",
         y = "ELA scaled scores", 
         x = "District 1", 
         color = "District") +
    annotate("text", x = 0.5, 
             y = 240, 
           label = paste("r² =", round(r_sq2, 3)), hjust = 1)+
    theme_minimal()
  

  corr3 <- cor.test(data$escaleds, data$dist_dum2, method = "pearson")
  
  r_sq3 <- corr3$estimate^2

  ggplot(data, aes(x = dist_dum2, y = escaleds, color = dist_dum2)) +
    geom_point() +
    geom_smooth(method = "lm", se = FALSE) + # Adding regression line with 95% CI
    labs(title = "ELA scaled scores on District 2",
         y = "ELA scaled scores", 
         x = "District 2", 
         color = "District") +
    annotate("text", x = 0.5, 
             y = 240, 
           label = paste("r² =", round(r_sq3, 3)), hjust = 1)+
    theme_minimal()

  corr4 <- cor.test(data$escaleds, data$naepread, method = "pearson")
  
  r_sq4 <- corr4$estimate^2

  ggplot(data, aes(x = naepread, y = escaleds)) +
    geom_point() +
    geom_smooth(method = "lm", se = T) + # Adding regression line with 95% CI
    labs(title = "ELA scaled scores on NAEP reading scores",
         y = "ELA Scaled scores", 
         x = "NAEP Reading Scores", 
         color = "District") +
    annotate("text", x = 150, 
             y = 240, 
            label = paste("r² =", round(r_sq4, 3)), hjust = 1)+
    theme_minimal()



  corr5 <- cor.test(data$escaleds, data$read_gen, method = "pearson")
  
  r_sq5 <- corr5$estimate^2

  ggplot(data, aes(x = read_gen, y = escaleds, color = gender)) +
    geom_point() +
    geom_smooth(method = "lm", se = T) + # Adding regression line with 95% CI
    labs(title = "ELA scaled scores on NAEP reading scores",
         x = "Gender", 
         y = "NAEP Reading scores", 
         color = "District") +
    annotate("text", x = 150, 
             y = 240, 
            label = paste("r² =", round(r_sq5, 3)), hjust = 1)+
    theme_minimal()


  
  # Model 1 - Simple Linear Regression
  model1 <- lm(escaleds ~ gender, data = data)
  summary(model1)
  
  # Model 2 - Miltiple Linear Regression
  model2 <- lm(escaleds ~ gender + gender + dist_dum1 + dist_dum2 + naepread + read_gen, data = data)
  summary(model1)
  
  
  
  
  # Regression Table
  stargazer(model1, model2, title="Results", header = F, type = 'text')
  

  
  # Model Comparison
  model_comp <-  anova(model1, model2)

  stargazer(model_comp, title="Model Comparison", header = F, type = 'text')

  # Obtain residuals for model 2.
  data$residuals <- residuals(model2)
  
  # Plot histogram of residuals
  hist(data$residuals, main = "Histogram of Residuals Multiple Regression Model",
       xlab = "Residuals", breaks = 50)
  
  qqnorm(data$residuals)

  plot(fitted(model2), data$residuals, main = "Residuals vs Fitted", 
       xlab = "Fitted values", ylab = "Residuals")
  
