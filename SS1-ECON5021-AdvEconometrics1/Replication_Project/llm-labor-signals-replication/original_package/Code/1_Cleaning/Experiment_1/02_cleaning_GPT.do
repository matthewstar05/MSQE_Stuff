clear all 

import excel "${GPT_eval1}\GPTconvos_clean.xlsx", sheet("Sheet1") firstrow

save "${GPT_eval1}\GPTconvos_clean.dta", replace

clear all

import excel "${GPT_eval1}\CL_Sentiment_clean (2).xlsx", sheet("Sheet1") firstrow
rename UniqueID IDNumber
save "${GPT_eval1}\CL_Sentiment_clean.dta", replace

merge 1:1 IDNumber using "${GPT_eval1}\GPTconvos_clean.dta"

drop _merge

save "${GPT_eval1}\GPT_analysis.dta", replace

clear all

use "${data_analysis1}\FinalData_forAnalysis.dta"

drop _merge

merge m:1 IDNumber using "${GPT_eval1}\GPT_analysis.dta"
drop if _merge==2
drop _merge

save "${data}\Experiment_1\2_Final\GPTgrades.dta", replace


