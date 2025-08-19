knitr::opts_chunk$set(echo = TRUE, comment = ">")
options(repos = c(CRAN = "https://cran.cnr.berkeley.edu/"))
rm(list=ls())
#knitr::purl(input = "06_TwoWay_ANOVA.Rmd", output = "06_TwoWay_ANOVA.R",documentation = 0)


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
                         "formatR",
                         "vtable",      # Nice descriptive table
                         "ggpubr",
                         "kableExtra",
                         "knitr")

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
  data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/Lab_6_RQ1.dta"))


descriptive_table <- data %>%
  group_by(Adult, Consequence) %>%
  summarise(
    Mean_Time = mean(Time),
    SD_Time = sd(Time),
    Count = n()
  ) %>%
  bind_rows(
    data %>%
      group_by(Consequence) %>%
      summarise(
        Adult = "Mean",
        Mean_Time = mean(Time),
        SD_Time = sd(Time),
        Count = n()
      ),
    data %>%
      group_by(Adult) %>%
      summarise(
        Consequence = "Mean",
        Mean_Time = mean(Time),
        SD_Time = sd(Time),
        Count = n()
      ),
    data %>%
      summarise(
        Adult = "Total",
        Consequence = "Grand Mean",
        Mean_Time = mean(Time),
        SD_Time = sd(Time),
        Count = n()
      )
  )


# Display the table
knitr::kable(descriptive_table,
      col.names = c("Adult Type", "Consequence", "Mean", "SD", "N"),
      caption = "Time to repeat behavior by Adult and Consequence",
      digits = 2)


leveneTest(Time ~ Consequence*Adult, data = data, center = "mean")


anova1 <- aov(Time ~ Consequence * Adult, data = data)

summary(anova1)


# Create a data frame for predicted values
pred_anova1 <- expand.grid(
  Consequence = levels(data$Consequence),
  Adult = levels(data$Adult)
)

# Add predicted values to the data frame
pred_anova1$Predicted_Time <- predict(anova1, newdata = pred_anova1)


# Plot 1
ggplot(pred_anova1, aes(x = Adult, y = Predicted_Time, color = Consequence, group = Consequence)) +
  geom_line() +
  geom_point() +
  labs(title = "Marginal Means Estimated by ANOVA Model",
       x = "Consequence", y = "Predicted Time") +
  theme_minimal()



# Plot 2
ggplot(pred_anova1, aes(x = Consequence, y = Predicted_Time, color = Adult, group = Adult)) +
  geom_line() +
  geom_point() +
  labs(title = "Marginal Means Estimated by ANOVA Model",
       x = "Consequence", y = "Predicted Time") +
  theme_minimal()



# Run the tukey test and save it into the tukey_results object
tukey_results <- TukeyHSD(anova1)

# From the Tukey results, extract the relevant information (the comparisons among Adult type)
tukey_results$Adult

# Run the Scheffe test and save it into the scheffe_results object
scheffe_results <- ScheffeTest(anova1, which = "Adult")

# From the Scheffe results, extract the relevant information (the comparisons among Adult type)
scheffe_results$Adult

# Games Howell?

games_howell_test(data = data, Time ~ Adult)
?games_howell_test
