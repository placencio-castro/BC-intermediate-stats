/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Chi-square Goodness of Fit Test							 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


/*
PROBLEM STATEMENT

You are an educational researcher interested in investigating the achievement levels of 4th grade students 
on standardized assessments (e.g., MCAS and NAEP) across 3 school districts. To gain a better understanding of 
the diversity of these school districts, you decide to examine the race/ethnicity data gathered on these students. 
The research question: Is each race/ethnic group represented equally in the MCAS data?

Open the MCAS data file.
*/

cd "YOUR PATH" // Using menu/point and click: File --> Change working directory

***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

* Get information on the type of variables 
describe 
tab race2 // N=635



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Chi Square goodness of fit test ***** Chi Square goodness of fit test *
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

help chitesti // information on the command and its options

/*
The input for chitesti must consist of:
	1) either a single row of values
	2) or two rows of values separated by a backslash "\'

The first row is taken to be observed frequencies, which must be zeros or positive integers. 
The second row, if present, is taken to be expected frequencies under some hypothesis,
*/



// 1. Asuming all the expected frequencies are equal (use a single row of expected frequencies)
chitesti 9 10 11 39 5 13 548  


/*
observed frequencies from keyboard; expected frequencies equal

         Pearson chi2(6) =  2.7e+03   Pr =  0.000
likelihood-ratio chi2(6) =  1.7e+03   Pr =  0.000

  +-------------------------------------------+
  | observed   expected   obs - exp   Pearson |
  |-------------------------------------------|
  |        9     90.714     -81.714    -8.579 |
  |       10     90.714     -80.714    -8.474 |
  |       11     90.714     -79.714    -8.369 |
  |       39     90.714     -51.714    -5.430 |
  |        5     90.714     -85.714    -8.999 |
  |-------------------------------------------|
  |       13     90.714     -77.714    -8.159 |
  |      548     90.714     457.286    48.012 |
  +-------------------------------------------+
*/



// 2. Evaluating if the distribution matches a theoretical distribution, in this case, the 2010 US CENSUS population distribution (separate observed and expected using a backslash). 

/*
	To answer this research question, we need to know a little more about the race/ethnicity breakdown in the United States. After conducting a quick Google search, I found the following information collected during the 2000 U.S. Census regarding self-identified race/ethnicity in the national population:
	Race/ethnicity	Percentage
	Asian	5.6%
	Black	12.2%
	Hispanic/Latino	15.3%
	Multicultural	1.4%
	Native American	2.0%
	Other	0.5%
	White	63%
*/



* Get the distribution and the label
tab race2

* Compute the test (after the backlash go the EXPECTED FREQUENCIES)
chitesti 9 10 11 39 5 13 548 \ 35.56 77.47 97.16 8.89 12.70 3.18 400.05


/*
observed frequencies from keyboard; expected frequencies from keyboard

         Pearson chi2(6) = 346.6945   Pr =  0.000
likelihood-ratio chi2(6) = 373.9129   Pr =  0.000

  +---------------------------------------------------+
  | observed   expected   notes   obs - exp   Pearson |
  |---------------------------------------------------|
  |        9     35.560             -26.560    -4.454 |
  |       10     77.470             -67.470    -7.666 |
  |       11     97.160             -86.160    -8.741 |
  |       39      8.890              30.110    10.099 |
  |        5     12.700              -7.700    -2.161 |
  |---------------------------------------------------|
  |       13      3.180   *           9.820     5.507 |
  |      548    400.050             147.950     7.397 |
  +---------------------------------------------------+

*  1 <= expected < 5
*/






