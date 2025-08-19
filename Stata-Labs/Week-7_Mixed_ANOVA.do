/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Mixed Anova												 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


/*
PROBLEM STATEMENT
Dr. Brown is a professor who teaches undergraduate students at a fictitious college. After many years of teaching at this particular college, she has noticed that students are often concerned about the consistency of grading ("marking") between professors; some professors have reputations for being "easy" or "hard" graders. In addition, students are often concerned about the gender biases held by some professors when grading student work. Some professors have a reputation for favoring women over men and vice versa.

To investigate this grading phenomenon, Dr. Brown recruited 8 undergraduate students (4 female, 4 male) with similar writing capabilities (as indicated by their SAT Writing scores) to test out the grading consistency among different professors by having each student submit the same essay to four different university instructors – Dr. Field, Dr. Smith, Dr. Welch, and Dr. Death. Professors were presented with the name and gender of each student in the header of the paper-based essay. The grade each professor gave was recorded for each of the 8 essays. It was important that the same essays were read by all of the professors, which eliminates any individual differences around the quality of work that each professor graded. The grades were expressed as percentage scores (0 to 100).

The research questions are:
1. Is there any evidence to support the argument that some professors are "easy" graders and some professors are "hard" graders, after taking gender into account? (Check the main effect of Grader.)

2. Is there any evidence to support the argument that there is gender bias that tends to favor one gender over another, after taking grader into account? (Check the main effect of Gender.)

3. Is there any evidence to support the argument that certain professors give preferential treatment to one gender over another when grading essays? (Check the interaction of Grader and Gender.)

*/

cd "YOUR PATH" // Using menu/point and click: File --> Change working directory

* Open the GradeMarks.dta dataset


***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

* Get information on the type of variables 
describe 

// 1. Descriptive statistics

summarize grader1 grader2 grader3 grader4 // mean, sd

tabstat grader1 grader2 grader3 grader4, by(Gender)

profileplot grader1 grader2 grader3 grader4, by(Gender)

// 2. Reshape your data 

/* 
Currently, the data is in WIDE format. There is one variable for each timepoint of the outcome and each row corresponds to one subject.
However, Stata requires LONG format data for repeated measures Models. Steps for data reshaping are below. 
*/


use "/Users/placenci/Library/Mobile Documents/com~apple~CloudDocs/Documents/iCloud Documents/02 Teaching/2022_02_Intermediate_Stats/05_Data/GradMarks.dta", clear
// a. reshaping the data using the id created and the prefix/root for the outcome variables  (in this case: D)

* There's already an ID variable so no need to create another one. 

reshape long grader, i(ID) j(professor) // What happened?

// b. Let's process the variable a little bit

* Renaming the variable that stores the actual grades after reshaping
rename grader grade

* Labeling values for the variable identifying professors
tabstat grade, by(professor) statistics(mean sd min max) // who's who?

label define prof_label 1"Dr. Field" 2"Dr. Smith" 3"Dr. Welch" 4"Dr. Death" // create the label object 
label values professor prof_label // assign the label object (prof_label) to the variable professor

tabstat grade, by(professor) statistics(mean sd min max) // That is better




// 3. Exploring Means (SPSS first table)
table professor Gender, statistic(mean grade)  statistic(sd grade) statistic(count grade)



// 4. Mauchly's Test of Sphericity

*ssc install moremata, replace // install package used by mauchly package
*ssc install mauchly, replace // install the package

xtset ID professor
mauchly grade, m(professor) // run the test. Is the assumption met?


// 5. Fitting Repeated Measures ANOVA model 

// a. user-written package (a little bit more intuitive) 
findit wsanova

wsanova grade professor, id(ID) bet(Gender)


* With the Stata built-in command, with the data in long form, we need to specify the error terms for both the between-subject and within-subject effects
anova grade Gender / ID | Gender professor Gender##professor, repeated(professor) // Stata lets you take the lack of compound symmetry into account by including the repeated() option in the anova command which computes p-values for conservative F-tests.

/*
anova grade Gender/ ID|Gender professor Gender##professor, repeated(professor)

                         Number of obs =         32    R-squared     =  0.7206
                         Root MSE      =    5.14579    Adj R-squared =  0.5188

                  Source | Partial SS         df         MS        F    Prob>F
        -----------------+----------------------------------------------------
                   Model |    1229.25         13   94.557692      3.57  0.0069
                         |
                  Gender |        4.5          1         4.5      0.27  0.6200
               ID|Gender |     98.875          6   16.479167  
        -----------------+----------------------------------------------------
               professor |    554.125          3   184.70833      6.98  0.0026
        Gender#professor |     571.75          3   190.58333      7.20  0.0022
                         |
                Residual |    476.625         18   26.479167  
        -----------------+----------------------------------------------------
                   Total |   1705.875         31   55.028226  


Between-subjects error term:  ID|Gender
                     Levels:  8         (6 df)
     Lowest b.s.e. variable:  ID
     Covariance pooled over:  Gender    (for repeated variable)

Repeated variable: professor
                                          Huynh-Feldt epsilon        =  0.9457
                                          Greenhouse-Geisser epsilon =  0.5851
                                          Box's conservative epsilon =  0.3333

                                            ------------ Prob > F ------------
                  Source |     df      F    Regular    H-F      G-G      Box
        -----------------+----------------------------------------------------
               professor |      3     6.98   0.0026   0.0032   0.0136   0.0385
        Gender#professor |      3     7.20   0.0022   0.0028   0.0124   0.0364
                Residual |     18
        ----------------------------------------------------------------------
*/


		
// The output includes the p-values for three different conservative F-tests: 1) Huynh-Feldt, 2) Greenhouse-Geisser and 3) Box's conservative F. These values are indicators of the p-value is even if the data do not meet the compound symmetry assumption. We can view the pooled within-subject covariance matrix by listing the Srep matrix.

matrix list e(Srep) // 

/*
symmetric e(Srep)[4,4]
            c1          c2          c3          c4
r1      11.625
r2       5.625   9.5833333
r3       8.875       10.25   55.916667
r4       -9.75  -10.208333  -19.791667   18.791667
*/



// 6. Marginal Means

* a. Gender
anova grade Gender##professor
margins i.Gender, pwcompare(effects) 


* b. professor 
margins i.professor, pwcompare(effects) mcompare(bonferroni)  // we're requesting significance and bonferroni adjusted p-valuesadjusted 

* c. interaction
margins Gender#professor

// 7. Replicate Marginal Means SPSS Graph 
marginsplot, x(professor)




xtgraph grade, t(professor) bar(ci) group(Gender) 

