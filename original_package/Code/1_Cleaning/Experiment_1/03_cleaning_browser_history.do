********** Analysis of Browser History
clear all

// import excel XXX, sheet("Sheet1") firstrow // Unable to share browser history data due to GDPR regulations

//Dropping browser history where they were on the experimental page, or looking at the job description
drop if transition=="generated"
drop if title== "CentERlab | Tilburg University"
drop if transition =="form_submit"
drop if title =="Online Survey Software | Qualtrics Survey Solutions"
drop if title =="Rabobank___Vacancy_Global_Traineeship_v2.pdf"
drop if title =="PwC_Edge_deals_traineeship_vacature_v2.pdf"
drop if title =="PowerPoint Presentation"
drop if title =="Aegon_Job_Description_v2.pdf"


// Getting rid of duplicate observations
sort SheetName url
by SheetName: gen dup = url == url[_n-1]
drop if dup
drop dup

// Looking at timing, if too short, deleted
sort SheetName time

by SheetName: gen new_var = _n

gen time_numeric = clock(time, "hms")

sort SheetName new_var

by SheetName, sort: gen base_time = time_numeric if new_var == 1

by SheetName: replace base_time = base_time[1]

gen time_2 = time_numeric - base_time

format time_2 %tcHH:MM:SS

by SheetName (time_2), sort: gen time_3 = time_2[_n+1] - time_2
format time_3 %tcHH:MM:SS

// 50% of searches are less than 5 seconds
// drop if time_3==0
drop if time_3==1000 // 1 second
// drop if time_3<=5000 // 1 second

// deleting additional websites (e.g., qualtrics, and re-directing pausing pages on qualtrics)
gen qualtrics = (strpos(url, "qualtrics") > 0)
drop if qualtrics ==1
drop qualtrics

gen settings = (strpos(title, "Je instellingen checken") > 0)
drop if settings ==1
drop settings

gen redirecting = (strpos(title, "Redirecting") > 0)
drop if redirecting ==1
drop redirecting

// Categorizing webpages
gen google = (strpos(url, "google") > 0 | strpos(lower(title), "google") > 0)
gen openAI = (strpos(lower(title), "chatgpt") > 0 | strpos(lower(title), "openai") > 0 | strpos(lower(url), "chatgpt") > 0 | strpos(lower(url), "openai") > 0) 
gen BlockedSite = (strpos(title, "Site is blocked") > 0)

gen pwc = (strpos(lower(title), "pwc") > 0 | strpos(lower(title), "pricewaterhousecooper") > 0 | strpos(lower(url), "www.pwc.") > 0 | strpos(lower(url), "pricewaterhousecooper") > 0 | strpos(lower(title), "edge") > 0 )

gen philips = (strpos(lower(title), "philips") > 0 | strpos(lower(title), "phillips") > 0 | strpos(lower(title), "phillip") > 0 | strpos(lower(title), "philip") > 0 | strpos(lower(url), "philips") > 0 | strpos(lower(url), "philip") > 0 | strpos(lower(url), "phillip") > 0 | strpos(lower(url), "phillips") > 0)

gen aegon = (strpos(lower(title), "aegon") > 0 | strpos(lower(url), "aegon") > 0)

gen rabobank = (strpos(lower(title), "rabobank") > 0 | strpos(lower(title), "rabo bank") > 0 | strpos(lower(title), "rabo") > 0 | strpos(lower(url), "rabobank") > 0 | strpos(lower(url), "rabo bank") > 0 | strpos(lower(url), "rabo") > 0 )

gen ziggo = (strpos(lower(title), "ziggo") > 0 | strpos(lower(title), "vodafone") > 0 | strpos(lower(title), "vodafoneziggo") > 0 | strpos(lower(url), "ziggo") > 0 | strpos(lower(url), "vodafone") > 0 | strpos(lower(url), "vodafoneziggo") > 0)

egen firm_searched = rowtotal(pwc philips aegon rabobank ziggo)
drop if firm_searched >1

gen CL_google = (strpos(lower(title), "cover letter") > 0 & strpos(lower(url), "google") > 0 | strpos(lower(title), "coverletter") > 0 & strpos(lower(url), "google") > 0 | strpos(lower(title), "covet letter") > 0 & strpos(lower(url), "google") > 0 | strpos(lower(title), "voorbeeldbrieven") > 0 & strpos(lower(url), "google") > 0 | strpos(lower(title), "application letter") > 0 & strpos(lower(url), "google") > 0 ) 

gen CL = (strpos(lower(title), "cover letter") > 0 | strpos(lower(title), "coverletter") > 0 | strpos(lower(title), "covet letter") > 0 | strpos(lower(title), "voorbeeldbrieven") > 0 | strpos(lower(title), "application letter") > 0 ) 

gen grammar = (strpos(lower(title), "grammar") > 0 | strpos(lower(title), "grammer") > 0 | strpos(lower(title), "typo") > 0 | strpos(lower(title), "spelling") > 0 | strpos(lower(title), "thesauras") > 0 | strpos(lower(title), "definition") > 0 | strpos(lower(title), "synonym") > 0 | strpos(lower(title), "synoniemen") > 0 | strpos(lower(title), "synonims") > 0 | strpos(lower(title), "dictionary") > 0 | strpos(lower(title), "meaning") > 0 | strpos(lower(title), "betekenis") > 0 | strpos(lower(title), "another word") > 0 | strpos(lower(title), "quillbot") > 0 | strpos(lower(url), "quillbot") > 0 | strpos(lower(title), "grammarly") > 0 | strpos(lower(url), "grammarly") > 0 )

replace grammar =0 if title=="Soft skills 101: definition + 50 examples | Handshake"


gen translation = (strpos(lower(title), "translate") > 0 | strpos(lower(title), "translation") > 0 | strpos(lower(title), "in het engels") > 0 | strpos(lower(title), "engels") > 0 | strpos(lower(title), "deepl") > 0 | strpos(lower(title), "ingles") > 0 | strpos(lower(title), "ander woord") > 0 | strpos(lower(url), "deepl") > 0 | strpos(lower(url), "translate") > 0  )

replace translation=0 if title=="Microsoft Outlook (formerly Hotmail): Free email and calendar | Microsoft 365"
replace translation=0 if title=="Before you continue"


gen ai_tools = (strpos(lower(title), "harpa") > 0 | strpos(lower(title), "poe") > 0 | strpos(lower(title), "quillbot") > 0 | strpos(lower(title), " ai ") > 0 | strpos(lower(title), "bing ai") > 0 | strpos(lower(title), "gemini") > 0 | strpos(lower(title), "bard") > 0 | strpos(lower(title), "claude") > 0 | strpos(lower(url), "harpa") > 0 | strpos(lower(url), "poe") > 0 | strpos(lower(url), "quillbot") > 0 | strpos(lower(url), " ai ") > 0 | strpos(lower(url), "bing ai") > 0 | strpos(lower(url), "gemini") > 0 | strpos(lower(url), "bard") > 0 | strpos(lower(url), "claude") > 0 )

replace ai_tools =0 if title=="IB maths AI - Google Zoeken"
replace ai_tools =0 if title=="Ultimate comparison Between IB Math AA Vs Math AI - IB Pros"

gen LinkedIn = (strpos(lower(title), "linkedin") > 0 |  strpos(lower(url), "linkedin") > 0 )

// dropping cases where timing exceeded 50 minutes (indicating inactivity)
drop if title[_n] == title[_n+1] & time_3<=3000

// dropping the final page
drop new_var time_numeric base_time time_2 time_3

sort SheetName time

by SheetName: gen new_var = _n

gen time_numeric = clock(time, "hms")

sort SheetName new_var

by SheetName, sort: gen base_time = time_numeric if new_var == 1

by SheetName: replace base_time = base_time[1]

gen time_2 = time_numeric - base_time

format time_2 %tcHH:MM:SS

by SheetName (time_2), sort: gen time_3 = time_2[_n+1] - time_2
format time_3 %tcHH:MM:SS

drop new_var time_numeric base_time time_2

gen missing_time_3 = missing(time_3)
bysort SheetName: egen mean_time_3 = mean(time_3)
format mean_time_3 %tcHH:MM:SS
replace time_3 = mean_time_3 if missing_time_3==1
drop missing_time_3 mean_time_3

drop if time_3 ==.

// save data
save "${data}\Experiment_1\3_Final\Browser_history.dta", replace