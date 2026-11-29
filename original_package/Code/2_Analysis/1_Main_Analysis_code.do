********************************************************************************
*PROJECT: Labor Market Signals: The Role of Large Language Models												   
*PURPOSE: Create Figures and Tables	of Main Paper								   
********************************************************************************

clear all

/* Main Switches */
local mainpaper = 1

global controls CVTotal GPA  msc Age gender

/* filepath for outputted tables and figures */
global output_main "${output}/1_Main_Paper" 
global output_app "${output}/2_Appendix" 

/* Switch Conditions */
if `mainpaper'==1 {
	local Table1				1 // Table 1: Main Results: Effect of ChatGPT on Cover Letter
	local Table2			 	1 // Table 2: Effect of ChatGPT on Clarity and Readability
	local Table3			 	1 // Table 3: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
	local Table4			 	1 // Table 4: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - Upper Tercile
	local Figure1			 	1 // Figure 1: Quantile Regressions
}

if `Table1'==1 {
/****************************************************************************
Table 1: Main Results: Effect of ChatGPT on Cover Letter
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

local table1_vars CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std Likelihood_Interview highchance

local i 0
foreach var of local table1_vars {
	if "`var'" == "Likelihood_Interview"  { 
		quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''
		
		local ++i
		eststo model`i': ologit `var' treatment $controls i.firm_num#i.recruiter i.school, vce(cluster IDNumber)
	
	}
	else if "`var'" == "highchance"  {
		quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''
		
		local ++i
		eststo model`i': logit `var' treatment $controls i.firm_num#i.recruiter i.school, vce(cluster IDNumber)
	}
	else {
	
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''
	
	local ++i
	eststo model`i': reghdfe `var' treatment $controls, absorb(firm_num#recruiter school) vce(cluster IDNumber) 
	}	
}
//i.school has been omitted from logit regression, as "2.school != 0 predicts failure perfectly;", and hence "2.school omitted and 18 obs not used." To avoid that, i.school is omitted.

esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_main}/Table1.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations")) b(3)
eststo clear
}	


if `Table2'==1 {
/****************************************************************************
Table 2: Effect of ChatGPT on Clarity and Readability
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

tab IDNumber
collapse (mean)  gender school msc firm_num dutch Econ_Business GPA Age TiU Female highchance recruiter CLTotal_std Layout_CL_std Intro_CL_std Experience_CL_std Motivation_CL_std Closing_CL_std CVTotal_std Layout_CV_std Education_CV_std Experience_CV_std ExtraCurr_CV_std, by( IDNumber)
merge 1:1 IDNumber using "${data}\Experiment_1\1_Raw\readability_error_rate.dta"
drop _merge
merge 1:1 IDNumber using "${data}\Experiment_1\1_Raw\word_length.dta"


local table3_vars total_errors error_rate cl_flesch_ease cl_flesch_kincaid num_words AvWordLengthCL 

local i 0
foreach var of local table3_vars {	
	local ++i
	eststo model`i': reghdfe `var' treatment CVTotal GPA  msc Age gender, absorb(school) vce(robust) 
	quietly summarize `var' if treatment == 0
    local mean_`var' = r(mean)
	
	estadd scalar ControlGroupMean = `mean_`var''
}

esttab model1 model2 model3 model4 model5 model6 using "${output_main}/Table2.tex", se keep(treatment) replace star(* 0.10 ** 0.05 *** 0.01) stats(ControlGroupMean N, labels("Control Group Mean" "Observations")) b(3)
eststo clear
}	


if `Table3'==1 {
/****************************************************************************
Table 3: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"
local i 0

local CL_reg_vars total_CL_std layout_CL_std intro_CL_std exp_CL_std motiv_CL_std closing_CL_std LH_interview highchance

foreach var of local CL_reg_vars {
	if "`var'" == "LH_interview" { 
		local ++i
		eststo model`i': ologit `var' Partial Full CL_written_GPT part_clGPT full_clGPT age age_dummy Female , vce(cluster recruiter_id) 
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
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_main}/Table3.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
}

if `Table4'==1 {
/****************************************************************************
Table 4: Main Results: Effect of Knowledge About ChatGPT Usage on Cover Letter Evaluation - Upper Tercile
****************************************************************************/
clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

preserve
keep if CL_high_tercile==1 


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
esttab model1 model2 model3 model4 model5 model6 model7 model8 using "${output_main}/Table4.tex", se keep(Partial Full CL_written_GPT part_clGPT full_clGPT) replace star(* 0.10 ** 0.05 *** 0.01) stats(p_value_Part_CL p_value_Full_CL p_value_PartFull p_value_yesgpt_CL ControlGroupMean ControlGroupSD N, labels("t-test Partial: ChatGPT vs. No" "t-test Full: ChatGPT vs. No" "t-test Partial vs. Full: No ChatGPT" "t-test Partial vs. Full: Yes ChatGPT" "Control Group Mean"  "Control Group S.D." "N")) b(2)
restore
}	

if `Figure1'==1 {
/****************************************************************************
Figure 1: Quantile Regressions
****************************************************************************/
clear all
use "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta"

xtset firm_num
xtqreg CLTotal_std treatment CVTotal GPA msc Age gender i.school i.recruiter, q(0.05(0.05)0.95)
qregplot treatment, lnopt(lwidth(thick)) graphregion(color(white)) plotregion(color(white)) xtitle("Percentile") ytitle("Standardized Treatment Effect") title("Cover Letter: Total Score") yline(0, lcolor(black))  xsize(6) xlabel(0(20)100) graphregion(margin(t=5)) graphregion(margin(r=5))
graph export "${output_main}/Figure1a.pdf", name("Graph") as(pdf) replace

xtqreg Intro_CL_std treatment CVTotal GPA msc Age gender i.school i.recruiter, q(0.05(0.05)0.95)
qregplot treatment, lnopt(lwidth(thick)) graphregion(color(white)) plotregion(color(white)) xtitle("Percentile") ytitle("Standardized Treatment Effect") title("Cover Letter: Introduction") yline(0, lcolor(black))  xsize(6) xlabel(0(20)100) graphregion(margin(t=5)) graphregion(margin(r=5))
graph export "${output_main}/Figure1b.pdf", name("Graph") as(pdf) replace

xtqreg Closing_CL_std treatment CVTotal GPA msc Age gender i.school i.recruiter, q(0.05(0.05)0.95)
qregplot treatment, lnopt(lwidth(thick)) graphregion(color(white)) plotregion(color(white)) xtitle("Percentile") ytitle("Standardized Treatment Effect") title("Cover Letter: Closing") yline(0, lcolor(black))  xsize(6) xlabel(0(20)100) graphregion(margin(t=5)) graphregion(margin(r=5))
graph export "${output_main}/Figure1c.pdf", name("Graph") as(pdf) replace

xtqreg Layout_CL_std treatment CVTotal GPA msc Age gender i.school i.recruiter, q(0.05(0.05)0.95)
qregplot treatment, lnopt(lwidth(thick)) graphregion(color(white)) plotregion(color(white)) xtitle("Percentile") ytitle("Standardized Treatment Effect") title("Cover Letter: Layout") yline(0, lcolor(black))  xsize(6) xlabel(0(20)100) graphregion(margin(t=5)) graphregion(margin(r=5))
graph export "${output_app}/FigureA1a.pdf", name("Graph") as(pdf) replace

xtqreg Experience_CL_std treatment CVTotal GPA msc Age gender i.school i.recruiter, q(0.05(0.05)0.95)
qregplot treatment, lnopt(lwidth(thick)) graphregion(color(white)) plotregion(color(white)) xtitle("Percentile") ytitle("Standardized Treatment Effect") title("Cover Letter: Experience") yline(0, lcolor(black))  xsize(6) xlabel(0(20)100) graphregion(margin(t=5)) graphregion(margin(r=5))
graph export "${output_app}/FigureA1b.pdf", name("Graph") as(pdf) replace

xtqreg Motivation_CL_std treatment CVTotal GPA msc Age gender i.school i.recruiter, q(0.05(0.05)0.95)
qregplot treatment, lnopt(lwidth(thick)) graphregion(color(white)) plotregion(color(white)) xtitle("Percentile") ytitle("Standardized Treatment Effect") title("Cover Letter: Motivation") yline(0, lcolor(black))  xsize(6) xlabel(0(20)100) graphregion(margin(t=5)) graphregion(margin(r=5))
graph export "${output_app}/FigureA1c.pdf", name("Graph") as(pdf) replace   
}	

