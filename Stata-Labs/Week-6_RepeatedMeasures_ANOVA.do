/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Repeated Measures Anova									 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


	/*
	PROBLEM STATEMENT
	This study investigated the cognitive effects of stimulant medication in children with Attention Deficit/Hyperactivity Disorder. This case study shows the data for the Delay of Gratification (DOG) task. Children were given various dosages of a drug, methylphenidate (MPH) and then completed this task as part of a larger battery of tests. The order of doses was counterbalanced so that each dose appeared equally often in each position. For example, six children received the lowest dose first, six received it second, etc. This design element is important as it ensures that the order of the doses received has no effect on the results. The children were on each dose one week before testing.

	This task, adapted from the preschool delay task of the Gordon Diagnostic System (Gordon, 1983),measures the ability to suppress or delay impulsive behavioral responses. Children were told that a star would appear on the computer screen if they waited "long enough" to press a response key. If a child responded sooner in less than four seconds after their previous response, they did not earn a star, and the 4-second counter restarted. The DOG differentiates children with and without ADHD of normal intelligence (e.g., Mayes et al., 2001), and is sensitive to MPH treatment in these children (Hall & Kataria, 1992).

	The research question is:
	Does dosage affect cognitive performance as measured by the number of correct responses to the DOG task?

	*/

	cd "YOUR PATH" // Using menu/point and click: File --> Change working directory

	* Open the ADHD_mph.dta dataset


	***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
	***** Explore your data ***** Explore your data ***** Explore your data *****
	***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

	* Get information on the type of variables 
	describe 

	// 1. Descriptive statistics

	summarize D0 D15 D30 D60 // mean, sd

	tabstat D0 D15 D30 D60, by(Gender)


	// 2. Reshape your data 

	/* 
	Currently, the data is in WIDE format. There is one variable for each timepoint of the outcome and each row corresponds to one subject.
	However, Stata requires LONG format data for repeated measures Models. Steps for data reshaping are below. 
	*/

	// a. Identify the variables that will be used to format the data. The most important? the unique ID variable. What is the problem with the current data?

	generate id = _n // variable with a sequence of values from 1 to the number of cases in the dataset

	// b. reshaping the data using the id created and the prefix/root for the outcome variables  (in this case: D)

	reshape long D, i(id) j(dosage) // What happened?

	list in 1/12, sep(4)



	// 3. Exploring Means (SPSS first table)

	tabstat D, by(dosage) statistics(mean sd min max)



	// 4. Mauchly's Test of Sphericity

	ssc install moremata, replace // install package used by mauchly package
	ssc install mauchly, replace // install the package

	xtset id
	mauchly D, m(dosage) // run the test. Is the assumption met?


	// 5. Fitting Repeated Measures ANOVA model 

	anova D id dosage, repeated(dosage)

	/* ANOVA TABLE
							Number of obs =         96    R-squared     =  0.7953
							 Root MSE      =     5.9911    Adj R-squared =  0.7182

					  Source | Partial SS         df         MS        F    Prob>F
				  -----------+----------------------------------------------------
					   Model |  9623.1042         26   370.11939     10.31  0.0000
							 |
						  id |  9065.4896         23   394.15172     10.98  0.0000
						time |  557.61458          3   185.87153      5.18  0.0028
							 |
					Residual |  2476.6354         69   35.893267  
				  -----------+----------------------------------------------------
					   Total |   12099.74         95   127.36568  
					   

	Adjusted F-Values

	Repeated variable: time
											  Huynh-Feldt epsilon        =  1.0054
											  *Huynh-Feldt epsilon reset to 1.0000
											  Greenhouse-Geisser epsilon =  0.8806
											  Box's conservative epsilon =  0.3333

												------------ Prob > F ------------
					  Source |     df      F    Regular    H-F      G-G      Box
				  -----------+----------------------------------------------------
						time |      3     5.18   0.0028   0.0028   0.0043   0.0325
					Residual |     69
				  ----------------------------------------------------------------

	*/




	// 6. Contrasts
	margins i.dosage, pwcompare(effects) mcompare(bonferroni) // we're requesting significance and bonferroni adjusted p-valuesadjusted 
	

	// 7. Replicate Marginal Means SPSS Graph 


	xtgraph D, t(dosage) bar(se)

