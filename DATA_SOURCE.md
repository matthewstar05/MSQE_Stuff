# Data source

**Replication package:** Abbas Nejad, Kian; Musillo, Giuseppe; Wicker, Till; Zaccaria, Niccolò. 2026. "Replication Data for: Labor Market Signals: The Role of Large Language Models." Harvard Dataverse, V1. https://doi.org/10.7910/DVN/LPIREO

- Released: 2026-10-27. License: **CC0 1.0** (public domain dedication).
- File: `ChatGPT_ReplicationPackage.zip` (Dataverse file id 13467659, 2,809,258 bytes).
- Downloaded for this repository on **2026-11-18** from `https://dataverse.harvard.edu/api/access/datafile/13467659`.
- Zip SHA-256: `9cadf38643d80128839847cf0ebb57f47e922828173fd748d9f4e25f857772d0`.

## What is in `original_package/`

The zip's top folder (`ChatGPT_ReplicationPackage copia/`) was extracted unchanged into `original_package/`, except for these files, which were left out:

| Left out | Why |
| --- | --- |
| `Code_Sentiment&Clarity/openai_key.txt` | API-key file for the authors' GPT evaluator script. Credentials never go into this repository, even placeholders. |
| `Code_Sentiment&Clarity/.Rhistory` | Authors' R console history; not part of the replication. |
| `.DS_Store`, `__MACOSX/` | macOS metadata. |

`original_package_SHA256.txt` lists the checksum of every file kept, so anyone can verify that nothing else was changed.

## Files the R replication reads

| File | Rows | Use |
| --- | --- | --- |
| `Data/Experiment_1/1_Raw/evaluations.dta` | 274 | Recruiter scores of each applicant's cover letter and CV (2 recruiters per applicant). |
| `Data/Experiment_1/1_Raw/personal_info_dataset.dta` | 237 | Registered applicants' demographics and treatment assignment (no-shows are dropped in the merge). |
| `Data/Experiment_1/2_Final/FinalData_forAnalysis.dta` | 274 | The authors' cleaned analysis file. Used only to check the R rebuild, not as an input to the tables. |
| `Output/1_Main_Paper/Table1.tex`, `Output/2_Appendix/TableA1.xlsx` | | The authors' own table output, parsed as the comparison targets. |

## Data not available

According to the authors' ReadMe, the cover-letter texts and the applicants' browser histories are withheld under IRB and GDPR restrictions. Their numerical derivatives (readability, error rates, ChatGPT prompt counts, browser-history flags) are included. Table 1 and Table A1 do not depend on the withheld data.
