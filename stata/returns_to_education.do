* Returns to Education in Pakistan - Mincer earnings regression
* Data: Labour Force Survey 2024-25 (Pakistan Bureau of Statistics)
* Run from the folder holding the .dta, or edit the path below.

* Load the survey microdata
use "LFS 2024-25.dta", clear

* Give the survey codes readable names
rename S7C43 Wage
rename S4C9 educ_level
rename S4C6 Age
rename S4C5 Gender
rename S4C7 Married
rename Region Region
rename Province Province
rename S4C11 Training
rename S5C24 Hours_worked

* Map each education code to its years of schooling
gen yrs_school = .
replace yrs_school = 0  if educ_level == 1
replace yrs_school = 1  if educ_level == 2
replace yrs_school = 2  if educ_level == 3
replace yrs_school = 5  if educ_level == 4
replace yrs_school = 8  if educ_level == 5
replace yrs_school = 10 if educ_level == 6
replace yrs_school = 12 if educ_level == 7
replace yrs_school = 16 if inlist(educ_level, 8,10,11,13,14)
replace yrs_school = 17 if educ_level == 9
replace yrs_school = 14 if educ_level == 12
replace yrs_school = 18 if educ_level == 15
replace yrs_school = 21 if educ_level == 16

* Mincer experience: age minus schooling minus pre-school years, plus its square
gen Experience  = Age - yrs_school - 6
gen Experience2 = Experience^2

* Log wage is the dependent variable
gen lnwage      = ln(Wage)

* Collapse education into six ordered levels for the regression
gen Education_Level = .
replace Education_Level = 1 if educ_level == 1
replace Education_Level = 2 if inlist(educ_level, 2,3,4)
replace Education_Level = 3 if inlist(educ_level, 5,6)
replace Education_Level = 4 if educ_level == 7
replace Education_Level = 5 if inlist(educ_level, 8,9,10,11,12,13)
replace Education_Level = 6 if inlist(educ_level, 14,15,16)
label define educ_lab 1 "No education" 2 "Primary-Matric" 3 "Intermediate"
label define educ_lab 4 "Diploma" 5 "Bachelor" 6 "Masters/PhD", add
label values Education_Level educ_lab

* Collapse marital status into Single / Married / Other
gen Marital_Status = .
replace Marital_Status = 1 if Married == 1
replace Marital_Status = 2 if Married == 2
replace Marital_Status = 3 if inlist(Married, 3,4)
label define marital_lbl 1 "Single" 2 "Married" 3 "Other"
label values Marital_Status marital_lbl

* Drop observations missing any model variable
drop if missing(lnwage, Education_Level, Experience, Experience2, Hours_worked, Gender, Marital_Status, Region, Province, Training)

* Estimate the log-wage equation by OLS
regress lnwage i.Education_Level Experience Experience2 Hours_worked i.Gender i.Marital_Status i.Region i.Province i.Training

* Keep only the variables used in the model
keep lnwage Education_Level Experience Experience2 Hours_worked Gender Marital_Status Region Province Training
