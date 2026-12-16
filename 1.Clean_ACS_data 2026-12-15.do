/*************************************************************
Compulsory Schooling Laws and Human Capital 
Import ACS Data and merge on CSLs
2026-12-15
*************************************************************/

clear all
set more off

global path "/Users/jillianlaurienti/Desktop/STATA/Research/Compulsary School Laws"

*1. Import ACS Data
use "${path}/Raw Data/usa_00001.dta", clear 

drop if year==1910
*drop sample serial cbserial strata cluster

*2. Merge in Postal Codes 
ren bpl stfips 

merge m:1 stfips using "${path}/Raw Data/stlookup.dta"

tab _merge
tab stfips if _merge==1

keep if _merge==3
drop _merge

*3. Merge in CSLs 
gen yearat14=birthyr + 14 if birthyr!=.
ren state state_orig
ren postal state

merge m:1 state yearat14 using "${path}/Raw Data/comp schooling laws.dta"

tab _merge
tab stfips if _merge==1

keep if _merge==3
drop _merge

*Education 
* Years of completed education from IPUMS ACS EDUCD
gen educ_years = .

* No schooling, preschool, and kindergarten
replace educ_years = 0   if inlist(educd, 2, 11, 12)

* Elementary school
replace educ_years = 2 if educd == 10
replace educ_years = 2.5 if educd == 13
replace educ_years = 1   if educd == 14
replace educ_years = 2   if educd == 15
replace educ_years = 3   if educd == 16
replace educ_years = 4   if educd == 17

replace educ_years = 6.5 if educd == 20
replace educ_years = 5.5 if educd == 21
replace educ_years = 5   if educd == 22
replace educ_years = 6   if educd == 23
replace educ_years = 7.5 if educd == 24
replace educ_years = 7   if educd == 25
replace educ_years = 8   if educd == 26

* High school
replace educ_years = 9   if educd == 30
replace educ_years = 10  if educd == 40
replace educ_years = 11  if educd == 50
replace educ_years = 12  if inrange(educd, 60, 64)

* College, no degree
replace educ_years = 12.5 if educd == 65
replace educ_years = 13   if educd == 70
replace educ_years = 14   if educd == 80
replace educ_years = 14.5   if educd == 71
replace educ_years = 15   if educd == 90

* College degrees
replace educ_years = 14 if inrange(educd, 81, 83)
replace educ_years = 16 if inlist(educd, 100, 101)

* Graduate education
replace educ_years = 17 if educd == 110
replace educ_years = 18 if inlist(educd, 111, 114)
replace educ_years = 19 if educd == 112
replace educ_years = 20 if inlist(educd, 113, 115, 116)

* N/A, unknown, and missing remain missing
replace educ_years = . if inlist(educd, 0, 1, 999)

label variable educ_years "Years of completed education"

*Gender
gen female = sex-1

*Race
gen race_black = (race==2) if race!=.

gen race_other = (!inlist(race,1,2)) if race!=.

*Ethnicity 
gen ethn_hisp = (hispan!=0) if hispan!=.

*Disability 
gen dis_cog = (diffrem==2) if diffrem!=.

gen dis_phy = (diffphys==2) if diffphys!=.

gen dis_live = (diffmob==2) if diffmob!=.

gen dis_care = (diffcare==2) if diffcare!=.

gen dis_sens = (diffsens==2) if diffsens!=.

*Outcome: any disability (cognitive, physical, independent living,
*self-care, or vision/hearing)
egen dis_any = rowmax(dis_cog dis_phy dis_live dis_care dis_sens)
label variable dis_any "Any disability"

*Instrumental variables
*Reference category: minimum school-leaving age of 16 or younger
gen csl_17 = (drop==17) if drop!=.
gen csl_18 = (drop>=18) if drop!=.

*Sample: U.S.-born (from the merges), ages 25-64, non-missing education
keep if inrange(age, 25, 64)
keep if educ_years!=. & dis_any!=.

*Verify final analytical sample
count
tab year
tab drop
summarize educ_years dis_any age

*Save cleaned analytical dataset
capture mkdir "${path}/Clean Data"

save "${path}/Clean Data/analysis_data.dta", replace


