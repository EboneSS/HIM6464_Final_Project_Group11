# Evidence-Based Quality Improvement Analytics Project
  HIM 6464C: Epidemiology, Analytics, and Quality Management
  Team: Group 11: Miralda Dorcelus, Justin Irizarry, Ebone Smith

# Project Overview
Our team, Group 11, acted as a health informatics consulting group for a regional healthcare system that serves urban and rural patients through eight primary care clinics. Leadership identified breast cancer screening as a priority because performance is below organizational targets and varies across patient populations. Another concern is the reliability of EHR quality measures. A Harvard case study describes an automated EHR reporting error that contributed to a delayed breast cancer diagnosis. This project examines whether potential EHR data quality issues differ by clinic rurality and gives practical recommendations to the Chief Quality Officer and Quality Improvement Committee.

# Research Question
Are potential EHR data quality issues more likely to occur among patients attending clinics that serve higher proportions of rural patients?

# Repository Contents

Start with the [integrated SAS ODS HTML notebook](Output/Final_Project.html). Download the repository with its folders intact and open the HTML locally to see the graphs.

- [Data and data dictionary](Data/)
- [SAS program](SAS/Final_Project.sas)
- [SAS log](Logs/Final_Project.log)
- [Analysis summary and reproduction steps](Output/SAS_Analysis_Summary.md)
- [Part 3: EHR data validity](Reports/EHR_Data_Validity.md)
- [Part 4: Executive recommendation](Reports/Executive_Recommendation.md)
- [Part 5: AI evaluation](Reports/AI_Evaluation.md)
- [Original Claude transcript and first draft](Reports/Executive%20Recommendation%20AI%20Transcript.pdf)
- [AI-assisted revision note](Reports/AI_Revision_Note.md)
- [Original report drafts (archive, not final)](Reports/Archive/)

The final HTML report and SAS log reflect the successful December 8, 2026 rerun of the revised program. Both models converged and the statistical results match the original analysis. Keep the graph files referenced in the HTML in the Output folder; the two additional odds-ratio graph files (ORPlot.png and ORPlot1.png) must also be uploaded for the full report to display.

# Data
The data set contains 500 patients ranging from ages 40 to 74 across eight primary care clinics. The variables cover demographics, insurance, rural or urban residence, wellness visits, no-show history, screening status, outside imaging and health information exchange connectivity, follow-up, and a flag for potential EHR data quality issues. The data dictionary located in the data folder lists the definitions of these.

Note: No_Show_History is stored as a numeric variable in the data set even though the data dictionary lists it as a character.

# Key Findings
- Of 500 patients, 34.0% were rural, 76.4% were up to date with screening, and 11.0% (55 patients) had a potential EHR data quality issue.
- Data quality issue rates ranged from 6.6% (Clinic D) to 15.2% (Clinic F), and the rural share of patients ranged from 26.3% to 40.6% across clinics.
- Crude model: OR 1.058 per 10-percentage-point increase in clinic rural proportion (95% CI 0.630-1.775, p = 0.832).
- Adjusted model: OR 1.083 (95% CI 0.641-1.830, p = 0.766).
- We found no statistically significant association between clinic rurality and potential EHR data quality issues. The highest issue rates were in Clinics F, H, and B, none of which had the highest rural share. Potential concerns were observed in all eight clinics. The results support considering system-wide validation, but do not establish equivalent data quality or rule out rural disparities.

# Limitations
- Imaging completed outside of the health system may be missing from the EHR, which can impact screening and follow-up measures.
- The analysis only included eight clinics.
- The regression models did not account for potential clustering of patients within clinics.

# Use of Generative AI
Generative AI was used to assist with drafting the executive recommendation. The original Claude transcript and evaluation are retained in Reports, and ChatGPT assisted with later revisions to the notebook and group reports. See the revised AI evaluation and revision note below.

# Team Contributions
- Miralda Dorcelus: Research and EHR data validity, evidence summary, review of rural barriers and EHR case, discussion of missing or unreliable data
- Justin Irizarry: SAS analysis and results, data preparation and summaries, tables and graphs
- Ebone Smith: Recommendations and project assembly, interventions, informatics recommendations

# References

Sprague BL, Ahern TP, Herschorn SD, Sowden M, Weaver DL, Wood ME. Identifying key barriers to effective breast cancer control in rural settings. Prev Med. 2021;152(Pt 2):106741. https://doi.org/10.1016/j.ypmed.2021.106741

CRICO. Delayed Breast Cancer Diagnosis due to Automated EHR Report Error. 2025. https://rmfcd2-prod.rmf.harvard.edu/Risk-Prevention-and-Education/Case-Study-Catalog-Page/Case-Study/2025/Delayed-Breast-Cancer-Diagnosis-due-to-Automated-EHR-Report-Error

Community Preventive Services Task Force. Breast Cancer Screening: Client Reminders. The Community Guide. https://thecommunityguide.cdc.gov/findings/cancer-screening-client-reminders-breast-cancer.html

Community Preventive Services Task Force. Breast Cancer Screening: Provider Reminders. The Community Guide. https://thecommunityguide.cdc.gov/findings/cancer-screening-provider-reminder-and-recall-systems-breast-cancer.html
