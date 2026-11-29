clear all

import excel "${data}\Experiment_2\0_Raw_data\HR_Evaluations_November 10, 2024_10.30.xlsx", sheet("Sheet0") firstrow

** Description Pages, Time Taken on the Pages
rename Q7_PageSubmit Control_descrip_time
rename Q85_PageSubmit PartInfo_descrip_time
rename Q175_PageSubmit FullInfo_descrip_time 

rename A unique_ID

drop if Control_descrip_time=="Timing - Page Submit"

drop IPAddress Progress Finished RecordedDate Q7_ClickCount RecipientLastName RecipientFirstName RecipientEmail ExternalReference LocationLatitude LocationLongitude DistributionChannel UserLanguage Q1 Q7_FirstClick Q7_LastClick Status Q13_FirstClick Q13_LastClick Q13_ClickCount Q19_FirstClick Q19_LastClick Q19_ClickCount Q25_FirstClick Q25_LastClick Q25_ClickCount Q31_FirstClick Q31_LastClick Q31_ClickCount Q37_FirstClick Q37_LastClick Q37_ClickCount Q43_FirstClick Q43_LastClick Q43_ClickCount Q49_FirstClick Q49_LastClick Q49_ClickCount Q55_FirstClick Q55_LastClick Q55_ClickCount Q61_FirstClick Q61_LastClick Q61_ClickCount Q67_FirstClick Q67_LastClick Q67_ClickCount Q73_FirstClick Q73_LastClick Q73_ClickCount Q79_FirstClick Q79_LastClick Q79_ClickCount Q85_FirstClick Q85_LastClick Q85_ClickCount Q92_FirstClick Q92_LastClick Q92_ClickCount Q99_FirstClick Q99_LastClick Q99_ClickCount Q106_FirstClick Q106_LastClick Q106_ClickCount Q113_FirstClick Q113_LastClick Q113_ClickCount Q120_FirstClick Q120_LastClick Q120_ClickCount Q127_FirstClick Q127_LastClick Q127_ClickCount Q134_FirstClick Q134_LastClick Q134_ClickCount Q141_FirstClick Q141_LastClick Q141_ClickCount Q148_FirstClick Q148_LastClick Q148_ClickCount Q155_FirstClick Q155_LastClick Q155_ClickCount Q162_FirstClick Q162_LastClick Q162_ClickCount Q169_FirstClick Q169_LastClick Q169_ClickCount Q175_FirstClick Q175_LastClick Q175_ClickCount Q181_FirstClick Q181_LastClick Q181_ClickCount Q187_FirstClick Q187_LastClick Q187_ClickCount Q193_FirstClick Q193_LastClick Q193_ClickCount Q199_FirstClick Q199_LastClick Q199_ClickCount Q205_FirstClick Q205_LastClick Q205_ClickCount Q211_FirstClick Q211_LastClick Q211_ClickCount Q217_FirstClick Q217_LastClick Q217_ClickCount Q223_FirstClick Q223_LastClick Q223_ClickCount Q229_FirstClick Q229_LastClick Q229_ClickCount Q235_FirstClick Q235_LastClick Q235_ClickCount Q241_FirstClick Q241_LastClick Q241_ClickCount Q247_FirstClick Q247_LastClick Q247_ClickCount Q381 Q381_5_TEXT Q382

forvalues i=1/6 {
	rename Q10_`i' CL1_C_`i' 
	rename Q16_`i' CL2_C_`i' 
	rename Q22_`i' CL3_C_`i' 
	rename Q28_`i' CL4_C_`i' 
	rename Q34_`i' CL5_C_`i' 
	rename Q40_`i' CL6_C_`i' 
	rename Q46_`i' CL7_C_`i' 
	rename Q52_`i' CL8_C_`i' 
	rename Q58_`i' CL9_C_`i' 
	rename Q64_`i' CL10_C_`i' 
	rename Q70_`i' CL11_C_`i' 
	rename Q76_`i' CL12_C_`i' 
	
	rename Q88_`i' CL1_P_`i' 
	rename Q95_`i' CL2_P_`i' 
	rename Q102_`i' CL3_P_`i' 
	rename Q109_`i' CL4_P_`i' 
	rename Q116_`i' CL5_P_`i' 
	rename Q123_`i' CL6_P_`i' 
	rename Q130_`i' CL7_P_`i' 
	rename Q137_`i' CL8_P_`i' 
	rename Q144_`i' CL9_P_`i' 
	rename Q151_`i' CL10_P_`i' 
	rename Q158_`i' CL11_P_`i' 
	rename Q165_`i' CL12_P_`i' 
	
	rename Q178_`i' CL1_F_`i' 
	rename Q184_`i' CL2_F_`i' 
	rename Q190_`i' CL3_F_`i' 
	rename Q196_`i' CL4_F_`i' 
	rename Q202_`i' CL5_F_`i' 
	rename Q208_`i' CL6_F_`i' 
	rename Q214_`i' CL7_F_`i' 
	rename Q220_`i' CL8_F_`i' 
	rename Q226_`i' CL9_F_`i' 
	rename Q232_`i' CL10_F_`i' 
	rename Q238_`i' CL11_F_`i' 
	rename Q244_`i' CL12_F_`i' 
}

// Renaming: Control
rename Q11_1   CL1_C_LH
rename Q307_1 CL1_C_seeCV
rename Q13_PageSubmit CL1_C_time

rename  Q308_1  CL2_C_LH
rename Q319_1  CL2_C_seeCV
rename Q19_PageSubmit CL2_C_time

rename  Q309_1   CL3_C_LH
rename Q320_1 CL3_C_seeCV
rename Q25_PageSubmit CL3_C_time

rename  Q310_1   CL4_C_LH
rename Q321_1 CL4_C_seeCV
rename Q31_PageSubmit CL4_C_time

rename Q311_1    CL5_C_LH
rename Q322_1 CL5_C_seeCV
rename Q37_PageSubmit CL5_C_time

rename  Q312_1   CL6_C_LH
rename Q323_1 CL6_C_seeCV
rename Q43_PageSubmit CL6_C_time

rename  Q313_1   CL7_C_LH
rename Q324_1 CL7_C_seeCV
rename Q49_PageSubmit CL7_C_time

rename Q314_1   CL8_C_LH
rename Q325_1 CL8_C_seeCV
rename Q55_PageSubmit CL8_C_time

rename Q315_1   CL9_C_LH
rename Q326_1 CL9_C_seeCV
rename Q61_PageSubmit CL9_C_time

rename Q316_1   CL10_C_LH
rename Q327_1 CL10_C_seeCV
rename Q67_PageSubmit CL10_C_time

rename Q317_1   CL11_C_LH
rename Q328_1 CL11_C_seeCV
rename Q73_PageSubmit CL11_C_time

rename Q318_1   CL12_C_LH
rename Q329_1 CL12_C_seeCV
rename Q79_PageSubmit CL12_C_time

// Renaming: Partial
rename  Q330_1   CL1_P_LH
rename  Q269 CL1_P_writtenGPT
rename  Q331_1 CL1_P_seeCV
rename  Q92_PageSubmit CL1_P_time

rename  Q332_1    CL2_P_LH
rename  Q272 CL2_P_writtenGPT
rename  Q343_1 CL2_P_seeCV
rename  Q99_PageSubmit CL2_P_time

rename  Q333_1    CL3_P_LH
rename  Q305 CL3_P_writtenGPT
rename  Q344_1 CL3_P_seeCV
rename  Q106_PageSubmit CL3_P_time

rename   Q334_1    CL4_P_LH
rename  Q281 CL4_P_writtenGPT
rename  Q345_1 CL4_P_seeCV
rename  Q113_PageSubmit CL4_P_time

rename  Q335_1    CL5_P_LH
rename  Q278 CL5_P_writtenGPT
rename  Q346_1 CL5_P_seeCV
rename  Q120_PageSubmit CL5_P_time

rename  Q336_1    CL6_P_LH
rename  Q275 CL6_P_writtenGPT
rename  Q347_1 CL6_P_seeCV
rename  Q127_PageSubmit CL6_P_time

rename  Q337_1    CL7_P_LH
rename  Q293 CL7_P_writtenGPT
rename  Q348_1 CL7_P_seeCV
rename  Q134_PageSubmit CL7_P_time

rename  Q338_1    CL8_P_LH
rename  Q290 CL8_P_writtenGPT
rename  Q349_1 CL8_P_seeCV
rename  Q141_PageSubmit CL8_P_time

rename  Q339_1    CL9_P_LH
rename  Q287 CL9_P_writtenGPT
rename Q350_1 CL9_P_seeCV
rename Q148_PageSubmit CL9_P_time

rename  Q340_1    CL10_P_LH
rename  Q302 CL10_P_writtenGPT
rename  Q351_1 CL10_P_seeCV
rename  Q155_PageSubmit CL10_P_time

rename  Q341_1    CL11_P_LH
rename  QID299 CL11_P_writtenGPT
rename  Q352_1 CL11_P_seeCV
rename  Q162_PageSubmit CL11_P_time

rename  Q342_1    CL12_P_LH
rename  Q296 CL12_P_writtenGPT
rename  Q353_1 CL12_P_seeCV
rename  Q169_PageSubmit CL12_P_time

// Renaming: Full
rename  Q355_1   CL1_F_LH
rename Q367_1 CL1_F_seeCV
rename Q181_PageSubmit CL1_F_time

rename  Q356_1   CL2_F_LH
rename  Q368_1 CL2_F_seeCV
rename  Q187_PageSubmit CL2_F_time

rename  Q357_1   CL3_F_LH
rename  Q369_1 CL3_F_seeCV
rename  Q193_PageSubmit CL3_F_time

rename  Q358_1   CL4_F_LH
rename Q370_1 CL4_F_seeCV
rename  Q199_PageSubmit CL4_F_time

rename  Q359_1   CL5_F_LH
rename Q371_1 CL5_F_seeCV
rename Q205_PageSubmit CL5_F_time

rename  Q360_1   CL6_F_LH
rename  Q372_1 CL6_F_seeCV
rename  Q211_PageSubmit CL6_F_time

rename  Q361_1   CL7_F_LH
rename  Q373_1 CL7_F_seeCV
rename  Q217_PageSubmit CL7_F_time

rename  Q362_1   CL8_F_LH
rename  Q374_1 CL8_F_seeCV
rename  Q223_PageSubmit CL8_F_time

rename  Q363_1   CL9_F_LH
rename  Q375_1 CL9_F_seeCV
rename  Q229_PageSubmit CL9_F_time

rename  Q364_1   CL10_F_LH
rename  Q376_1 CL10_F_seeCV
rename  Q235_PageSubmit CL10_F_time

rename  Q365_1   CL11_F_LH
rename  Q377_1 CL11_F_seeCV
rename  Q241_PageSubmit CL11_F_time

rename  Q366_1   CL12_F_LH
rename  Q378_1 CL12_F_seeCV
rename  Q247_PageSubmit CL12_F_time

// Post-Experimental Questionnaire
	rename Q249_1 personalized_layout
	rename Q249_4 personalized_intro
	rename Q249_5 personalized_experience
	rename Q249_6 personalized_motivation
	rename Q249_7 personalized_conclusion
	
	rename Q251 perc_appl_usingLLM
	rename Q252_1 accept_useLLM 
	rename Q252_2 disclose_useLLM
	rename Q253 effect_vs_writingass
	
	rename Q255_1 conf_detectLLM
	rename Q256_1 feel_useLLM
	rename Q257_1 LLM_improvegrammar
	rename Q257_2 LLM_morepersonal


// Generate Treatment Status
gen Treatment=.
replace Treatment=0 if Control_descrip_time!="" 
replace Treatment=1 if PartInfo_descrip_time!=""
replace Treatment=2 if FullInfo_descrip_time!=""

label variable Treatment "0 = control; 1 = partial; 2 = full"

gen recruiter_id = _n
order recruiter_id Treatment, before( StartDate)

// destring variables
destring  Control_descrip_time CL1_C_1 CL1_C_2 CL1_C_3 CL1_C_4 CL1_C_5 CL1_C_6 CL1_C_LH CL1_C_seeCV CL1_C_time CL2_C_1 CL2_C_2 CL2_C_3 CL2_C_4 CL2_C_5 CL2_C_6 CL2_C_LH CL2_C_seeCV CL2_C_time CL3_C_1 CL3_C_2 CL3_C_3 CL3_C_4 CL3_C_5 CL3_C_6 CL3_C_LH CL3_C_seeCV CL3_C_time CL4_C_1 CL4_C_2 CL4_C_3 CL4_C_4 CL4_C_5 CL4_C_6 CL4_C_LH CL4_C_seeCV CL4_C_time CL5_C_1 CL5_C_2 CL5_C_3 CL5_C_4 CL5_C_5 CL5_C_6 CL5_C_LH CL5_C_seeCV CL5_C_time CL6_C_1 CL6_C_2 CL6_C_3 CL6_C_4 CL6_C_5 CL6_C_6 CL6_C_LH CL6_C_seeCV CL6_C_time CL7_C_1 CL7_C_2 CL7_C_3 CL7_C_4 CL7_C_5 CL7_C_6 CL7_C_LH CL7_C_seeCV CL7_C_time CL8_C_1 CL8_C_2 CL8_C_3 CL8_C_4 CL8_C_5 CL8_C_6 CL8_C_LH CL8_C_seeCV CL8_C_time CL9_C_1 CL9_C_2 CL9_C_3 CL9_C_4 CL9_C_5 CL9_C_6 CL9_C_LH CL9_C_seeCV CL9_C_time CL10_C_1 CL10_C_2 CL10_C_3 CL10_C_4 CL10_C_5 CL10_C_6 CL10_C_LH CL10_C_seeCV CL10_C_time CL11_C_1 CL11_C_2 CL11_C_3 CL11_C_4 CL11_C_5 CL11_C_6 CL11_C_LH CL11_C_seeCV CL11_C_time CL12_C_1 CL12_C_2 CL12_C_3 CL12_C_4 CL12_C_5 CL12_C_6 CL12_C_LH CL12_C_seeCV CL12_C_time PartInfo_descrip_time CL1_P_1 CL1_P_2 CL1_P_3 CL1_P_4 CL1_P_5 CL1_P_6 CL1_P_LH CL1_P_writtenGPT CL1_P_seeCV CL1_P_time CL2_P_1 CL2_P_2 CL2_P_3 CL2_P_4 CL2_P_5 CL2_P_6 CL2_P_LH CL2_P_writtenGPT CL2_P_seeCV CL2_P_time CL3_P_1 CL3_P_2 CL3_P_3 CL3_P_4 CL3_P_5 CL3_P_6 CL3_P_LH CL3_P_writtenGPT CL3_P_seeCV CL3_P_time CL4_P_1 CL4_P_2 CL4_P_3 CL4_P_4 CL4_P_5 CL4_P_6 CL4_P_LH CL4_P_writtenGPT CL4_P_seeCV CL4_P_time CL5_P_1 CL5_P_2 CL5_P_3 CL5_P_4 CL5_P_5 CL5_P_6 CL5_P_LH CL5_P_writtenGPT CL5_P_seeCV CL5_P_time CL6_P_1 CL6_P_2 CL6_P_3 CL6_P_4 CL6_P_5 CL6_P_6 CL6_P_LH CL6_P_writtenGPT CL6_P_seeCV CL6_P_time CL7_P_1 CL7_P_2 CL7_P_3 CL7_P_4 CL7_P_5 CL7_P_6 CL7_P_LH CL7_P_writtenGPT CL7_P_seeCV CL7_P_time CL8_P_1 CL8_P_2 CL8_P_3 CL8_P_4 CL8_P_5 CL8_P_6 CL8_P_LH CL8_P_writtenGPT CL8_P_seeCV CL8_P_time CL9_P_1 CL9_P_2 CL9_P_3 CL9_P_4 CL9_P_5 CL9_P_6 CL9_P_LH CL9_P_writtenGPT CL9_P_seeCV CL9_P_time CL10_P_1 CL10_P_2 CL10_P_3 CL10_P_4 CL10_P_5 CL10_P_6 CL10_P_LH CL10_P_writtenGPT CL10_P_seeCV CL10_P_time CL11_P_1 CL11_P_2 CL11_P_3 CL11_P_4 CL11_P_5 CL11_P_6 CL11_P_LH CL11_P_writtenGPT CL11_P_seeCV CL11_P_time CL12_P_1 CL12_P_2 CL12_P_3 CL12_P_4 CL12_P_5 CL12_P_6 CL12_P_LH CL12_P_writtenGPT CL12_P_seeCV CL12_P_time FullInfo_descrip_time CL1_F_1 CL1_F_2 CL1_F_3 CL1_F_4 CL1_F_5 CL1_F_6 CL1_F_LH CL1_F_seeCV CL1_F_time CL2_F_1 CL2_F_2 CL2_F_3 CL2_F_4 CL2_F_5 CL2_F_6 CL2_F_LH CL2_F_seeCV CL2_F_time CL3_F_1 CL3_F_2 CL3_F_3 CL3_F_4 CL3_F_5 CL3_F_6 CL3_F_LH CL3_F_seeCV CL3_F_time CL4_F_1 CL4_F_2 CL4_F_3 CL4_F_4 CL4_F_5 CL4_F_6 CL4_F_LH CL4_F_seeCV CL4_F_time CL5_F_1 CL5_F_2 CL5_F_3 CL5_F_4 CL5_F_5 CL5_F_6 CL5_F_LH CL5_F_seeCV CL5_F_time CL6_F_1 CL6_F_2 CL6_F_3 CL6_F_4 CL6_F_5 CL6_F_6 CL6_F_LH CL6_F_seeCV CL6_F_time CL7_F_1 CL7_F_2 CL7_F_3 CL7_F_4 CL7_F_5 CL7_F_6 CL7_F_LH CL7_F_seeCV CL7_F_time CL8_F_1 CL8_F_2 CL8_F_3 CL8_F_4 CL8_F_5 CL8_F_6 CL8_F_LH CL8_F_seeCV CL8_F_time CL9_F_1 CL9_F_2 CL9_F_3 CL9_F_4 CL9_F_5 CL9_F_6 CL9_F_LH CL9_F_seeCV CL9_F_time CL10_F_1 CL10_F_2 CL10_F_3 CL10_F_4 CL10_F_5 CL10_F_6 CL10_F_LH CL10_F_seeCV CL10_F_time CL11_F_1 CL11_F_2 CL11_F_3 CL11_F_4 CL11_F_5 CL11_F_6 CL11_F_LH CL11_F_seeCV CL11_F_time CL12_F_1 CL12_F_2 CL12_F_3 CL12_F_4 CL12_F_5 CL12_F_6 CL12_F_LH CL12_F_seeCV CL12_F_time personalized_layout personalized_intro personalized_experience personalized_motivation personalized_conclusion perc_appl_usingLLM accept_useLLM disclose_useLLM effect_vs_writingass conf_detectLLM feel_useLLM LLM_improvegrammar LLM_morepersonal, replace

// Combine across treatments into a single value per cover letter
forvalues i=1/12 {
	egen CL`i'_layout = rowmax(CL`i'_C_1 CL`i'_P_1 CL`i'_F_1)
	egen CL`i'_intro = rowmax(CL`i'_C_2 CL`i'_P_2 CL`i'_F_2)
	egen CL`i'_exp = rowmax(CL`i'_C_3 CL`i'_P_3 CL`i'_F_3)
	egen CL`i'_motiv = rowmax(CL`i'_C_4 CL`i'_P_4 CL`i'_F_4)
	egen CL`i'_closing = rowmax(CL`i'_C_5 CL`i'_P_5 CL`i'_F_5)
	egen CL`i'_total = rowmax(CL`i'_C_6 CL`i'_P_6 CL`i'_F_6)
	egen CL`i'_LH = rowmax(CL`i'_C_LH CL`i'_P_LH CL`i'_F_LH)
	egen CL`i'_CVimpor = rowmax(CL`i'_C_seeCV CL`i'_P_seeCV CL`i'_F_seeCV)
	egen CL`i'_time = rowmax(CL`i'_C_time CL`i'_P_time CL`i'_F_time)
	rename CL`i'_P_writtenGPT CL`i'_writtenGPT
}

	drop  CL1_F_1 CL1_F_2 CL1_F_3 CL1_F_4 CL1_F_5 CL1_F_6 CL1_F_LH CL1_F_seeCV CL1_F_time CL2_F_1 CL2_F_2 CL2_F_3 CL2_F_4 CL2_F_5 CL2_F_6 CL2_F_LH CL2_F_seeCV CL2_F_time CL3_F_1 CL3_F_2 CL3_F_3 CL3_F_4 CL3_F_5 CL3_F_6 CL3_F_LH CL3_F_seeCV CL3_F_time CL4_F_1 CL4_F_2 CL4_F_3 CL4_F_4 CL4_F_5 CL4_F_6 CL4_F_LH CL4_F_seeCV CL4_F_time CL5_F_1 CL5_F_2 CL5_F_3 CL5_F_4 CL5_F_5 CL5_F_6 CL5_F_LH CL5_F_seeCV CL5_F_time CL6_F_1 CL6_F_2 CL6_F_3 CL6_F_4 CL6_F_5 CL6_F_6 CL6_F_LH CL6_F_seeCV CL6_F_time CL7_F_1 CL7_F_2 CL7_F_3 CL7_F_4 CL7_F_5 CL7_F_6 CL7_F_LH CL7_F_seeCV CL7_F_time CL8_F_1 CL8_F_2 CL8_F_3 CL8_F_4 CL8_F_5 CL8_F_6 CL8_F_LH CL8_F_seeCV CL8_F_time CL9_F_1 CL9_F_2 CL9_F_3 CL9_F_4 CL9_F_5 CL9_F_6 CL9_F_LH CL9_F_seeCV CL9_F_time CL10_F_1 CL10_F_2 CL10_F_3 CL10_F_4 CL10_F_5 CL10_F_6 CL10_F_LH CL10_F_seeCV CL10_F_time CL11_F_1 CL11_F_2 CL11_F_3 CL11_F_4 CL11_F_5 CL11_F_6 CL11_F_LH CL11_F_seeCV CL11_F_time CL12_F_1 CL12_F_2 CL12_F_3 CL12_F_4 CL12_F_5 CL12_F_6 CL12_F_LH CL12_F_seeCV CL12_F_time
	drop  CL1_P_1 CL1_P_2 CL1_P_3 CL1_P_4 CL1_P_5 CL1_P_6 CL1_P_LH CL1_P_seeCV CL1_P_time CL2_P_1 CL2_P_2 CL2_P_3 CL2_P_4 CL2_P_5 CL2_P_6 CL2_P_LH CL2_P_seeCV CL2_P_time CL3_P_1 CL3_P_2 CL3_P_3 CL3_P_4 CL3_P_5 CL3_P_6 CL3_P_LH CL3_P_seeCV CL3_P_time CL4_P_1 CL4_P_2 CL4_P_3 CL4_P_4 CL4_P_5 CL4_P_6 CL4_P_LH CL4_P_seeCV CL4_P_time CL5_P_1 CL5_P_2 CL5_P_3 CL5_P_4 CL5_P_5 CL5_P_6 CL5_P_LH CL5_P_seeCV CL5_P_time CL6_P_1 CL6_P_2 CL6_P_3 CL6_P_4 CL6_P_5 CL6_P_6 CL6_P_LH CL6_P_seeCV CL6_P_time CL7_P_1 CL7_P_2 CL7_P_3 CL7_P_4 CL7_P_5 CL7_P_6 CL7_P_LH CL7_P_seeCV CL7_P_time CL8_P_1 CL8_P_2 CL8_P_3 CL8_P_4 CL8_P_5 CL8_P_6 CL8_P_LH CL8_P_seeCV CL8_P_time CL9_P_1 CL9_P_2 CL9_P_3 CL9_P_4 CL9_P_5 CL9_P_6 CL9_P_LH CL9_P_seeCV CL9_P_time CL10_P_1 CL10_P_2 CL10_P_3 CL10_P_4 CL10_P_5 CL10_P_6 CL10_P_LH CL10_P_seeCV CL10_P_time CL11_P_1 CL11_P_2 CL11_P_3 CL11_P_4 CL11_P_5 CL11_P_6 CL11_P_LH CL11_P_seeCV CL11_P_time CL12_P_1 CL12_P_2 CL12_P_3 CL12_P_4 CL12_P_5 CL12_P_6 CL12_P_LH CL12_P_seeCV CL12_P_time
	drop  CL1_C_1 CL1_C_2 CL1_C_3 CL1_C_4 CL1_C_5 CL1_C_6 CL1_C_LH CL1_C_seeCV CL1_C_time CL2_C_1 CL2_C_2 CL2_C_3 CL2_C_4 CL2_C_5 CL2_C_6 CL2_C_LH CL2_C_seeCV CL2_C_time CL3_C_1 CL3_C_2 CL3_C_3 CL3_C_4 CL3_C_5 CL3_C_6 CL3_C_LH CL3_C_seeCV CL3_C_time CL4_C_1 CL4_C_2 CL4_C_3 CL4_C_4 CL4_C_5 CL4_C_6 CL4_C_LH CL4_C_seeCV CL4_C_time CL5_C_1 CL5_C_2 CL5_C_3 CL5_C_4 CL5_C_5 CL5_C_6 CL5_C_LH CL5_C_seeCV CL5_C_time CL6_C_1 CL6_C_2 CL6_C_3 CL6_C_4 CL6_C_5 CL6_C_6 CL6_C_LH CL6_C_seeCV CL6_C_time CL7_C_1 CL7_C_2 CL7_C_3 CL7_C_4 CL7_C_5 CL7_C_6 CL7_C_LH CL7_C_seeCV CL7_C_time CL8_C_1 CL8_C_2 CL8_C_3 CL8_C_4 CL8_C_5 CL8_C_6 CL8_C_LH CL8_C_seeCV CL8_C_time CL9_C_1 CL9_C_2 CL9_C_3 CL9_C_4 CL9_C_5 CL9_C_6 CL9_C_LH CL9_C_seeCV CL9_C_time CL10_C_1 CL10_C_2 CL10_C_3 CL10_C_4 CL10_C_5 CL10_C_6 CL10_C_LH CL10_C_seeCV CL10_C_time CL11_C_1 CL11_C_2 CL11_C_3 CL11_C_4 CL11_C_5 CL11_C_6 CL11_C_LH CL11_C_seeCV CL11_C_time CL12_C_1 CL12_C_2 CL12_C_3 CL12_C_4 CL12_C_5 CL12_C_6 CL12_C_LH CL12_C_seeCV CL12_C_time

save "${data}\Experiment_2\01_cleaned_dataset.dta", replace
// This dataset can be used for regressions on the questions at the end of the survey

clear all

import delimited "${data}\Experiment_2\0_Raw_data\demographics_11_11.csv"
drop submissionid status customstudytncsacceptedat startedat completedat reviewedat archivedat timetaken completioncode participantid
rename v1 unique_ID
drop if unique_ID==.
save "${data}\Experiment_2\03_demographic_cleaned.dta", replace

clear all
use "${data}\Experiment_2\01_cleaned_dataset.dta", replace

merge 1:1 unique_ID using "${data}\Experiment_2\03_demographic_cleaned.dta"

drop _merge

drop unique_ID StartDate EndDate ResponseId

gen Female=0
replace Female=1 if sex=="Female"

replace age ="" if age=="DATA_EXPIRED"
destring age, replace
egen mean_age = mean(age)
gen age_dummy=0
replace age_dummy=1 if age==.
replace age = mean_age if age==.
drop mean_age

gen full_time_empl=0
replace full_time_empl =1 if employmentstatus=="Full-Time" 

gen full_part_time=0
replace full_part_time =1 if employmentstatus=="Full-Time" | employmentstatus=="Part-Time"

gen student =0
replace student =1 if studentstatus=="Yes" 
 
//Summary Statistics of Sample of Recruiters
tabstat age Female totalapprovals student full_time_empl full_part_time

save "${data}\Experiment_2\02_merged_dataset.dta", replace

// Reshaping dataset for fixed effect regressions
clear all

use "${data}\Experiment_2\02_merged_dataset.dta"

forvalues i=1/12 {
	rename CL`i'_layout layout_CL`i'
	rename CL`i'_intro intro_CL`i'
	rename CL`i'_exp 	exp_CL`i'
	rename CL`i'_motiv 	motiv_CL`i'
	rename CL`i'_closing closing_CL`i'
	rename CL`i'_total	total_CL`i'
	rename CL`i'_LH  LH_CL`i'
	rename CL`i'_CVimpor CVimpor_CL`i'
	rename CL`i'_time time_CL`i'
	rename CL`i'_writtenGPT writtenGPT_CL`i'
}

reshape long layout_CL intro_CL exp_CL motiv_CL closing_CL total_CL LH_CL CVimpor_CL time_CL writtenGPT_CL, i(recruiter_id) j(CoverLetter)

// drop time-invariant variables
drop Durationinseconds Control_descrip_time PartInfo_descrip_time writtenGPT_CL FullInfo_descrip_time personalized_layout personalized_intro personalized_experience personalized_motivation personalized_conclusion perc_appl_usingLLM accept_useLLM disclose_useLLM effect_vs_writingass conf_detectLLM feel_useLLM LLM_improvegrammar LLM_morepersonal totalapprovals functioninorganization fluentlanguages ethnicitysimplified countryofbirth countryofresidence nationality language studentstatus employmentstatus

// drop cover letter observations that were not evaluated
drop if time_CL==.

rename LH_CL LH_interview
rename CVimpor_CL CVimpor
rename time_CL time

gen Partial =0
replace Partial=1 if Treatment==1

gen Full =0
replace Full=1 if Treatment==2

gen PartialvFull =.
replace PartialvFull =0 if Partial==1
replace PartialvFull =1 if Full==1

save "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta", replace

*** Setting up dataset for OLS comparison / comparing of means
clear all
use "${data}\Experiment_2\02_merged_dataset.dta"

gen Partial =0
replace Partial=1 if Treatment==1

gen Full =0
replace Full=1 if Treatment==2

gen PartialvFull =.
replace PartialvFull =0 if Partial==1
replace PartialvFull =1 if Full==1

drop  CL1_layout CL1_intro CL1_exp CL1_motiv CL1_closing CL1_total CL1_LH CL1_CVimpor CL1_time CL2_layout CL2_intro CL2_exp CL2_motiv CL2_closing CL2_total CL2_LH CL2_CVimpor CL2_time CL3_layout CL3_intro CL3_exp CL3_motiv CL3_closing CL3_total CL3_LH CL3_CVimpor CL3_time CL4_layout CL4_intro CL4_exp CL4_motiv CL4_closing CL4_total CL4_LH CL4_CVimpor CL4_time CL5_layout CL5_intro CL5_exp CL5_motiv CL5_closing CL5_total CL5_LH CL5_CVimpor CL5_time CL6_layout CL6_intro CL6_exp CL6_motiv CL6_closing CL6_total CL6_LH CL6_CVimpor CL6_time CL7_layout CL7_intro CL7_exp CL7_motiv CL7_closing CL7_total CL7_LH CL7_CVimpor CL7_time CL8_layout CL8_intro CL8_exp CL8_motiv CL8_closing CL8_total CL8_LH CL8_CVimpor CL8_time CL9_layout CL9_intro CL9_exp CL9_motiv CL9_closing CL9_total CL9_LH CL9_CVimpor CL9_time CL10_layout CL10_intro CL10_exp CL10_motiv CL10_closing CL10_total CL10_LH CL10_CVimpor CL10_time CL11_layout CL11_intro CL11_exp CL11_motiv CL11_closing CL11_total CL11_LH CL11_CVimpor CL11_time CL12_layout CL12_intro CL12_exp CL12_motiv CL12_closing CL12_total CL12_LH CL12_CVimpor CL12_time totalapprovals functioninorganization fluentlanguages ethnicitysimplified countryofbirth countryofresidence nationality language studentstatus employmentstatus

save "${data}\Experiment_2\1_Final_data\05_ols_dataset.dta", replace

erase "${data}\Experiment_2\01_cleaned_dataset.dta"
erase "${data}\Experiment_2\02_merged_dataset.dta"
erase "${data}\Experiment_2\03_demographic_cleaned.dta"

clear all
use "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta"

*** Assigning 'written with ChatGPT' to cover letters that were written with / without chatgpt
gen CL_written_GPT =0
replace CL_written_GPT =1 if CoverLetter ==3 | CoverLetter ==5 | CoverLetter ==7 | CoverLetter ==8 | CoverLetter ==10 | CoverLetter ==12 

local CL_reg_vars total_CL layout_CL intro_CL exp_CL motiv_CL closing_CL 

foreach var of local CL_reg_vars {
	summarize `var' if Treatment == 0
    local mean_`var' = r(mean)
    local sd_`var' = r(sd)
   
    gen `var'_std = (`var' - `mean_`var'' ) / `sd_`var''
}

gen highchance = 0 
replace highchance = 1 if LH_interview > 3

gen part_clGPT = Partial * CL_written_GPT
gen full_clGPT = Full * CL_written_GPT

gen Part_CL =.
replace Part_CL=0 if Partial==1
replace Part_CL=1 if part_clGPT==1

gen Full_CL =.
replace Full_CL=0 if Full==1
replace Full_CL=1 if full_clGPT==1

gen gpt_part_v_full =.
replace gpt_part_v_full=0 if part_clGPT==1
replace gpt_part_v_full=1 if full_clGPT==1

gen CL_low_tercile =0
replace CL_low_tercile =1 if CoverLetter ==1 | CoverLetter ==6 | CoverLetter ==8 | CoverLetter ==7

gen CL_med_tercile =0 
replace CL_med_tercile =1 if CoverLetter ==9 | CoverLetter ==11 | CoverLetter ==5 | CoverLetter ==10

gen CL_high_tercile =0
replace CL_high_tercile =1 if CoverLetter ==4 | CoverLetter ==2 | CoverLetter ==3 | CoverLetter ==12

save "${data}\Experiment_2\1_Final_data\04_fixedeffects_dataset.dta", replace