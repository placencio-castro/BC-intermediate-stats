/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	One-Way Anova											 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


/*
PROBLEM STATEMENT
A manager wants to raise the productivity at her company by increasing the speed at which her employees can use a particular spreadsheet program. As she does not have the skills in-house, she employs an external agency, which provides training in this spreadsheet program. They offer 2 courses: an introductory and an intermediate level course. The manager is unsure which course is needed for the type of work they do at her company, so she randomly assigns 18 employees each to the introductory course, the intermediate course, and a control group. Employees in the control do not receive any instruction and do not take any course. When they return from the training, she gives all 54 employees a problem to solve using the spreadsheet program, and times how long it takes them to complete the problem (in seconds). 
*/

cd "YOUR PATH" // Using menu/point and click: File --> Change working directory

* Open the Lab_5_ANOVA.dta dataset


***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

* Get information on the type of variables 
describe 

* Descriptive statistics

summarize Time // mean, sd
histogram Time, freq


tab Course // tabulation 

 
tabstat Time, by(Course) statistics(mean sd p50 min max) // descriptives by groups


***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
*****  One Way ANOVA *****  One Way ANOVA *****  One Way ANOVA *****  One ***
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****



// 1. A simple graph for the means
graph bar (mean) Time , over(Course)  // how informative is this?





// 2. ANOVA model (First Approach) 
anova Time Course 					// Dependent variable followed by your categorical variable. What can we tell from here?



// 3. ANOVA model using a different package and testing for Homogeneity of Variance

* But what happens with Variances?
robvar Time, by(Course) 			// Levene's test.

/*
Levene test is less sensitive than the Bartlett's to departures from normality. 
When the data is (fairly) normal the Bartlett's test has better performance.
*/

oneway Time Course, tabulate // same results but more detailed info and we add scheffe test because unequal variances


* Post-hoc Pairwise comparisons of means
pwmean Time, over(Course) cimeans effects mcompare(tukey) 
pwmean Time, over(Course) cimeans effects mcompare(scheffe) groups


/*  OPTIONS: Adjusments for multiple comparisons. 
    method                  Description
    ---------------------------------------------------------------------------------------------------------------------------------------------------------
    noadjust                do not adjust for multiple comparisons; the default
    bonferroni              Bonferroni's method
    sidak                   Sidak's method
    scheffe                 Scheffe's method
    tukey                   Tukey's method
    snk                     Student-Newman-Keuls' method
    duncan                  Duncan's method
    dunnett                 Dunnett's method
    ---------------------------------------------------------------------------------------------------------------------------------------------------------
*/


* Games-Howell Test for equal variances not assumed (like in SPSS)

findit pwmc // look for and install a module to compute pairwise multiple comparisons with unequal variances.
pwmc Time , over(Course) procedure(GH) pvalues level(95)
















