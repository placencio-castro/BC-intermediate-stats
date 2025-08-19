/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Correlation and Simple Linear Regression				 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


/*
PROBLEM STATEMENT
Research Questions:
1. What is the nature of the relationship between Science Scaled MCAS scores and Math
Scaled MCAS scores? We will run the bivariate correlation and examine the scatterplot to
answer this question.
2. Do Science Scaled MCAS scores predict Math Scaled MCAS scores? We will run a simple
linear regression (regressing Math Scaled scores on Science scaled scores) to answer this.
*/

cd "YOUR PATH" // Using menu/point and click: File --> Change working directory


use "/Users/placenci/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/MCAS.dta", clear
* Open the GradeMarks.dta dataset


***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

* Get information on the type of variables 
describe 


// 1. Descriptive statistics

summarize mscaleds sscaleds // mean, sd

tabstat mscaleds sscaleds, statistics(mean sd min max) columns(statistics) varwidth(12)

tabstat mscaleds sscaleds, by(gender) statistics(mean sd min max) columns(statistics) varwidth(12)



// 2. Correlation

corr mscaleds sscaleds // the entire list of variables defines your sample. Removes all observations that contain a missing value on any of the variables in the list of variables

pwcorr mscaleds sscaleds, sig obs // looks at each pair of variables separately and inlcude all observations that contain valid values for that pair.

/*
             | mscaleds sscaleds
-------------+------------------
    mscaleds |   1.0000 
             |
             |      635
             |
    sscaleds |   0.7810   1.0000 
             |   0.0000
             |      635      635
             |
*/


// 3. Scatter plot

graph twoway (lfit mscaleds sscaleds) (scatter mscaleds sscaleds), title("Correlation Science Scaled Score and Math Scaled Scores", size(medium)) legend(position(6) col(2))

* same but with CI
graph twoway (lfitci mscaleds sscaleds) (scatter mscaleds sscaleds), title("Correlation Science Scaled Score and Math Scaled Scores", size(medium)) legend(position(6) col(3))



// Replicate SPSS scatterplot



	   
* Create a linear regression model
reg mscaleds sscaleds

* Predict the fitted values and confidence intervals
predict fit, xb
predict ci_upper, stdf
predict ci_lower, stdf

* Generate upper and lower lines (predicted + confidence intervals)
gen upper_line = fit + 1.96 * ci_upper
gen lower_line = fit - 1.96 * ci_lower


* Scatter plot with regression line and dashed confidence interval lines
twoway ///
    (scatter mscaleds sscaleds) ///
    (line fit sscaleds, lcolor(blue)) ///
    (line upper_line sscaleds, lcolor(red) lpattern(dash)) ///
    (line lower_line sscaleds, lcolor(red) lpattern(dash)) ///
    , xlabel(, labsize(medium)) ylabel(, labsize(medium)) ///
    title("Scatter Plot of Science and Math Scores") ///
    xtitle("Science Scaled Scores") ytitle("Math Scaled Scores")
	



// 4. Simple regression

regress mscaleds c.sscaleds



/*
The correlation between Math Scaled Score and Science Scaled Score is 0.781, 
which is a fairly high correlation, indicating a strong relationship between these variables.
*/


// 5. Recoding (Dummy Coding) ***** Recoding (Dummy Coding) ***** Recoding **


* ~~~~ Gender ~~~~ *
* Check variables we want to recode
tab gender 
codebook gender // identifying the values to which labels are assigned


* Recoding and creating a new variable called female
recode gender (2=1 "Female") (1=0 "Male"), generate(gender_dummy)
tab gender_dummy
codebook gender_dummy // values are now different but the label is the same


* ~~~~ Dummy coding for district ~~~~ * 
tab district
sort district

* District 1
generate district_dum1 = .
replace district_dum1=1 if district==1
replace district_dum1=0 if district_dum1!=1

* District 2
generate district_dum2 = .
replace district_dum2=1 if district==2
replace district_dum2=0 if district_dum2==.


order district_dum1 district_dum2, a(district)


* ~~~~ Create an interaction ~~~~
gen interaction = naepread*gender_dummy // what happened?

br gender_dummy naepread interaction

