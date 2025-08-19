/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	T-tests													 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/



cd "YOUR PATH" // Using menu/point and click: File --> Change working directory

***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 


* Get information on the type of variables 
describe 
describe naepread district

* Basic Descriptive statistics

summarize naepread // commmand can also be shorter: sum


tabulate district // command can also work as "tab"



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** One Sample T-test ***** One Sample T-test ***** One Sample T-test *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

/*
Let's say you are interested in comparing the reading scores from a sample of 4th grade students in Massachusetts who took the National Assessment for Educational Progress to the national average reading score of all 4th grade students who took the NAEP. The average score across the nation is known to be 255, but we do not know the population standard deviation. Since we do not know σ, we must use a t-test. Open MCAS_data.
*/


// 1. Full sample
ttest naepread == 255 

 
/* The last two rows in this table shows the p-values. 
On the left, Ha = sample mean is SMALLER than defined population mean.
On the right, Ha= sample mean is LARGER than defined population mean.
In the middle, Ha: sample mean is different from defined population mean.
The table also reports, t-value (-2.7829), degrees of freedom (634), and variable
descriptive statistics (sample size, mean, std. error, etc.)

. ttest naepread == 255 

One-sample t test
------------------------------------------------------------------------------
Variable |     Obs        Mean    Std. Err.   Std. Dev.   [95% Conf. Interval]
---------+--------------------------------------------------------------------
naepread |     635    250.5881     1.58533    39.94906     247.475    253.7013
------------------------------------------------------------------------------
    mean = mean(naepread)                                         t =  -2.7829
Ho: mean = 255                                   degrees of freedom =      634

   Ha: mean < 255               Ha: mean != 255               Ha: mean > 255
 Pr(T < t) = 0.0028         Pr(|T| > |t|) = 0.0055          Pr(T > t) = 0.9972
*/


******* 95% Confidence interval for the difference as SPSS reports it. *********
// Recall the formula for confidence intervals? Mean +- z-critical * Std.Error 

dis 250.5881 - 255 // difference between sample mean and population mean

// Lower level
display -4.4119 - 1.96*(39.94906/sqrt(635)) // or
dis -4.4119 - 1.96*1.58533

// Upper level
dis -4.4119 + 1.96*(39.94906/sqrt(635)) // or
dis -4.4119 + 1.96*1.58533



// 2. T-test only for district 3
tab district // descriptives for distric variable

ttest naepread == 255 if distric==3 // The mean for district 3 is statistically different from the population US mean.


// 3. T-test only for district 3 but now defining a alpha=0.01 (99% confidence interval)
ttest naepread == 255 if distric==3, level(99)




***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Independent Samples T-test ***** Independent Samples T-test ***** Indep
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

/*
- Now let's say you are interested in comparing the NAEP reading performances of two subgroups within your data. This file contains a sample of 4th grade students drawn from three school districts in Massachusetts, and we want to compare independent samples drawn from two different school districts to each other. More specifically, district 1 (a medium-sized suburban district) and district 3 (a large urban district).  Open MCAS_data.dta.

- The research question: Is the mean 4th grade NAEP score for District 1 significantly different from the mean 4th grade NAEP score for District 3?
*/


// 1. Levene's Test 
robvar naepread if district !=2, by(district) 


/*
            |  Summary of NAEP 4th Grade Reading
            |                Score
District Id |        Mean   Std. Dev.       Freq.
------------+------------------------------------
        1.0 |      269.17       25.37         171
        3.0 |      241.56       43.36         411
------------+------------------------------------
      Total |      249.67       40.91         582

W0  =  34.187433   df(1, 580)     Pr > F = 0.00000001. // statistic comparing means

W50 =  28.180529   df(1, 580)     Pr > F = 0.00000016  // statistic comparing medians

W10 =  30.219079   df(1, 580)     Pr > F = 0.00000006  // statistic comparing trimmed means (top and bottom 5% of values are dropped)
*/

// 2. Same table as before, but now information is provided for both groups and de difference is reported along with the 95% confidence interval
ttest naepread if district !=2, by(district) unequal



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** paired Samples T-test ***** paired Samples T-test ***** paired Samples
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

/*
Everitt (in Hand, et al. (1994)), reported on a study exploring family therapy as a treatment for anorexia. There were 17 girls in this study, and they were weighed before and after family therapy treatment. The weights of the girls, in pounds, are given here. The row of difference scores was obtained by subtracting the before score from the after score, so that a negative difference represents weight loss, and a positive difference represents a gain. 
*/

// Open weight.dta dataset

// 1. pearson correlation between both measures (Before and After)
pwcorr After Before, sig obs 

// 2. Paired samples t-test
ttest After==Before











