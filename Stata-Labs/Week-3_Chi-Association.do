/*******************************************************************************
********************************************************************************
***																		 *******	
*** Class:      Intermediate Statistics APSY/MESA 6469					 *******	
*** Department: Measurement, Evaluation, Statistics, and Assessment		 *******
*** School:     Lynch School of Education and Human Development			 *******
*** Topic:  	Chi-square Test of Association							 *******
*** Instructor: Matias Placencio-Castro									 *******
***																    	 *******
********************************************************************************
*******************************************************************************/


/*
PROBLEM STATEMENT

You are an educational researcher interested in investigating MCAS scores of girls and boys. More specifically, you are interested in how students performed on the English/Language Arts portion of the MCAS. The research question: Is there a significant relationship between gender and how one performs on the English/Language Arts subtest of the MCAS?
*/

cd "YOUR PATH" // Using menu/point and click: File --> Change working directory



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** How the command works? ***** How the command works? ***** How the command

help tabulate twoway

/* 

Command
        tabulate varname1 varname2 [if] [in] [weight] [, options]


Chi-Square test of association command's options

      chi2                report Pearson's chi-squared
      exact[(#)]          report Fisher's exact test
      gamma               report Goodman and Kruskal's gamma
      lrchi2              report likelihood-ratio chi-squared
      taub                report Kendall's tau-b
      V                   report Cramér's V
      cchi2               report Pearson's chi-squared in each cell
      column              report relative frequency within its column of each cell
      row                 report relative frequency within its row of each cell
      clrchi2             report likelihood-ratio chi-squared in each cell
      cell                report the relative frequency of each cell
      expected            report expected frequency in each cell
      nofreq              do not display frequencies
      rowsort             list rows in order of observed frequency
      colsort             list columns in order of observed frequency
      missing             treat missing values like other values
*/




/* PROBLEM STATEMENT (FROM THE LAB)

You are an educational researcher interested in investigating MCAS scores of 
girls and boys. More specifically, you are interested in how students performed 
on the English/Language Arts portion of the MCAS. The research question: Is there 
a significant relationship between gender and how one performs on the English/Language 
Arts subtest of the MCAS? Since we are looking at two categorical variables, 
we will conduct a Chi-Square Test of Association (as opposed to a Chi-Square Goodness 
of Fit Test which examines the frequency of one categorical variable.)
*/



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Explore your data ***** Explore your data ***** Explore your data *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 

* Get information on the type of variables 
describe 

* Descriptive statistics

tabulate oneway classint

tab gender


* Cross-tabulation
tab gender classint

/*
           |    ELA Class Interval Computed Variable
    Gender | <= to 219  220 to 23  240 to 25     >= 260 |     Total
-----------+--------------------------------------------+----------
      Male |        52        228         53          2 |       335 
    Female |        28        200         71          1 |       300 
-----------+--------------------------------------------+----------
     Total |        80        428        124          3 |       635 
*/



***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** 
***** Chi Square test of association ********** Chi Square test of asso *****
***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** ***** *****


// 1. Only Chi-Square statistics

tabulate gender classint, chi


/*
           |    ELA Class Interval Computed Variable
    Gender | <= to 219  220 to 23  240 to 25     >= 260 |     Total
-----------+--------------------------------------------+----------
      Male |        52        228         53          2 |       335 
    Female |        28        200         71          1 |       300 
-----------+--------------------------------------------+----------
     Total |        80        428        124          3 |       635 

          Pearson chi2(3) =  10.0795   Pr = 0.018
*/


// 2. Adding row and column percentages 

tabulate gender classint, chi row col


/* NOTE HOW STATA DESCRIBES THE WAY INFORMATION IS PRESENTED INSIDE THE BOX BELOW
+-------------------+
| Key               |
|-------------------|
|     frequency     |
|  row percentage   |
| column percentage |
+-------------------+

           |    ELA Class Interval Computed Variable
    Gender | <= to 219  220 to 23  240 to 25     >= 260 |     Total
-----------+--------------------------------------------+----------
      Male |        52        228         53          2 |       335 
           |     15.52      68.06      15.82       0.60 |    100.00 
           |     65.00      53.27      42.74      66.67 |     52.76 
-----------+--------------------------------------------+----------
    Female |        28        200         71          1 |       300 
           |      9.33      66.67      23.67       0.33 |    100.00 
           |     35.00      46.73      57.26      33.33 |     47.24 
-----------+--------------------------------------------+----------
     Total |        80        428        124          3 |       635 
           |     12.60      67.40      19.53       0.47 |    100.00 
           |    100.00     100.00     100.00     100.00 |    100.00 

          Pearson chi2(3) =  10.0795   Pr = 0.018
*/


// 3. Adding expected frequencies
tabulate gender classint, chi row col exp

/*
+--------------------+
| Key                |
|--------------------|
|     frequency      |
| expected frequency |
|   row percentage   |
| column percentage  |
+--------------------+

           |    ELA Class Interval Computed Variable
    Gender | <= to 219  220 to 23  240 to 25     >= 260 |     Total
-----------+--------------------------------------------+----------
      Male |        52        228         53          2 |       335 
           |      42.2      225.8       65.4        1.6 |     335.0 
           |     15.52      68.06      15.82       0.60 |    100.00 
           |     65.00      53.27      42.74      66.67 |     52.76 
-----------+--------------------------------------------+----------
    Female |        28        200         71          1 |       300 
           |      37.8      202.2       58.6        1.4 |     300.0 
           |      9.33      66.67      23.67       0.33 |    100.00 
           |     35.00      46.73      57.26      33.33 |     47.24 
-----------+--------------------------------------------+----------
     Total |        80        428        124          3 |       635 
           |      80.0      428.0      124.0        3.0 |     635.0 
           |     12.60      67.40      19.53       0.47 |    100.00 
           |    100.00     100.00     100.00     100.00 |    100.00 

          Pearson chi2(3) =  10.0795   Pr = 0.018
*/





// 4. Recoding a variable (Considering two cells have an expected count less than 5)

tab classint 
tab classint, nolabel


* Recoding
recode classint (1=1) (2=2) (3/4 = 3), gen(classint_recoded)
tab classint_recoded // wait, we need to add new value label


label define classint_newlabel 1"<= to 219" 2"220 to 239" 3"240 to 280" // define the new label structure
label values classint_recoded classint_newlabel // assign the label to the new variable

tab classint_recoded


// 5. New Chi-square statistic using the recoded variable
tabulate gender classint_recoded, chi row col exp 

/*
+--------------------+
| Key                |
|--------------------|
|     frequency      |
| expected frequency |
|   row percentage   |
| column percentage  |
+--------------------+

           |  RECODE of classint (ELA Class
           |   Interval Computed Variable)
    Gender | <= to 219  220 to 23  240 to 28 |     Total
-----------+---------------------------------+----------
      Male |        52        228         55 |       335 
           |      42.2      225.8       67.0 |     335.0 
           |     15.52      68.06      16.42 |    100.00 
           |     65.00      53.27      43.31 |     52.76 
-----------+---------------------------------+----------
    Female |        28        200         72 |       300 
           |      37.8      202.2       60.0 |     300.0 
           |      9.33      66.67      24.00 |    100.00 
           |     35.00      46.73      56.69 |     47.24 
-----------+---------------------------------+----------
     Total |        80        428        127 |       635 
           |      80.0      428.0      127.0 |     635.0 
           |     12.60      67.40      20.00 |    100.00 
           |    100.00     100.00     100.00 |    100.00 

          Pearson chi2(2) =   9.4068   Pr = 0.009

Unfortunately, this handy command does not provide std residuals. But don't worry.
The command below (tabchi) does. The two types of residuals we've discussed in class
are 1) raw residuals (observed - expected) and 2) std residuals (observed - expected) / sqrt(expected),
also called "pearson residuals"
*/


// 6. A different chi-square command that provides residuals!

tabchi gender classint_recoded, raw pearson


/*
          observed frequency
          expected frequency
          raw residual
          Pearson residual

----------------------------------------------
          |   RECODE of classint (ELA Class   
          |    Interval Computed Variable)    
   Gender |  <= to 219  220 to 239  240 to 280
----------+-----------------------------------
     Male |         52         228          55
          |     42.205     225.795      67.000
          |      9.795       2.205     -12.000
          |      1.508       0.147      -1.466
          | 
   Female |         28         200          72
          |     37.795     202.205      60.000
          |     -9.795      -2.205      12.000
          |     -1.593      -0.155       1.549
----------------------------------------------

          Pearson chi2(2) =   9.4068   Pr = 0.009
 likelihood-ratio chi2(2) =   9.4975   Pr = 0.009
*/
























