clear all
use "${data}\Experiment_1\1_Raw\evaluations.dta"
merge m:1 IDNumber using "${data}\Experiment_1\1_Raw\personal_info_dataset.dta"
keep if _merge == 3 // filter out no-shows

replace firm = "Ziggo" if IDNumber=="MA31"
replace firm = "Ziggo" if IDNumber=="NM08" //two students requested to be assigned to a different firm than the one they had initially applied to. 

encode Gender, gen(gender)
 encode School, gen(school)
encode BSc_MSc, gen(msc) //2=msc, 1=bsc
encode firm, gen(firm_num)
gen dutch = cond(Dutch=="Yes", 1, 0)
rename EnglishLevel eng
destring eng, replace

gen Econ_Business =0
replace Econ_Business =1 if School=="Tilburg School of Economics and Management (TiSEM)"
replace Econ_Business=1 if University=="UU" // workshop was only offered to Econ/Business students in Utrecht

gen TiU=0
replace TiU=1 if University=="TiU"

rename CLLayout Layout_CL
rename CLIntro Intro_CL
rename CLExperience Experience_CL
rename CLMotivation Motivation_CL
rename CLClosing Closing_CL

rename CVLayout Layout_CV
rename CVEducation Education_CV
rename CVExperience Experience_CV
rename CVExtraCurr ExtraCurr_CV
   
rename Scale15LikelihoodtoIntervi Likelihood_Interview

gen Female = cond(gender ==1, 1, 0)

replace GPA = 7.5 if GPA == 0 //mean GPA of whole sample (pre-RCT)


replace Likelihood_Interview=4 if Likelihood_Interview==3.5

gen highchance = 0 
replace highchance = 1 if Likelihood_Interview > 3

local CLCV_vars CLTotal Layout_CL Intro_CL Experience_CL Motivation_CL Closing_CL CVTotal Layout_CV Education_CV Experience_CV ExtraCurr_CV
foreach var of local CLCV_vars {
	summarize `var' if treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
   
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
}

drop  Session Gender Dutch School BSc_MSc Q8_TiSEM_BSC_1 Q8_TLS_BSC_1 Q8_TSBS_BSC_1 Q8_TSHD_BSC_1 Q8_TSC_BSC_1 Year Q10_TiSEM_MSC_1 Q10_TLS_MSC_1 Q10_TSBS_MSC_1 Q10_TSHD_MSC_1 Q10_TSC_MSC_1 Q10_UU_Course _merge

save "${data}\Experiment_1\2_Final\FinalData_forAnalysis.dta", replace