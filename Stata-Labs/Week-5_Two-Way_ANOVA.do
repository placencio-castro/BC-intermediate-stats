/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Two-Way Anova											 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


/*
PROBLEM STATEMENT
A developmental psychologist placed children in a social situation in which they were either rewarded or punished (Factor A: consequence) by a parent, sibling, or stranger (Factor B: type of adult). Following this social situation, children were placed back in the same social situation, and the time it took them (in seconds) to engage in the punished or rewarded behavior was recorded. 

RQ: Does the combination of consequences and type of adult significantly affect the average time it takes children to engage in the punished or rewarded behavior?

*/

cd "YOUR PATH" // Using menu/point and click: File --> Change working directory

* Open the Lab_7_RQ1.dta dataset


***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

* Get information on the type of variables 
describe 

* Descriptive statistics

summarize Time // mean, sd

tab Adult
tab Consequence
tab Adult Consequence
 
tabstat Time, by(Adult) statistics(mean sd p50 min max) // descriptives by Adult
tabstat Time, by(Consequence) statistics(mean sd p50 min max) // descriptives by Consequence type


***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
*****  ANOVA MODELS *****  ANOVA MODELS *****  ANOVA MODELS *****  ANOVA ****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****

//0. Box plot comparing means
graph box Time, over(Adult) over(Consequence)


// 1. ANOVA Model and checking variances

// a. Estimate the model
anova Time Adult##Consequence  // First estimate the model 

// b. generate the correspondent cell variable
egen cells = group(Adult Consequence)

h egen // very handy command for variable computations (egen stadns for Extensions to generate; generate is another Stata command to create new Variables)



// c. Run levene's test
robvar Time, by(cells)

/*
What adjustments are needed?

REJECT the null and assume unequal variances. However, the N's are equal across 
groups in this design and ANOVA is robust to HOV violations when group sizes are 
balanced, so we will proceed with the analysis and its interpretation.
*/



// 2. Let's run the model again
anova Time Adult##Consequence

/*
Results
For 𝛼 = .05, both main effects are significant. Look at Post Hoc tests for more details.
For 𝛼 = .05, interaction is significant. Look at Estimated Marginal Means output for more details.
*/


// 3. Marginal means

// a. Marginal means for all the cells
margins Adult##Consequence

// b. Marginal means graphics

margins, over(Adult Consequence) // Adult in the X-axis
marginsplot

margins, over(Consequence Adult) // Consequence in the X-axis
marginsplot


//4. Pairwise comparisons

// a. Comparisons for Adult
pwmean Time, over(Adult) cimeans effects 

// b. Comparisons for Consequence
pwmean Time, over(Consequence) cimeans effects mcompare(tukey)


* Games-Howell Test for equal variances not assumed (like in SPSS)

findit pwmc // look for and install a module to compute pairwise multiple comparisons with unequal variances.
pwmc Time , over(Consequence) procedure(GH) pvalues level(95)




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
