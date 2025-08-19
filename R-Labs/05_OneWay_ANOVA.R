

rm(list=ls())

#knitr::purl(input = "05_OneWay_ANOVA.Rmd", output = "05_OneWay_ANOVA.R",documentation = 0)


# List of packages to install
packages_to_install <- c("tidyverse",   # Multipurpose package
                         "readstata13", # to read Stata data sets
                         "DescTools",   # for ScheffeTest function
                         "psych", 
                         "car",         # Levene's and contrast
                         "rstatix",     # Games-HOwell Test
                         "arsenal",     # tableby function
                         "MASS", 
                         "gplots",      # means plot
                         "formatR",
                         "ggpubr")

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
  course_data <- as_tibble(read.dta13("~/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/Lab_5_ANOVA.dta"))


table_indep <- tableby(Course ~ Time , data = course_data,
                       test = T, numeric.test = "anova")

summary(table_indep, title = "Task Time by Course Type ", text = T, digits = 2)



leveneTest(Time ~ Course, data = course_data, center = "mean")

summary(aov(Time ~ Course, data = course_data))

# Save ANOVA results in object anova_results
anova_results <- aov(Time ~ Course, data = course_data)

#Calculate Tukey the post hoc analyses
TukeyHSD(anova_results)


ScheffeTest(anova_results)

games_howell_test(data = course_data, Time ~ Course)


plotmeans(Time~Course, mean.labels=T, data = course_data,
                         barwidth=2, ylim = c(40,100), xlab="Course",
                         ylab="Time (in seconds)", bars = TRUE,
                         main=c("Mean Task Completion Time by Course"),
                         digits = 1)
?plotmeans

group_means <- course_data %>%
  group_by(Course) %>%
  summarise(mean_time = mean(Time))

means_plot <- ggboxplot(course_data, x = "Course", y = "Time", color = "Course") +
  geom_hline(yintercept = mean(course_data$Time), linetype = 2) +
  stat_compare_means(method = "anova", label.y = 120, label.x=3) +
  stat_compare_means(label = "p.signif", method = "t.test",
                     ref.group = ".all.")


# Add means to the ggboxplot
means_plot +
  geom_text(data = group_means, aes(x = Course, y = mean_time, label = round(mean_time, 2)),
            vjust = -0.5, size = 3, color = "red") +
              ggtitle("Boxplot: Average Task Completion Time by Course") +
  labs(subtitle = "Note: Number inside the box represents the mean")

  
