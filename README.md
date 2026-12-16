# ECN372-Final-Project

The Effect of Educational Attainment on Disability 
Jillian Laurienti, 12/15/2026

Project overview: This study examines the causal effect of educational attainment on the probability of having a disability among US-born adults age 25-64. The analysis compares OLS and 2SLS estimates using historical state-based compulsory schooling laws as an instrumental variable for educational attainment. 

Data sources: For this study I used the American Community Survey (ACS) from IPUMS USA (usa_00001.dta). I used the following variables: year, sex, age, marst, birthyr, race, hispan, stfips, bpld, educd, diffrem, diffphys, diffmob, diffcare, diffsense. Additionally, I used historical compulsory schooling law data from Oreopoulos (comp schooling laws.dta). Finally, I used a state identifier lookup data (stlookup.dta). 

Stata software requirements: reghdfe, ivreghdfe, ftools, ivreg2, estout, ranktest

Replication instructions: 
1. Obtain the ACS, compulsory schooling laws, and state lookup data
2. Place the required files in folder titled "Raw Data"
3. Update the global path at the top of both Stata files to the correct destination on your computer
4. Run 1.Clean_ACS_data 2026-12-15.do to merge the datasets, construct variables, apply sample restrictions, and save the analytical dataset.
5. Run 2.Regressions_tables_figure 2026-12-15.do to conduct the regression analysis, robustness checks, and generate the tables and figures.

Main findings: The results indicate a negative relationship between additional schooling and the probability of a disability but the instrumental variable is weak and limits causal interpretation.



