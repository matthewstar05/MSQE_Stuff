********************************************************************************
*PROJECT: Labor Market Signals: The Role of Large Language Models												   												   
*PURPOSE: Create Figures and Tables	of Appendix								   
********************************************************************************

clear all

/* Main Switches */
local appendix = 1 

global controls CVTotal GPA  msc Age gender

/* filepath for outputted tables and figures */.
global output_app "${output}/2_Appendix" 

/* Switch Conditions */

if `appendix'==1 {
// Experiment #1
	local TableA1				1 // Table A1: Balance Table: Demographics
	local TableA2				1 // Table A2: Balance Table: CV Evaluation
	local TableA3				1 // Table A3: Determinants of Interview Likelihood
	local TableA4				1 // Table A4: Heterogeneous Results: Men vs. Women
	local TableA5				1 // Table A5: Heterogeneous Results: Econ vs. Non-Econ degree
/// Figures A1 replicated in 1_Main_Analysis_code, under 'Figure 1'.
	local FigureA2				1 // Figure A2: Marginal Treatment Effects: Likelihood of Interview
	local TableA6				1 // Table A6: ChatGPT as the Recruiter
	local TableA7				1 // Table A7: Double Lasso regression
	local TableA8				1 // Table A8: Bootstrap (200 reps)
	local TableA9				1 // Table A9: Time Taken to Write Cover Letter	
	local TableA10				1 // Table A10: Balance Table: Browser History
	local TableA11			 	1 // Table A11: Treatment Effects: Browser History
	local TableA12				1 // Table A12: Probability of Not Having Browser History	
	local TableA13				1 // Table A13: Browser History Lee Bounds
	local TableA14			 	1 // Table A14: Effect of ChatGPT Training on Results
	local TableA15				1 // Table A15: Main Results: Effect of ChatGPT on Cover Letter No Clustered SEs
	local TableA16				1 // Table A16: OLS Regression: ChatGPT Prompts and Cover Letter Quality
	local TableA17				1 // Table A17: Effect of ChatGPT on Technical Writing Errors
	local FigureA7				1 // Figure A7: Raw Grades, Overlapping Histograms per Treatment
	local TableA18				1 // Table A18: Balance Table: Demographics and Duration
	local TableA19				1 // Table A19: Additional Results: Full Sample
	local TableA20				1 // Table A20: Additional Results: Upper-Tercile Cover Letters
	local TableA21				1 // Table A21: Additional Results: Medium-Tercile Cover Letters
	local TableA22				1 // Table A22: Additional Results: Low-Tercile Cover Letters
	local TableA23				1 // Table A23: Female Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
	local TableA24				1 // Table A24: Male Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
	local TableA25				1 // Table A25: Old Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
	local TableA26				1 // Table A26: Young Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
	local TableA27				1 // Table A27: Partial Info Only: Effect of Perception About ChatGPT Usage on Cover Letter Evaluation
	local TableA28				1 // Table A28: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - Lower Tercile
	local TableA29				1 // Table A29: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - Medium Tercile
	local TableA30				1 // Table A30: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - No Clustered SEs
	local TableA32				1 // Table A32: Personalization of Cover Letter Components	
	local TableA33				1 // Table A33: Agree-ability with Statements
	local TableA34				1 // Table A34: Recruiter Confidence Detecting Use of LLMs in Cover Letters
	local TableA35				1 // Table A35: Recruiter perceptions about Use of LLMs in Cover Letters
	local TableA36				1 // Table A36: Impact of LLMs vs. Algorithmic Writing Assistants
	local FigureA12				1 // Figure A12: Histogram of Recruiter's Perception on LLM Use Among Applicants
}

if `TableA1'==1 {
/****************************************************************************
Table A1: Balance Table: Demographics
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

preserve
collapse (mean) treatment dutch GPA eng msc Age Econ_Business TiU Female, by(IDNumber)
replace msc = msc - 1 // as MSC = 2, BSC = 1, so for ease of interpretation, just subtract one. 
iebaltab dutch GPA eng msc Age Econ_Business TiU Female, grpvar(treatment) savexlsx("${output_app}/TableA1.xlsx") stats(desc(sd) pair(p)) feqtest replace
restore
}	

if `TableA2'==1 {
/****************************************************************************
Table A2: Balance Table: CV Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

iebaltab CVTotal Layout_CV Education_CV Experience_CV ExtraCurr_CV, grpvar(treatment) savexlsx("${output_app}/TableA2.xlsx") stats(desc(sd) pair(p)) feqtest replace
}	

if `TableA3'==1 {
/****************************************************************************
Table A3: Determinants of Interview Likelihood
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"


local table2_vars Likelihood_Interview

local i 0
foreach var of local table2_vars {
		local ++i
		eststo model`i': ologit `var' Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Layout_CV_std Education_CV_std Experience_CV_std ExtraCurr_CV_std i.firm_num#i.recruiter i.school, vce(cluster IDNumber)
}

esttab model1 using "${output_app}/TableA3.tex", se keep(Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Layout_CV_std Education_CV_std Experience_CV_std ExtraCurr_CV_std) replace star(* 0.10 ** 0.05 *** 0.01) stats(N, labels("Observations"))  b(3)
eststo clear
}	

if `TableA4'==1 {
/****************************************************************************
Table A4: Heterogeneous Results: Men vs. Women
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

gen treat_female = treatment * Female

local tablea3_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Likelihood_Interview highchance

local i 0
foreach var of local tablea3_vars {
	if "`var'" == "Likelihood_Interview"  { 
		local ++i
		eststo model`i': ologit `var' treatment  Female treat_female CVTotal GPA msc Age i.firm_num#i.recruiter, vce(cluster IDNumber)
	}
	else if "`var'" == "highchance"  {
		local ++i
		eststo model`i': logit `var' treatment  Female treat_female CVTotal GPA msc Age i.firm_num#i.recruiter, vce(cluster IDNumber)
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' treatment  Female treat_female CVTotal GPA msc Age, absorb(firm_num#recruiter) vce(cluster IDNumber)
	}
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA4.tex", se keep(treatment Female treat_female) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))   b(3)
eststo clear
}	

if `TableA5'==1 {
/****************************************************************************
Table A5: Heterogeneous Results: Econ vs. Non-Econ degree
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

gen treat_econ = treatment * Econ_Business

local tablea4_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Likelihood_Interview highchance

local i 0
foreach var of local tablea4_vars {
	if "`var'" == "Likelihood_Interview"  { 
		local ++i
		eststo model`i': ologit `var' treatment Econ_Business treat_econ CVTotal GPA  msc Age gender i.firm_num#i.recruiter, vce(cluster IDNumber)
	}
	else if "`var'" == "highchance"  {
		local ++i
		eststo model`i': logit `var' treatment  Econ_Business treat_econ CVTotal GPA  msc Age gender i.firm_num#i.recruiter, vce(cluster IDNumber)
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' treatment Econ_Business treat_econ CVTotal GPA  msc Age gender, absorb(firm_num#recruiter) vce(cluster IDNumber)
	}
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA5.tex", se keep(treatment Econ_Business treat_econ) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))   b(3)
eststo clear
}	

if `FigureA2'==1 {
/****************************************************************************
Figure A2: Marginal Treatment Effects: Likelihood of Interview
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

preserve

ologit Likelihood_Interview treatment CVTotal GPA msc Age gender i.firm_num#i.recruiter i.school, vce(cluster IDNumber)
tempname results
matrix `results' = J(5, 2, .)
matrix colnames `results' = estimate se

forvalues i = 1/5 {
    quietly margins, dydx(treatment) predict(outcome(#`i'))
    matrix b = r(b)
    matrix V = r(V)
    local est = b[1,1]
    local se = sqrt(V[1,1])
    matrix `results'[`i', 1] = (`est', `se')
}

clear
svmat `results', names(col)
gen outcome = _n
label define outcomelbl 1 "1" 2 "2" 3 "3" 4 "4" 5 "5"
label values outcome outcomelbl

// Calculate confidence intervals
gen lb = estimate - 1.96*se
gen ub = estimate + 1.96*se

twoway (bar estimate outcome, color(navy%50)) (rcap ub lb outcome, color(navy) lwidth(thick)), graphregion(color(white)) plotregion(color(white)) ytitle("Marginal Effect of Treatment") xtitle("Likelihood of Being Interviewed") title("Marginal Effects of Treatment on Interview Likelihood") subtitle("with 95% Confidence Intervals") xlabel(1(1)5, valuelabel) yline(0, lpattern(dash)) legend(off)
graph export "${output_app}/FigureA2.pdf", as(pdf) name("Graph") replace

restore
}	

if `TableA6'==1 {
/****************************************************************************
Table A6: ChatGPT as the Recruiter
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\GPTgrades.dta"

egen GPT_CLTotal = rowmean(GPT_Layout_CL GPT_Intro_CL GPT_Experience_CL GPT_Motivation_CL GPT_Closing_CL)
egen GPT_CVTotal = rowmean(GPT_Layout_CV GPT_Education_CV GPT_Experience_CV GPT_ExtraCurr_CV)

local GPT_grades GPT_Layout_CL GPT_Intro_CL GPT_Experience_CL GPT_Motivation_CL GPT_Closing_CL GPT_CLTotal GPT_Layout_CV GPT_Education_CV GPT_Experience_CV GPT_ExtraCurr_CV GPT_CVTotal
foreach var of local GPT_grades {
	summarize `var' if treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
   
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
}

gen GPT_highchance=0
replace GPT_highchance=1 if GPT_Likelihood_Interview>3

local tablea5_vars GPT_CLTotal_std GPT_Layout_CL_std GPT_Intro_CL_std GPT_Experience_CL_std GPT_Motivation_CL_std GPT_Closing_CL_std  GPT_Likelihood_Interview GPT_highchance
local i 0

foreach var of local tablea5_vars {
	if "`var'" == "GPT_Likelihood_Interview"  { 
		local ++i
		eststo model`i': ologit `var' treatment GPT_CVTotal_std GPA  msc Age gender i.school, vce(robust)
	}
	else if "`var'" == "GPT_highchance"  {	
		local ++i
		eststo model`i': logit `var' treatment GPT_CVTotal_std GPA  msc Age gender i.school , vce(robust)
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' treatment GPT_CVTotal_std GPA msc Age gender, absorb(school) vce(robust)
	}
		quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA6.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))  b(3)
eststo clear
}	

if `TableA7'==1 {
/****************************************************************************
Table A7: Double Lasso regression
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

local tablea6_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std

local i 0
foreach var of local tablea6_vars {
	local ++i
	eststo model`i': pdslasso `var' treatment (CVTotal dutch GPA eng msc Age Econ_Business Female TiU firm_num#recruiter school), aset(firm_num#recruiter school) cluster(IDNumber)
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}
esttab model1 model2 model3 model4 model5 model6 using "${output_app}/TableA7.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))   b(3)
eststo clear

}	

if `TableA8'==1 {
/****************************************************************************
Table A8: Bootstrap (200 reps)
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

local tablea7_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std

local i 0
foreach var of local tablea7_vars {
	local ++i
	eststo model`i': bootstrap, reps(200) seed(10): reghdfe `var' treatment CVTotal GPA msc Age gender, absorb(firm_num#recruiter school) vce(cluster IDNumber)  
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 using "${output_app}/TableA8.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))   b(3)
eststo clear
}	

if `TableA9'==1 {
/****************************************************************************
Table A9: Time Taken to Write Cover Letter
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"


merge m:1 IDNumber using "${data}\Experiment_1\2_Final\Time_taken.dta"
keep if _merge == 3

****** Result: Time taken to complete cover letter
collapse (mean) Time_Taken treatment CVTotal GPA msc Age gender firm_num school, by(IDNumber)
replace Time_Taken= Time_Taken/60
gen Time_Taken_w75=Time_Taken
replace Time_Taken_w75=75 if Time_Taken>=75 //75 minutes, the upper bound
gen Time_Taken_w60=Time_Taken
replace Time_Taken_w60=60 if Time_Taken>=60 //60 minutes, the upper bound

local timetaken_vars Time_Taken Time_Taken_w75 Time_Taken_w60

local i 0
foreach var of local timetaken_vars {
	local ++i
	eststo model`i': reghdfe `var' treatment CVTotal GPA  msc Age gender, absorb(firm_num school) vce(cluster IDNumber) 
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 using "${output_app}/TableA9.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))  b(3)
eststo clear
}	

if `TableA10'==1 {
/****************************************************************************
Table A10: Balance Table: Browser History
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\Browser_history.dta"

iebaltab CLTotal CVTotal treatment dutch GPA eng msc Age Econ_Business TiU Female, grpvar(No_BrowserHis) savexlsx("${output_app}/TableA10.xlsx") stats(desc(sd) pair(p)) feqtest replace
}	

if `TableA11'==1 {
/****************************************************************************
Table A11: Treatment Effects:Browser History
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\Browser_history.dta"

global table4_vars freq_websites google_sum firm_searched_sum CL_sum grammar_sum translation_sum 
local i 0
foreach var of global table4_vars {
	local ++i
	eststo model`i': pdslasso `var' treatment (CVTotal dutch GPA eng msc Age Econ_Business Female TiU i.firm_num i.school), aset(i.firm_num i.school) robust
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 using "${output_app}/TableA11.tex", se keep(treatment) replace  stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))  b(3)
eststo clear
}	

if `TableA12'==1 {
/****************************************************************************
Table A12: Probability of Not Having Browser History
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\Browser_history.dta"

local tablea11_vars No_BrowserHis

local i 0
foreach var of local tablea11_vars {
	local ++i
	eststo model`i': pdslasso `var' treatment (CVTotal dutch GPA eng msc Age Econ_Business Female TiU i.firm_num i.school), aset(i.firm_num i.school) robust

	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}
esttab model1 using "${output_app}/TableA12.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))   b(3)
 eststo clear
}	

if `TableA13'==1 {
/****************************************************************************
Table A13: Browser History Lee Bounds
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\Browser_history.dta"

global tablea12_vars freq_websites google_sum firm_searched_sum CL_sum grammar_sum translation_sum 

*********** Lee Bounds (2009) Regressions, due to differential 'attrition' in Treatment
// Will be done manually, as leebounds command does not allow for control variables / Fixed Effects
// tabstat No_BrowserHis, by(treatment)
// 1 minus 'No_BrowserHis'
// Treatment group: 79.17% of the sample we have the browser history
// Control group: 95.38% of the sample we have the browser history
// Differential Attrition Rate is: 95.38% - 79.17% = 16.22%
// This is equal to 16.22% / 95.38% = 17.00% of the Control Group sample

// To get a lower bound, we trim the TOP 17.00% of the control group (for each outcome variable)
local i 0
foreach var of global tablea12_vars {
	gen `var'_c = `var' if treatment ==0
	winsor2 `var'_c, cuts(0 83.00) suffix(_lb) trim
	gen `var'_lb = `var' if treatment ==1
	replace `var'_lb = `var'_c_lb if treatment==0
	drop `var'_c `var'_c_lb
	local ++i
	eststo model`i': pdslasso `var'_lb treatment (CVTotal dutch GPA eng msc Age Econ_Business Female TiU i.firm_num i.school), aset(i.firm_num i.school) robust
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}
esttab model1 model2 model3 model4 model5 model6 using "${output_app}/TableA13a.tex", se keep(treatment) replace  stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))  b(3)
eststo clear

// To get an upper bound, we trim the BOTTOM 17.00% of the control group (for each outcome variable)
local i 0
foreach var of global tablea12_vars {
	gen `var'_c = `var' if treatment ==0
	winsor2 `var'_c, cuts(17.00 100) suffix(_ub) trim
	gen `var'_ub = `var' if treatment ==1
	replace `var'_ub = `var'_c_ub if treatment==0
	drop `var'_c `var'_c_ub
	local ++i
	eststo model`i': pdslasso `var'_ub treatment (CVTotal dutch GPA eng msc Age Econ_Business Female TiU i.firm_num i.school), aset(i.firm_num i.school) robust
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}
esttab model1 model2 model3 model4 model5 model6 using "${output_app}/TableA13b.tex", se keep(treatment) replace  stats(ControlGroupMean N, labels("Control Group Mean" "Observations"))  b(3)
eststo clear

}	

if `TableA14'==1 {
/****************************************************************************
Table A14: Effect of ChatGPT Training on Results
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"
 
merge m:1 IDNumber using "${data}\Experiment_1\2_Final\GPTgrades.dta"
preserve

local table5_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std

local i 0
foreach var of local table5_vars {
	keep if treatment==1	
	local ++i
	eststo model`i': reghdfe `var' GPT_grade CVTotal_std GPA msc Age gender, absorb(i.recruiter school) vce(cluster IDNumber)
	quietly summarize `var' if treatment == 1
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''	
}
esttab model1 model2 model3 model4 model5 model6 using "${output_app}/TableA14.tex", se keep(GPT_grade) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Group Mean" "Observations"))   b(3)
eststo clear

restore
}	

if `TableA15'==1 {
/****************************************************************************
Table A15: Main Results: Effect of ChatGPT on Cover Letter No Clustered SEs
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

local tablea13_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Likelihood_Interview highchance

local i 0
foreach var of local tablea13_vars {
	if "`var'" == "Likelihood_Interview"  { 
		quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
		
	local ++i
	eststo model`i': ologit `var' treatment $controls i.firm_num#i.recruiter i.school, vce(robust)
	}
	else if "`var'" == "highchance"  {
		quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
		
	local ++i
	eststo model`i': logit `var' treatment $controls i.firm_num#i.recruiter i.school, vce(robust)
	}
	else {
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
	
	local ++i
	eststo model`i': reghdfe `var' treatment $controls, absorb(firm_num#recruiter school) vce(robust) 
	}
}
//i.school has been omitted from logit regression, as "2.school != 0 predicts failure perfectly;", and hence "2.school omitted and 18 obs not used." To avoid that, i.school is omitted.

esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA15.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations")) b(3)
eststo clear
}	

if `TableA16'==1 {
/****************************************************************************
Table A16: OLS Regression: ChatGPT Prompts and Cover Letter Quality
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"
 

merge m:1 IDNumber using "${data}\Experiment_1\2_Final\Num_of_ChatGPT_prompts.dta"
keep if _merge==3
drop _merge

local tablea3_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Likelihood_Interview highchance

local i 0
foreach var of local tablea3_vars {
	if "`var'" == "Likelihood_Interview"  { 
		local ++i
		eststo model`i': ologit `var' Number_of_Exchanges Female CVTotal GPA msc Age i.firm_num#i.recruiter, vce(cluster IDNumber)	
	}
	else if "`var'" == "highchance"  {
		local ++i
		eststo model`i': logit `var' Number_of_Exchanges Female  CVTotal GPA msc Age i.firm_num#i.recruiter, vce(cluster IDNumber)
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Number_of_Exchanges Female CVTotal GPA msc Age, absorb(firm_num#recruiter) vce(cluster IDNumber)
	}
}

esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA16.tex", se keep(Number_of_Exchanges) replace star(* 0.10 ** 0.05 *** 0.01) stats( N, labels( "Observations"))   b(3)
eststo clear
}	

if `TableA17'==1 {
/****************************************************************************
Table A17: Effect of ChatGPT on Technical Writing Errors
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

collapse (mean)  gender school msc firm_num dutch Econ_Business GPA Age TiU Female highchance recruiter CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std CVTotal_std Layout_CV_std Education_CV_std Experience_CV_std ExtraCurr_CV_std, by( IDNumber)
merge 1:1 IDNumber using "${data}\Experiment_1\1_Raw\readability_error_rate.dta"

local tablea14_vars capitalization possible_typo grammar punctuation typography style miscellaneous redundant_phrases nonstandard_phrases commonly_confused_words collocations semantics

local i 0
foreach var of local tablea14_vars {	
	local ++i
	eststo model`i': reghdfe `var' treatment CVTotal GPA  msc Age gender, absorb(school) vce(robust) 
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 model7 model8 model9 model10 model11 model12 using "${output_app}/TableA17.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations")) b(3)
eststo clear
}	

if `FigureA7'==1 {
/****************************************************************************
Figure A7: Raw Grades, Overlapping Histograms per Treatment
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

twoway  ///
  (histogram CLTotal if treatment==0,    ///
     start(0) width(0.5) percent      ///
     fcolor(red%40) lcolor(red%40))           ///
  (histogram CLTotal if treatment==1,    ///
     start(0) width(0.5) percent       ///
     fcolor(blue%40) lcolor(blue%40))         ///
  ,                                          ///
  title("Histogram of 'Cover Letter: Total' Score by Treatment")  ///
  ylabel(0(5)20)  xlabel(0(1)10)     xtitle("")                 ///
  legend( order(1 "Control" 2 "Treated") rows(1) position(6) ) 
	graph export "${output_app}/FigureA7_a.pdf", replace
	
twoway  ///
  (histogram Intro_CL if treatment==0,    ///
     start(0) width(0.5) percent      ///
     fcolor(red%40) lcolor(red%40))           ///
  (histogram Intro_CL if treatment==1,    ///
     start(0) width(0.5) percent       ///
     fcolor(blue%40) lcolor(blue%40))         ///
  ,                                          ///
  title("Histogram of 'Cover Letter: Introduction' Score by Treatment")  ///
  ylabel(0(5)30)  xlabel(0(1)10)     xtitle("")                 ///
  legend( order(1 "Control" 2 "Treated") rows(1) position(6) ) 
	graph export "${output_app}/FigureA7_b.pdf", replace
	
twoway  ///
  (histogram Closing_CL if treatment==0,    ///
     start(0) width(0.5) percent      ///
     fcolor(red%40) lcolor(red%40))           ///
  (histogram Closing_CL if treatment==1,    ///
     start(0) width(0.5) percent       ///
     fcolor(blue%40) lcolor(blue%40))         ///
  ,                                          ///
  title("Histogram of 'Cover Letter: Conclusion' Score by Treatment")  ///
  ylabel(0(5)30)  xlabel(0(1)10)     xtitle("")                 ///
  legend( order(1 "Control" 2 "Treated") rows(1) position(6) ) 
	graph export "${output_app}/FigureA7_c.pdf", replace	
}

if `TableA18'==1 {
/****************************************************************************
Table A18: Balance Table: Demographics and Duration
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
destring Durationinseconds Control_descrip_time PartInfo_descrip_time FullInfo_descrip_time, replace
egen Duration_intro = rowtotal(Control_descrip_time PartInfo_descrip_time FullInfo_descrip_time)

gen Duration_mins = Durationinseconds / 60
gen Duration_intro_mins = Duration_intro / 60

iebaltab Duration_mins Duration_intro_mins age Female full_time_empl full_part_time student, grpvar(Treatment) savexlsx("${output_app}/TableA18.xlsx") stats(desc(sd) pair(p)) feqtest replace
}	

if `TableA19'==1 {
/****************************************************************************
Table A19: Additional Results: Full Sample
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

local time_vars time

foreach var of local time_vars {
	summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
	}

local i 0
local other_reg_vars CVimpor time_std

foreach var of local other_reg_vars {
	if "`var'" == "CVimpor" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female  i.CoverLetter, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, absorb(i.CoverLetter) vce(cluster recruiter_id) 

	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''

	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	
	}
esttab model1 model2 using "${output_app}/TableA19.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
}

if `TableA20'==1 {
/****************************************************************************
Table A20: Additional Results: Upper Tercile Cover Letters
****************************************************************************/

clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if CL_high_tercile==1

local time_vars time

foreach var of local time_vars {
	summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
	}

local i 0

local other_reg_vars CVimpor time_std

foreach var of local other_reg_vars {
	if "`var'" == "CVimpor" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female  i.CoverLetter, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, absorb(i.CoverLetter) vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''

	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	
	}
esttab model1 model2 using "${output_app}/TableA20.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)

restore
}

if `TableA21'==1 {
/****************************************************************************
Table A21: Additional Results: Medium-Tercile Cover Letters
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if CL_med_tercile==1

local time_vars time

foreach var of local time_vars {
	summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
	}

local i 0

local other_reg_vars CVimpor time_std

foreach var of local other_reg_vars {
	if "`var'" == "CVimpor" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female  i.CoverLetter, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, absorb(i.CoverLetter) vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''

	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	
	}
esttab model1 model2 using "${output_app}/TableA21.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}

if `TableA22'==1 {
/****************************************************************************
Table A22: Additional Results: Low-Tercile Cover Letters
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if CL_low_tercile==1

local time_vars time

foreach var of local time_vars {
	summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
	}

local i 0

local other_reg_vars CVimpor time_std

foreach var of local other_reg_vars {
	if "`var'" == "CVimpor" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female  i.CoverLetter, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, absorb(i.CoverLetter) vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)

	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	}
esttab model1 model2 using "${output_app}/TableA22.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)

restore
}

if `TableA23'==1 {
/****************************************************************************
Table A123: Female Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if Female==1 

local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT, vce(cluster recruiter_id)  
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA23.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}	

if `TableA24'==1 {
/****************************************************************************
Table A24: Male Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if Female==0 

local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT, vce(cluster recruiter_id)  
	
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA24.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}	

if `TableA25'==1 {
/****************************************************************************
Table A25: Old Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve

egen median_age = median(age) // median split
		gen OldAge = cond(age > median_age, 1, 0) 

keep if OldAge==1

local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT, vce(cluster recruiter_id)  
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 

	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA25.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}	

if `TableA26'==1 {
/****************************************************************************
Table A26: Young Recruiters: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve

egen median_age = median(age) // median split
		gen OldAge = cond(age > median_age, 1, 0) 

keep if OldAge==0

local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT , vce(cluster recruiter_id)  
	
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA26.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}	

if `TableA27'==1 {
/****************************************************************************
Table A27: Partial Info Only: Effect of Perception About ChatGPT Usage on Cover Letter Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"

forvalues i=1/12 {
rename CL`i'_writtenGPT CL_writtenGPT_`i'
} 
keep recruiter_id Treatment CL_writtenGPT_1 CL_writtenGPT_2 CL_writtenGPT_3 CL_writtenGPT_4 CL_writtenGPT_5 CL_writtenGPT_6 CL_writtenGPT_7 CL_writtenGPT_8 CL_writtenGPT_9 CL_writtenGPT_10 CL_writtenGPT_11 CL_writtenGPT_12
reshape long CL_writtenGPT_, i(recruiter_id) j(CoverLetter)
drop if CL_writtenGPT_=="" 
gen CL_thinks_writtenGPT =0
replace CL_thinks_writtenGPT =1 if CL_writtenGPT_=="Yes"
drop CL_writtenGPT_
merge 1:1 recruiter_id CoverLetter using "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

keep if _merge==3
local i 0
local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' CL_thinks_writtenGPT age age_dummy Female, vce(cluster recruiter_id) 	
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' CL_thinks_writtenGPT, vce(cluster recruiter_id)  
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' CL_thinks_writtenGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 
	}
	quietly summarize `var' if CL_thinks_writtenGPT == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA27.tex", se keep(CL_thinks_writtenGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean ControlGroupSD N, labels("Control Group Mean"  "Control Group S.D." "N")) b(2)
}	

if `TableA28'==1 {
/****************************************************************************
Table A28: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - Lower Tercile
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"
keep if CL_low_tercile==1 
local i 0
local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT, vce(cluster recruiter_id)  
	
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''	
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
}
	
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA28.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
}	

if `TableA29'==1 {
/****************************************************************************
Table A29: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - Middle Tercile
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if CL_med_tercile==1 

local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT , vce(cluster recruiter_id)  
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(cluster recruiter_id) 
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'	
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA29.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}	

if `TableA30'==1 {
/****************************************************************************
Table A30: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - No Clustered Standard Errors
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, vce(robust)
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else if "`var'" == "highchance"  {
	local ++i
	eststo model`i': logit `var' Partial Full CL_written_GPT part_clGPT full_clGPT , vce(robust)
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
	else {
	local ++i
	eststo model`i': reghdfe `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female, noabsorb vce(robust)
	quietly summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
	local sd_`var' = r(sd)
	
	estadd scalar ControlGroupMean = `mean_`var''
	estadd scalar ControlGroupSD = `sd_`var''
	}
     quietly ttest `var', by(PartialvFull) unequal
     local pvalue_`var' = r(p)
    estadd scalar p_value_PartFull = `pvalue_`var''
	
     quietly ttest `var', by(Part_CL) unequal
     local pvalue_`var'_p = r(p)
    estadd scalar p_value_Part_CL = `pvalue_`var'_p'
	
     quietly ttest `var', by(Full_CL) unequal
     local pvalue_`var'_f = r(p)
    estadd scalar p_value_Full_CL = `pvalue_`var'_f'
	
     quietly ttest `var', by(gpt_part_v_full) unequal
     local pvalue_`var'_g = r(p)
    estadd scalar p_value_yesgpt_CL = `pvalue_`var'_g'
	}
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_app}/TableA30.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
}	

if `TableA32'==1 {
/****************************************************************************
Table A32: Personalization of Cover Letter Components
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
tabstat personalized_layout personalized_intro personalized_experience personalized_motivation personalized_conclusion
}	

if `TableA33'==1 {
/****************************************************************************
Table A33: Agree-ability with Statements
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
tab accept_useLLM
tab disclose_useLLM
tab LLM_improvegrammar
tab LLM_morepersonal

tabstat accept_useLLM disclose_useLLM LLM_improvegrammar LLM_morepersonal
}	

if `TableA34'==1 {
/****************************************************************************
Table A34: Recruiter Confidence Detecting Use of LLMs in Cover Letters
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
tab conf_detectLLM
tabstat conf_detectLLM
}	

if `TableA35'==1 {
/****************************************************************************
Table A35: Recruiter perceptions about Use of LLMs in Cover Letters
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
tab feel_useLLM
tabstat feel_useLLM
}	

if `TableA36'==1 {
/****************************************************************************
Table A36: Impact of LLMs vs. Algorithmic Writing Assistants
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
tab effect_vs_writingass
}	

if `FigureA12'==1 {
/****************************************************************************
Figure A12: Histogram of Recruiter's Perception on LLM Use Among Applicants
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta"
histogram perc_appl_usingLLM , percent color(gs8) xtitle("Fraction of Applicants Using LLMs") plotregion(color(white)) graphregion(color(white)) xlabel(0(10)100)
graph export "${output_app}/FigureA12.pdf", as(pdf) name("Graph") replace
}	
