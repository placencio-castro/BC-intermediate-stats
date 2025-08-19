
********************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6420					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Recoding and Multiple Linear Regression					 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


* Open the MCAS.dta dataset


	gen id = _n
	order id, b(district)
	***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
	***** Recoding (Dummy Coding) ***** Recoding (Dummy Coding) ***** Recoding **
	***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 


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



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Model Building ***** Model Building ***** Model Building ***** Model **
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

* ~~~~ Model 1: Gender only ~~~~ *

regress escaleds i.gender_dummy
estimates store model1 // Save model estimates


* ~~~~ Model 2: Adding district dummy variables ~~~~ *
regress escaleds i.gender_dummy district_dum1 district_dum2 naepread, beta
estimates store model2

test district_dum1 district_dum2 naepread // test if the R2 change is significant.

* ~~~~ Diagnostics ~~~~ *

* Residuals
predict residuals, rstudent // predict studentized residuals
hist residuals

list id district residuals if residuals>2.5 |residuals<-2.5 
list id district residuals if residuals>3 |residuals<-3













***************************************************************************
**# REGRESSION DIAGNOSTICS ***** REGRESSION DIAGNOSTICS *****
***************************************************************************

* Open the Collegestudent.dta dataset.


use "/Users/placenci/Library/Mobile Documents/com~apple~CloudDocs/Documents/02 Teaching/BC MESA Statistics/Stata Datasets/collegestudent.dta", clear



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
**# Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	* Histogram for hours watching TV
	histogram hrstv, bin(12) title("Histogram Hours Watching TV")

	* Histogram for hours studying
	histogram hrsstudy, bin(15) title("Histogram Hours Studying")


	* Scatter plot with regression line and 95% CI
	twoway (scatter hrsstudy hrstv) (lfitci hrsstudy hrstv), ///
		title("Scatter - Hours Watching TV and Hours Studying") ///
		xlabel(,grid) ylabel(,grid)

	
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
**# Regression Model ***** Regression Model ***** Regression Model *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

		
	* Linear regression model
	regress hrsstudy hrstv



	* QQ plot for residuals
	predict resid, resid
	qnorm resid


	* Residual plot
	predict fitted, xb
	scatter resid fitted, title("Residual Plot")

***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
**# Leverage ***** Leverage ***** Leverage ***** Leverage ***** Leverage ****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

	* Compute leverage values
	predict leverage, leverage

	* Compute centered leverage
	gen cent_leverage = leverage - 1/50

	* Boxplot for centered leverage
	gen id = _n
	sort id


	* Set the cutoff value
	local cutoff1 = 2*((1+1)/50)



	* Label points exceeding the cutoff
	gen leverage_label = cond(cent_leverage > `cutoff1', string(_n), "")
	graph box cent_leverage, yline(`cutoff1', lcolor(blue) lpattern(dash)) 

	 
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
**# Studentized residuals **** Studentized residuals **** Studentized residu
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	predict stud_resid, rstudent

	* Scatter plot: Studentized residuals vs. fitted values
	twoway (scatter stud_resid fitted) (lfit stud_resid fitted), ///
		title("Scatter - Studentized Residuals and Predicted Values") ///
		xlabel(,grid) ylabel(,grid) yline(2, lcolor(blue) lpattern(dash)) 

		
		
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
**# Compute Cook's Distance ***** Compute Cook's Distance *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	predict cooks_d, cooksd

	* Boxplot for Cook's Distance
	graph box cooks_d, title("Boxplot of Cook's Distance")

	
		* Assuming you've already run a regression and computed Cook's Distance
	* Compute Cook's Distance
	predict cooks_d, cooksd

	* Create a variable for IDs (optional, for labeling)


	* Set the threshold value
	local threshold = 0.083

	* Boxplot for Cook's Distance
	graph box cooks_d, title("Boxplot of Cook's Distance") 




***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
**# Compute DFFITS **** Compute DFFITS **** Compute DFFITS **** Compute DFFITS ****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	* Step 1: Run your regression model
	regress hrsstudy hrstv

	* Step 2: Calculate residuals
	predict residuals, residuals  // Calculate residuals

	* Step 3: Calculate DFFITS manually
	gen dffits = residuals / (e(rmse) * sqrt(1 - leverage))  // DFFITS formula

	* Step 4: Set the threshold value
	local threshold = 2 * sqrt((1 + 1) / e(N))  // Adjust this based on your model

	* Step 5: Boxplot for DFFITS
	graph box dffits, title("Boxplot of DFFITS")

	* Step 6: Create labels for points exceeding the threshold
	gen label_dffits = cond(abs(dffits) > `threshold', string(id), "")

	* Step 7: Add labels for points exceeding the threshold
	twoway (scatter dffits id, mcolor(blue)) ///
		   (scatter dffits id if abs(dffits) > `threshold', mcolor(red) msize(medium) mlabel(label_dffits)) ///
		   , title("DFFITS with Labels for High Influence Points") ///
			 ytitle("DFFITS") ///
			 xlabel(, grid) ///
			 ylabel(, grid) yline(2, lcolor(blue) lpattern(dash)) 


	* Compute DFBETAS
	predict dfbetas, dfbeta(hrstv)

	* Scatter plot: DFBETAS vs fitted values
	twoway (scatter dfbetas fitted) (lfit dfbetas fitted), ///
		title("Scatter - DFBETAS and Predicted Values")
		
		

