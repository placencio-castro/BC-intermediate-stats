


*-----------------------------------------------------------------------------*-----------------------------------------------------------------------------
*------------------ General but useful Syntax Notions and Tips ---------------*-----------------------------------------------------------------------------
*-----------------------------------------------------------------------------*-----------------------------------------------------------------------------

cd 


*-*-*-*-*-*-*-*-*-*- GENERAL SYNTAX FUNCTIONING -*-*-*-*-*-*-*-*-*-*-*-*

sysuse auto.dta

* The fist word is always the function/command/instruction you're requesting to the software, and is highlighted in blue. 

regress dep_var indep1 indep2 indep3


* Stata language is Case Sensitive. Be careful with this! 

regress =! Regress // Regression command
generate =! Generate // Generate command


* To get general Stata help, type:
help or h 


* To get help about a particular command, type help followed the command name

help regress  // Linear regression
help anova 	  // Anova
help tabulate // tabulations 
help logit    // Logistic Regression
help mixed	  //  Multilevel mixed-effects linear regression


* useful calculator
dis 2+2
dis (3+(50*2)+sqrt(36))/2

h dis

*  options: almost all the commands can be specified using different options. Options always go after a comma (,)
sysuse auto.dta

tabulate var1 var2, col

clear all


/* Most used logical Operators 
	== : Equal to (double equal sign)
	!= : or ~= Not equal to
	>  : Greater than
	>= : Greater than or equal to
	<  : Less than
	<= : Less than or equal to
	+  : Addition (e.g., 2 + 3)
	-  : Subtraction (e.g., 2 ? 3)
	*  : Multiplication (e.g., 2 * 3)
	/  : Division (e.g., 2/3)
	^  : Exponentiation (e.g., 2 ^ 3)
	&  : and (assuming two conditions, the symbol & is used to indicate that both conditions are occurring simultaneously.)
	|  : or (assuming two conditions, the symbol | is used to indicate that one or the other or both conditions are occurring; that is, that at least one of them is occurring.)

*/



*-*-*-*-*-*-*-*-*-*- MAKING COMMENTS -*-*-*-*-*-*-*-*-*-*-*-*

* Comments are always green!!! // If you run a line starting with an asterisk, the software recognizes it as a comment and does not give back an error
Comments are always green!!!

* Asterisk open a single-line comment 

* After a double slash (//), you can add comments anywhere on a line

gen TEST= 5*2 // Here I'm generating a varaible called TEST equals to 5*2. 

* Anything between /*  */ will be a comment. This option allows bigger comment spaces, which is useful when pasting outputs. 


tab  gender jobcat, col ch 


When you close the comment environment, no more green words (a.k.a. comments)



*-----------------------------------------------------------------------------*-----------------------------------------------------------------------------
*----------------------------- A. OPENING DATASETS ------------------------------*--------------------------------------------------------------------------
*-----------------------------------------------------------------------------*-----------------------------------------------------------------------------
* Before start working in Stata, is useful to define the working directory

cd "YOUR FOLDER PATH" 

* After defining the working directory, it is easy to open the dataset. 


* Opening, Exporting, and Importing Data *-*-*-*-*-*-*-*-*-*-

  // File --> Open

clear all // empty dataset memory and "saved" estimations


* Export Data set: File --> Export --> (select the desired format)

* Import Data set: File --> Import --> (select the desired format)




*-----------------------------------------------------------------------------*-----------------------------------------------------------------------------
*----------------------------- B. Exploring the Data (Values, Variable types and format) ------------------------------*------------------------------------
*-----------------------------------------------------------------------------*-----------------------------------------------------------------------------



*-*-*-*-*-*-*-*-*-*- Variables names and format info *-*-*-*-*-*-*-*-*-*-

describe // describe the entire dataset

describe mpg make // describe variables list

describe make-headroom // describe from var_1-var_N, dash useful when selecting several variables


*-*-*-*-*-*-*-*-*-*- Labelbook and Codebook *-*-*-*-*-*-*-*-*-*-

labelbook origin // Labels information

codebook foreign // Variable labels, frequencies, range and missing obs.


*-*-*-*-*-*-*-*-*-*- Looking for missing obs *-*-*-*-*-*-*-*-*-*-

misstable summarize 

misstable summarize gear_ratio // no missing obs

gen miss=. // lets create some missing data

misstable summarize miss // now?

*-*-*-*-*-*-*-*-*-*- Sort the dataset *-*-*-*-*-*-*-*-*-*-

sort make // Sort make variable ascending

gsort make -mpg // Sort make ascending and mpg descending.



*-*-*-*-*-*-*-*-*-*- Order Variables in the dataset *-*-*-*-*-*-*-*-*-*-

order foreign, a(make) // move idschool before IDSTUD
order foreign, b(make)





