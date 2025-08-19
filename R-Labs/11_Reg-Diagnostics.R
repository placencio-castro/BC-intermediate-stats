

#knitr::purl(input = "Lab10_MultReg.Rmd", output = "Lab10_MultReg.R", documentation = 0)
# List of packages to install
packages_to_install <- c("tidyverse",   # Multipurpose package
                         "readstata13", # to read Stata data sets
                         "DescTools",   # for ScheffeTest function
                         "psych", 
                         "car",         # Levene's and contrast
                         "kableExtra",
                         "stargazer",
                         "xtable",
                         "sjPlot",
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
  data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/collegestudent.dta"))
  
  data$id <- 1:dim(data)[1]

  

psych::describe(data[,c(12,7)])


hist(data$hrstv, breaks = 12,
     main = "Histogram Hours Watching TV")

hist(data$hrsstudy, breaks = 15,
     main = "Histogram Hours Studying")






  ggplot(data, aes(x = hrstv, y = hrsstudy)) +
    geom_point() +
    geom_smooth(method = "lm", se = TRUE) + # Adding regression line with 95% CI
    labs(title = "Scatter - Hours Watching TV and Hours Studying ",
         x = "Hrs watching tv",
         y = "Hrs studying") +
    theme_minimal()


  model1 <- lm(hrsstudy ~ hrstv, data = data)
  
  summary(model1) 


    # qqplot normality check
    qqPlot(model1) # Are residuals normally distributed?
    
    # residual plot (Linearity and homogeneity)
    plot(model1$fitted.values, model1$residuals) 
    

  # Create Leverage (hat) values
  data$leverage <- hatvalues(model1,infl = lm.influence(model1, do.coef = TRUE))
  
  # Create centered leverage (as SPSS does)
  data$cent_leverage <- data$leverage - 1/50
  
  sorted_data <- data[order(data$hrstv), ]
  tail(sorted_data[,c(7,21,22)])



  cutoff1 <- 2*((1+1)/50)

# Plot the boxplot with jitter
ggplot(data, aes(x = "", y = cent_leverage)) +
  geom_boxplot(fill = "lightblue") +          # Boxplot
  geom_hline(yintercept = cutoff1, linetype = "dashed", color = "blue") + 
  geom_jitter(width = 0.15, color = "blue", size = 1.5) +  # Jitter plot
  labs(title = "Boxplot of Centered Leverage Values",
       y = "Centered Leverage") +
    ylim(0, 0.10) +  
  theme_minimal()


library(ggplot2)

ggplot(data, aes(x = "", y = cent_leverage)) +
  geom_boxplot(fill = "lightblue") +  # Boxplot
  geom_hline(yintercept = cutoff1, linetype = "dashed", color = "blue") + 
  geom_jitter(width = 0.15, color = "blue", size = 1.5) +  # Jitter plot
  labs(title = "Boxplot of Centered Leverage Values",
       y = "Centered Leverage") +
  ylim(0, 0.10) +
  theme_minimal() +
  geom_text(aes(label = ifelse(cent_leverage > cutoff1, id, "")), # Add labels for points above the cutoff
            vjust = -0.5, hjust = -0.2, color = "red", size = 3)




cutoff2 <- 3*((1+1)/50)

# Plot the boxplot with jitter
ggplot(data, aes(x = "", y = cent_leverage)) +
  geom_boxplot(fill = "lightblue") +          # Boxplot
  geom_hline(yintercept = cutoff2, linetype = "dashed", color = "blue") + 
  geom_jitter(width = 0.15, color = "blue", size = 1.5) +  # Jitter plot
  labs(title = "Boxplot of Centered Leverage Values",
       y = "Centered Leverage") +
    ylim(0, 0.15) +  
  theme_minimal()



  data$studentized_residuals <- rstudent(model1)

  ggplot(data, aes(x = model1$fitted.values, y = studentized_residuals)) +
    geom_point() +
    geom_hline(yintercept = 2, linetype = "dashed", color = "blue") + 
    geom_smooth(method = "lm", se = TRUE) + # Adding regression line with 95% CI
    labs(title = "Scatter - Studentized Residuals and Predicted Values",
         x = "Unstandardized predicted values",
         y = "Studentized Residuals") +
    theme_minimal() +
    geom_text(aes(label = ifelse(studentized_residuals > 2, id, "")), # Add labels
            vjust = -0.5, hjust = -0.2, color = "red", size = 3)




  ggplot(data, aes(x = hrstv, y = studentized_residuals)) +
    geom_point() +
    geom_hline(yintercept = 2, linetype = "dashed", color = "blue") + 
    geom_smooth(method = "lm", se = TRUE) + # Adding regression line with 95% CI
    labs(title = "Scatter - Studentized Residuals and Predicted Values",
         x = "Hours Watching TV predicted values",
         y = "Studentized Residuals") +
    theme_minimal() +
   geom_text(aes(label = ifelse(studentized_residuals > 2, id, "")), # Add labels 
            vjust = -0.5, hjust = -0.2, color = "red", size = 3)


# Compute Cook's Distance
data$cooks_d <- cooks.distance(model1)

# Plot the boxplot with jitter
ggplot(data, aes(x = "", y = cooks_d)) +
  geom_boxplot(fill = "lightblue") +          # Boxplot
  geom_hline(yintercept =  4/48, linetype = "dashed", color = "blue") + 
  #geom_jitter(width = 0.15, color = "blue", size = 1.5) +  # Jitter plot
  labs(title = "Boxplot of Cook's Distance",
       y = "Cook's Distance") +
    ylim(0, 0.15) +  
  theme_minimal() +
   geom_text(aes(label = ifelse(cooks_d > 4/48, id, "")), # Add labels 
            vjust = -0.5, hjust = -0.2, color = "red", size = 3)

# Compute DFFITS
dffits <- dffits(model1)

data$std_dffits <- dffits / sqrt(1 - data$cent_leverage)



# Plot the boxplot with jitter
ggplot(data, aes(x = "", y = std_dffits)) +
  geom_boxplot(fill = "lightblue") +          # Boxplot
  geom_hline(yintercept = 2*sqrt((1+1)/50), linetype = "dashed", color = "blue") + 
  #geom_jitter(width = 0.15, color = "blue", size = 1.5) +  # Jitter plot
  labs(title = "Boxplot of Standardized DFFITS Values",
       y = "STD DFFITS") +
    ylim(0, 0.6) +  
  theme_minimal() +
   geom_text(aes(label = ifelse(std_dffits > 2*sqrt((1+1)/50), id, "")), # Add labels 
            vjust = -0.5, hjust = -0.2, color = "red", size = 3)

tail(data[,c(20,25)])

# Compute DFBETAS
dfbetas <- dfbetas(model1)
data$dfbeta <-  dfbetas[,2] 


  ggplot(data, aes(x = model1$fitted.values, y = dfbeta)) +
    geom_point() +
    geom_hline(yintercept = 2/sqrt(50), linetype = "dashed", color = "blue") + 
    geom_hline(yintercept = -1*(2/sqrt(50)), linetype = "dashed", color = "blue") + 
    geom_smooth(method = "lm", se = TRUE) + # Adding regression line with 95% CI
    labs(title = "Scatter - Studentized Residuals and Predicted Values",
         x = "Unstandardized predicted values",
         y = "Studentized Residuals") +
    theme_minimal() +
    geom_text(aes(label = ifelse(dfbeta > 2/sqrt(50), id, "")), # Add labels
            vjust = -0.5, hjust = -0.2, color = "red", size = 3) +
     geom_text(aes(label = ifelse(dfbeta < -1*(2/sqrt(50)), id, "")), # Add labels
            vjust = -0.5, hjust = -0.2, color = "red", size = 3)

    ?plot_model
    # Quick model diagnostics
    plot_model(model1, type = "diag")

    
    # Studentized Residuals, Leverage, Cook's Distance
    influencePlot(model1, main="Influence Plot", 
                  sub="Circle size proportional to Cook's Distance" )
  
    
