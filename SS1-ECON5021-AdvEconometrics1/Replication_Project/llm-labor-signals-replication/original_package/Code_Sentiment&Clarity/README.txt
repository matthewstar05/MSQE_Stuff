================================================================================
  README — Code_Sentiment&Clarity
  Replication Package for:
  "Labor Market Signals: The Role of Large Language Models"
  Abbas Nejad, Musillo, Wicker, and Zaccaria
================================================================================

OVERVIEW
--------
This folder contains the Python and R scripts used for:
  (1) Cleaning and analyzing ChatGPT conversation transcripts (Appendix D)
  (2) Using ChatGPT as an automated recruiter (Table A6)
  (3) Computing readability and grammatical error scores (Table 2, Tables A17)
  (4) Producing Figures 2, A3, A4, A5, A6, A13, and A14

These scripts complement the main Stata analysis code found in Code/2_Analysis/.


EXECUTION ORDER
---------------
The scripts should be run in the following order:

  Conversation Analysis Pipeline:
    01_Conversation_Cleaning.py  -->  02_Conversation_Content_Analysis.py  -->  03_Conversation_Figures.R

  GPT Evaluator (standalone):
    04_GPT_Evaluator.py

  Clarity Analysis (independent of each other):
    05_Readability_Scores.R
    06_Error_Analysis.R


SCRIPT DESCRIPTIONS
-------------------

01_Conversation_Cleaning.py
  Language:      Python
  Description:   Cleans raw ChatGPT conversation transcripts exported from the
                 experiment. Extracts key metrics such as the number of user
                 messages per conversation, prompt lengths, and conversation
                 structure.
  Input:         convos_raw.xlsx
  Output:        convos_clean.xlsx
  Dependencies:  pandas, openpyxl
  Paper ref:     Appendix D (pp. 75-77), data preparation step


02_Conversation_Content_Analysis.py
  Language:      Python
  Description:   Uses the OpenAI API (model: gpt-4o-mini) to classify each user
                 message in the cleaned conversations. Messages are categorized
                 by cover letter section (layout, introduction, experience,
                 motivation, conclusion, generic) and by meta-category (company
                 research, general strategy, formatting, revision requests).
                 Implements majority-vote classification across multiple API
                 calls for robustness.
  Input:         convos_clean.xlsx
  Output:        conversations_analyzed_final.xlsx
  Dependencies:  pandas, openai, openpyxl
  API required:  OpenAI API key (set as environment variable OPENAI_API_KEY)
  Paper ref:     Appendix D (pp. 75-77), classification methodology


03_Conversation_Figures.R
  Language:      R
  Description:   Generates visualizations of ChatGPT conversation patterns,
                 including the distribution of user messages across cover letter
                 sections, meta-category engagement, and overall conversation
                 length.
  Input:         conversations_analyzed_final.xlsx
  Output:        - section_distribution.pdf        --> Figure 2
                 - meta_category_engagement.pdf     --> Figure A13
                 - engagement.pdf                   --> Figure A14
  Dependencies:  ggplot2, readxl, dplyr, tidyr, viridis, gridExtra
  Paper ref:     Figure 2 (p. 13): "ChatGPT Prompts: Distribution of messages
                   across cover letter sections"
                 Figure A13 (p. 78): "Meta-Category Engagement"
                 Figure A14 (p. 79): "Distribution of User Messages per
                   Conversation"


04_GPT_Evaluator.py
  Language:      Python
  Description:   Uses the OpenAI API to have ChatGPT evaluate cover letters and
                 CVs using the same rubric and job descriptions as the human
                 recruiters in Experiment 2. For each of the five firms (Aegon,
                 Philips, PwC, Ziggo, Rabobank), the script provides the full
                 job description and asks GPT to rate the cover letter on a
                 1-10 scale across multiple dimensions (overall quality, layout,
                 relevance, motivation, language).
  Input:         CL_Sentiment.xlsx
  Output:        CL_Sentiment_analyzed.xlsx
  Dependencies:  pandas, openai, openpyxl
  API required:  OpenAI API key (set as environment variable OPENAI_API_KEY)
  Paper ref:     Table A6 (p. 43): "ChatGPT as the Recruiter"


05_Readability_Scores.R
  Language:      R
  Description:   Computes Flesch Reading Ease and Flesch-Kincaid Grade Level
                 scores for each cover letter. Merges scores with treatment
                 assignment data. Performs t-tests and computes Cohen's d
                 effect sizes for treatment vs. control comparisons. Generates
                 density plots and boxplots of readability distributions.
  Input:         FinalData_forAnalysis.dta (from Data/Final/)
  Output:        - readability_density_plots.pdf              --> Figure A5
                 - readability_boxplot_flesch_ease.pdf         --> Figure A6 (left)
                 - readability_boxplot_flesch_kincaid.pdf      --> Figure A6 (right)
                 - Readability scores merged into analysis dataset
  Dependencies:  quanteda, quanteda.textstats, haven, ggplot2, dplyr, effsize
  Paper ref:     Figure A5 (p. 54): "Distribution of Readability Scores by
                   Treatment"
                 Figure A6 (p. 53): "Readability Metrics by Treatment Group"
                 Table 2 (p. 11), columns 3-4: readability regressions use
                   scores computed by this script


06_Error_Analysis.R
  Language:      R
  Description:   Sends each cover letter to the LanguageTool API to detect
                 grammatical, spelling, punctuation, and style errors.
                 Categorizes errors by type (capitalization, typo, grammar,
                 punctuation, typography, style, etc.). Computes error rates
                 (errors per word) and total error counts. Generates density
                 plots and boxplots of error distributions by treatment group.
  Input:         FinalData_forAnalysis.dta (from Data/Final/)
  Output:        - errors_rate_distribution.pdf               --> Figure A3
                 - errors_rate_by_treatment.pdf                --> Figure A4 (left)
                 - errors_total_by_treatment.pdf               --> Figure A4 (right)
                 - errors_types_by_treatment.pdf
                 - Error scores merged into analysis dataset
  Dependencies:  httr, jsonlite, haven, ggplot2, dplyr
  API required:  LanguageTool API (public endpoint, no key needed)
  Paper ref:     Figure A3 (p. 52): "Distribution of Error Rates by Treatment"
                 Figure A4 (p. 52): "Technical Writing Quality by Treatment Group"
                 Table 2 (p. 11), columns 1-2: error regressions use scores
                   computed by this script
                 Table A17 (p. 53): "Effect of ChatGPT on Technical Writing
                   Errors"


SOFTWARE REQUIREMENTS
---------------------
  Python 3.8+
    - pandas
    - openai
    - openpyxl

  R 4.0+
    - ggplot2
    - readxl
    - haven
    - dplyr
    - tidyr
    - viridis
    - gridExtra
    - quanteda
    - quanteda.textstats
    - effsize
    - httr
    - jsonlite

  External APIs:
    - OpenAI API (scripts 02 and 04): requires an API key
    - LanguageTool API (script 06): uses the public endpoint, no key required

================================================================================
