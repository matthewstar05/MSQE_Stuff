********************************************************************************
* 			Labor Market Signals: The Role of Large Language Models			   *
* 							   Master file  								   *
*																			   *
*  						 15/02/2026											   *
********************************************************************************

********************************************************************************
* 			Purpose: Centralized code to run analysis           			   *
* 						Written in Stata 19 on Windows 						   *
********************************************************************************

// install following packages:
/*ssc install ietoolkit
ssc install winsor
ssc install winsor2 
ssc install distplot
ssc install qregplot
ssc install xtqreg
*/
* Root folder path
clear all 

clear matrix
estimates clear
cap log close
set more off


*** DIRECTORY
global repl_pckg "C:\Users\u191131\Dropbox\Research\ChatGPT_Cover_(Letter)_For_Me\08_Submissions\ChatGPT_ReplicationPackage"
global code "${repl_pckg}\Code"
global data "${repl_pckg}\Data" 
global output "${repl_pckg}\Output" 


cd "${repl_pckg}"

/* Main Switches */
local cleaning = 1
local analysis_main = 1
local analysis_app = 1

**************************************************************************
************************ Cleaning ****************************************
if `cleaning'==1 {
	// Experiment_1
	do "${code}\1_Cleaning\Experiment_1\01_cleaning_dataset.do"	
//	do "${code}\1_Cleaning\Experiment_1\02_cleaning_GPT.do"	 not allowed to provide underlying raw data due to GDPR regulations. However, code is provided.
//	do "${code}\1_Cleaning\Experiment_1\03_cleaning_browser_history.do"	: not allowed to provide underlying raw data due to GDPR regulations. However, code is provided.
	
	// Experiment_2
	do "${code}\1_Cleaning\Experiment_2\01_cleaning_dataset.do"	
		
}

if `cleaning'==0 {
	display "Data Cleaning code not run"	
}

**************************************************************************
************************ Main Analysis ***********************************
if `analysis_main'==1 {
	do "${code}\2_Analysis\1_Main_Analysis_code.do"	
}

if `analysis_main'==0 {
	display "Main Analysis code not run"	
}

**************************************************************************
************************ Appendix Analysis *******************************
if `analysis_app'==1 {
	do "${code}\2_Analysis\2_App_Analysis_code.do"	
}

if `analysis_app'==0 {
	display "Appendix Analysis code not run"	
}


**************************************************************************
************************ Structural Estimation ***************************
// Separately run the Matlab code