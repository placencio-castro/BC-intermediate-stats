********************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6420					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Recoding and Multiple Linear Regression					 *******
*** Instructor: Matias Placencio-Castro									 *******
***	Adapted from: SOC7704-Fan Categorical Data Analysis			    	 *******
********************************************************************************
*******************************************************************************/



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Open data and prepare variables (health)
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	cd "/Users/placenci/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets"

	use GSS2018.dta, clear



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Understand your varibales **** Understand your varibales ****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 


	tab1 poorhealth race sex
	
	sum educ age


	
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Model estimation ***** Model estimation ***** Model estimation *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 


	*** Simple and multiple regression (logit coefficients)

	logit poorhealth i.race
	estimates store m1
	
	estat ic
	
	logit poorhealth i.race i.sex c.educ c.age
	estimates store m2
	
	estat ic


	*** Simple and multiple regression (ODDS ratios)
	
	* Simple Regression
	logit poorhealth i.race, or //estimates the model, the or option returns model estimates as odds rations (exponetiated coefficients)
	
	estimates store m1or // save model estimates
	
	estat ic // model fit statistics ll, AIC, BIC
	
	fitstat, saving(m1or)
	
	
	* Multiple logistic regression
	logit poorhealth i.race i.sex c.educ c.age, or
	
	estimates store m2or
	
	estat ic // model fit statistics ll, AIC, BIC
	
	fitstat, saving(m2or)
	
	
	logistic poorhealth i.sex c.educ c.age i.race // an equivalent way to extrac odds ratios is to use the "logistc" command
	
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Extract parameters as % change in odds ***** Extract parameters as % cha
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	logit poorhealth i.race i.sex c.educ c.age, or // run your model 	
	
	listcoef, percent // get the coefficients as percentage change.
	
	
