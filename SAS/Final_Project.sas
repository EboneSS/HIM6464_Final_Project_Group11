/*************************************************************************/
/* HIM 6464C Final Project                                               */
/* Evidence-Based Quality Improvement Analytics Project                  */
/*************************************************************************/

/* Names: Justin Irizarry, Miralda Dorcelus, Ebone Smith */
/* Group #: 11 */
/* GitHub URL: https://github.com/EboneSS/HIM6464_Final_Project_Group11 */
/* Research Question: Association between clinic rural patient proportion and potential EHR data quality issues */

/*************************************************************************/
/* LIBNAME STATEMENT                                                     */
/*************************************************************************/

/* Set these to existing folders accessible from your SAS session. */
/* The data folder must contain bc.sas7bdat. */
%let data_dir=\\Client\C$\Him 6217;
%let output_dir=\\Client\C$\Him 6217;
libname final "&data_dir";

/*************************************************************************/
/* ODS HTML SETUP                                                        */
/*************************************************************************/

/* Relative image references allow the HTML and PNGs to travel together. */
ods html path="&output_dir" (url=none)
    gpath="&output_dir" (url=none)
    file="Final_Project.html"
    style=htmlblue;
ods graphics on;

ods escapechar='^';

title;
footnote;

/*************************************************************************/
/* PART 1: RESEARCH QUESTION                                             */
/*************************************************************************/

ods text = "^{style [fontweight=bold fontsize=14pt] HIM 6464C Final Project - Group 11}";
ods text = "Justin Irizarry, Miralda Dorcelus, Ebone Smith";
ods text = "^{style [fontweight=bold fontsize=14pt] Research Question}";

ods text = "Are potential EHR data quality issues more likely to occur among patients attending clinics that serve higher proportions of rural patients?";

ods text = "^{style [fontweight=bold] Null Hypothesis}";

ods text = "There is no association between clinic rural patient proportion and potential EHR data quality issues.";

ods text = "^{style [fontweight=bold] Alternative Hypothesis}";

ods text = "Patients attending clinics serving higher proportions of rural patients have greater odds of potential EHR data quality issues.";

ods text = "^{style [fontweight=bold fontsize=14pt] Methods}";

ods text = "A cross-sectional analysis of 500 patient records across eight primary care clinics was conducted using SAS 9.4. The dependent variable was the presence of a potential EHR data quality issue. The primary predictor was the proportion of rural patients served by each clinic, scaled in 10-percentage-point increments. Descriptive statistics and crude and adjusted logistic regression models were used to evaluate the association. The adjusted model controlled for age, insurance type, and annual wellness visit completion. Statistical significance was evaluated at the 0.05 level.";

/*************************************************************************/
/* PART 2: ANALYSIS	                                                     */
/*************************************************************************/

/* Create formats */

proc format;
    value yesno_fmt
    0 = "No"
    1 = "Yes" ;

    value rural_fmt
    0 = "Urban"
    1 = "Rural";
run;

/* Recode variables for statistical analysis */

data work.bc_analysis;
    set final.bc;

    if Rural_Urban = "Rural" then Rural_Flag = 1;
    else if Rural_Urban = "Urban" then Rural_Flag = 0;
    else Rural_Flag = .;

    if Potential_Data_Quality_Issue = "Yes" then Quality_Issue = 1;
    else if Potential_Data_Quality_Issue = "No" then Quality_Issue = 0;
    else Quality_Issue = .;

    label Rural_Flag = "Patient Rural Residence"
    Quality_Issue = "Potential EHR Data Quality Issue";

    format Rural_Flag rural_fmt.
    Quality_Issue yesno_fmt.;
run;

/* Calculate rural patient proportion for each clinic */

proc sql;
    create table work.clinic_summary as
    select Clinic_ID,
    count(*) as Total_Patients,
    sum(Rural_Flag) as Rural_Patients,
    mean(Rural_Flag) as Rural_Proportion,
    sum(Quality_Issue) as Total_Quality_Issues,
    mean(Quality_Issue) as Quality_Issue_Rate
    from work.bc_analysis
    group by Clinic_ID;
quit;

/* Merge clinic characteristics with patient records */

proc sql;
    create table work.final_analysis as
    select a.*,
    b.Rural_Proportion,
    b.Rural_Proportion * 10 as Rural_Per_10
    from work.bc_analysis as a
    left join work.clinic_summary as b
    on a.Clinic_ID = b.Clinic_ID;
quit;

/*************************************************************************/
/* TABLE 1: DESCRIPTIVE ANALYSIS                                          */
/*************************************************************************/

title1 "Table 1. Study Population Characteristics";

proc freq data=work.final_analysis;
    tables Race_Ethnicity
    Insurance
    Rural_Urban
    Clinic_ID
    Annual_Wellness_Visit
    No_Show_History
    PCP_Assigned
    Up_To_Date_Screening
    Quality_Issue / missing;
run;

proc means data=work.final_analysis n mean std median min max;
    var Age;
run;

title;

ods text = "^{style [fontweight=bold] Interpretation of Table 1}";

ods text = "The study population consisted of 500 patients between the ages of 40 and 74, with a mean age of 57.85 years. Approximately 34% of patients resided in rural areas, while 66% resided in urban areas. Commercial insurance was the most common insurance type, representing 49.2% of patients. Overall, 76.4% of patients were up to date with breast cancer screening, and 11% had potential EHR data quality issues identified.";
/*************************************************************************/
/* TABLE 2: CLINIC RURALITY AND DATA QUALITY                              */
/*************************************************************************/

title1 "Table 2. Rural Patient Proportion and Data Quality by Clinic";

proc print data=work.clinic_summary noobs label;
    var Clinic_ID
    Total_Patients
    Rural_Patients
    Rural_Proportion
    Total_Quality_Issues
    Quality_Issue_Rate;

    format Rural_Proportion Quality_Issue_Rate percent8.2;

    label Clinic_ID = "Clinic"
    Total_Patients = "Total Patients"
    Rural_Patients = "Rural Patients"
    Rural_Proportion = "Rural Patient Percentage"
    Total_Quality_Issues = "Data Quality Issues"
    Quality_Issue_Rate = "Data Quality Issue Rate";
run;

/*************************************************************************/
/* GRAPH 1                                                               */
/*************************************************************************/

title1 "Figure 1. Percentage of Rural Patients by Clinic";

proc sgplot data=work.clinic_summary;
    vbar Clinic_ID / response=Rural_Proportion
    datalabel
    fillattrs=(color=CX4472C4);

    format Rural_Proportion percent8.1;

    xaxis label="Primary Care Clinic" ;
    yaxis label="Percentage of Rural Patients"
    min=0 max=0.5
    values=(0 to 0.5 by 0.1);
run;

/*************************************************************************/
/* GRAPH 2                                                               */
/*************************************************************************/

title1 "Figure 2. Potential EHR Data Quality Issues by Clinic";

proc sgplot data=work.clinic_summary;
    vbar Clinic_ID / response=Quality_Issue_Rate
    datalabel
    fillattrs=(color=CXED7D31);

    format Quality_Issue_Rate percent8.1;

    xaxis label="Primary Care Clinic" ;
    yaxis label="Percentage of Patients with Data Quality Issues"
    min=0;
run;

title;

ods text = "^{style [fontweight=bold] Interpretation of Clinic-Level Findings}";

ods text = "The proportion of rural patients varied across the eight primary care clinics, ranging from 26.32% to 40.63%. Potential EHR data quality issue rates ranged from 6.58% to 15.15%. Clinic A served the highest proportion of rural patients but had a relatively low data quality issue rate of 7.81%. In contrast, Clinic F had the highest data quality issue rate of 15.15%, despite serving a lower proportion of rural patients. These descriptive findings suggest that clinic rurality alone may not explain differences in EHR data quality.";

/*************************************************************************/
/* CRUDE LOGISTIC REGRESSION                                             */
/*************************************************************************/

title1 "Crude Logistic Regression" ;

proc logistic data=work.final_analysis;
    model Quality_Issue(event="Yes") =
    Rural_Per_10 / clodds=wald;
run;

title;

ods text = "^{style [fontweight=bold] Crude Logistic Regression Interpretation}";

ods text = "The crude logistic regression model produced an odds ratio of 1.058 with a 95% confidence interval of 0.630 to 1.775 and a p-value of 0.8318. For every 10-percentage-point increase in the proportion of rural patients served by a clinic, the estimated odds of potential EHR data quality issues increased by 5.8%. However, this association was not statistically significant.";

/*************************************************************************/
/* ADJUSTED LOGISTIC REGRESSION                                          */
/*************************************************************************/

title1 "Adjusted Logistic Regression" ;

proc logistic data=work.final_analysis;

    class Insurance(ref="Commercial" )
    Annual_Wellness_Visit(ref="Yes" )
    / param=ref;

    model Quality_Issue(event="Yes") =
    Rural_Per_10
    Age
    Insurance
    Annual_Wellness_Visit
    / clodds=wald;
run;

title;

ods text = "^{style [fontweight=bold] Adjusted Logistic Regression Interpretation}" ;

ods text = "After adjusting for age, insurance type, and annual wellness visit completion, the odds ratio was 1.083 with a 95% confidence interval of 0.641 to 1.830 and a p-value of 0.7664. Although the estimated odds increased by 8.3% per 10-percentage-point increase in clinic rurality, the association remained not statistically significant. Adjustment for these patient characteristics did not substantially change the observed association.";

ods text = "^{style [fontweight=bold] Overall Statistical Conclusion}";

ods text = "Based on the crude and adjusted logistic regression results, there was insufficient evidence to reject the null hypothesis. The analysis did not identify a statistically significant relationship between clinic rural patient proportion and potential EHR data quality issues. However, the analysis included only eight clinics, and the regression models did not account for potential clustering of patients within clinics. These limitations should be considered when interpreting the findings. Both models used all 500 observations. Potential issues occurred in every clinic. These results do not establish equivalence between clinics or rule out a meaningful association; the confidence intervals are wide, and the clinic-level predictor should not be interpreted as an individual rural-residence effect.";

/*************************************************************************/
/* PARTS 3-5: GROUP REPORTS */
ods text = "^{style [fontweight=bold fontsize=14pt] Part 3: EHR Data Validity Assessment}";
ods text = "EHR data can support breast cancer quality improvement, but a documented event is not always the same as care actually received. In this dataset, Patient_ID, Age, Clinic_ID and recorded Annual_Wellness_Visit are likely to be comparatively reliable because they are routinely captured in registration and encounter records, although this was not independently validated. Race_Ethnicity, Insurance and Rural_Urban can be missing, misclassified or outdated; Up_To_Date_Screening, Prior_Imaging_Available, Imaging_Record_Complete, EHR_Data_Validated and Follow_Up_Completed may depend on timely documentation and information exchange. HIE_Connected indicates potential access, not proof that an outside report was received. Important details absent from the data dictionary include actual mammogram dates and findings, BI-RADS assessment, dates and results of diagnostic workup or biopsy, reasons for delayed follow-up and travel distance. Missing external encounters and undocumented follow-up may incorrectly classify patients as overdue or lost to follow-up, producing information bias. If the extent of missingness differs across clinics or rural and urban populations, comparisons may be biased in either direction.";
ods text = "Missing prior mammograms can underestimate recorded screening completion and prevent clinicians from comparing images, potentially increasing unnecessary callbacks, duplicate imaging, patient anxiety and costs. Conversely, callbacks or follow-up performed elsewhere may be absent from the EHR and therefore undercounted. Incomplete records or failed communication can also delay diagnostic evaluation and cause patient harm. In the assigned CRICO case (2025), a reporting automation defect left an abnormal mammogram in draft status and generated an incorrect normal-result notification; the subsequent stage II breast cancer diagnosis was delayed by 18 months. Sprague et al. (2021) also identify geographic access barriers across the rural breast cancer care continuum. In our analysis, 55 of 500 records (11.0%) were flagged for potential quality concerns, not confirmed errors. The adjusted odds ratio of 1.083 (95% CI 0.641-1.830, p = 0.7664) did not establish an association with clinic rurality; differential documentation, the small number of clinics and unmodeled within-clinic clustering limit interpretation. The findings are useful for prioritizing validation, but should not be treated as proof of equivalent data quality or used alone to allocate resources. Auditing records against source imaging and follow-up documentation would improve confidence in the reported measures.";
ods text = "^{style [fontweight=bold fontsize=14pt] References}";
ods text = "Sprague BL, Ahern TP, Herschorn SD, Sowden M, Weaver DL, Wood ME. Identifying key barriers to effective breast cancer control in rural settings. Prev Med. 2021;152(Pt 2):106741. https://doi.org/10.1016/j.ypmed.2021.106741";
ods text = "CRICO. Delayed Breast Cancer Diagnosis due to Automated EHR Report Error. 2025. https://rmfcd2-prod.rmf.harvard.edu/Risk-Prevention-and-Education/Case-Study-Catalog-Page/Case-Study/2025/Delayed-Breast-Cancer-Diagnosis-due-to-Automated-EHR-Report-Error";

ods text = "^{style [fontweight=bold fontsize=14pt] Part 4: Executive Recommendation}";
ods text = "To: Chief Quality Officer and Quality Improvement Committee";
ods text = "From: Group 11, Health Informatics Consulting Team";
ods text = "^{style [fontweight=bold fontsize=14pt] 1. Summary of findings}";
ods text = "Breast cancer screening performance is below organizational targets and varies across patients and clinics. Our team was engaged to investigate whether limitations in EHR data may distort quality measurement, particularly in clinics serving rural populations, and to recommend a course of action. Sprague et al. (2021) describe rural barriers across the breast cancer care continuum, particularly travel distance for diagnostic and treatment services. The assigned CRICO case (2025) illustrates a separate safety concern: an abnormal mammogram remained unfinalized while an erroneous normal-result notification was sent, delaying a stage II cancer diagnosis by 18 months.";
ods text = "Research question: Are potential EHR data quality issues more likely to occur among patients attending clinics that serve higher proportions of rural patients?";
ods text = "Of 500 patient records from eight clinics, 382 (76.4%) were documented as up to date with breast cancer screening and 55 (11.0%) had potential data quality concerns. Clinic-level issue rates ranged from 6.58% to 15.15%. For each 10-percentage-point increase in clinic rural patient proportion, the crude odds ratio was 1.058 (95% CI 0.630-1.775; p = 0.8318) and the adjusted odds ratio was 1.083 (95% CI 0.641-1.830; p = 0.7664), controlling for age, insurance and annual wellness visit completion. Neither model was statistically significant. Potential issues occurred in every clinic.";
ods text = "These results do not establish equivalent data quality. The EHR captures documented rather than all actual care, and missing outside imaging or follow-up can misclassify screening status. Only eight clinics were studied, confidence intervals are wide, and the models did not account for patient clustering within clinics. The clinic-level predictor does not establish individual rural-residence effects. Screening rates should therefore be interpreted as recorded performance until validated.";
ods text = "^{style [fontweight=bold fontsize=14pt] 2. Recommended interventions}";
ods text = "^{style [fontweight=bold] Intervention 1: Clinic EHR data quality audit and validation}";
ods text = "Evidence: Our analysis identified 55 potentially affected records across all eight clinics, and the CRICO case demonstrates the consequences of unreliable reporting. Review a stratified sample of records against source documents, including outside imaging reports and documented follow-up. Expected benefit: a more accurate estimate of documentation gaps and better targeting of quality improvement resources.";
ods text = "^{style [fontweight=bold] Intervention 2: Patient reminders and provider screening prompts}";
ods text = "Evidence: The Community Preventive Services Task Force recommends both patient reminders and provider reminder systems to improve mammography screening. Use text, portal, mail or phone outreach and point-of-care reminders after reconciling outside screening records. Expected benefit: improved completion of indicated screening and fewer unnecessary reminders.";
ods text = "^{style [fontweight=bold] Intervention 3: Closed-loop abnormal imaging follow-up}";
ods text = "Evidence: The CRICO case demonstrates the risk of incomplete result communication, while Sprague et al. identify barriers to rural diagnostic care. Assign a responsible clinician, track recommended imaging or biopsy to completion, escalate overdue actions, and prevent unfinalized results from triggering normal-result letters. Expected benefit: fewer missed abnormal findings, more timely diagnostic follow-up and reduced avoidable harm.";
ods text = "^{style [fontweight=bold fontsize=14pt] 3. Data infrastructure recommendations}";
ods text = "First, build structured tracking for callbacks, recommended procedures and follow-up completion, with ownership and escalation deadlines. Second, strengthen electronic exchange with outside imaging facilities and the HIE; reconcile received results to the patient record. Third, standardize quality-measure definitions and automated completeness checks, including periodic source-record audits. Fourth, test EHR templates, defaults and notification rules before changes go live and monitor them afterward. These improvements should be implemented across clinics rather than only at rural sites.";
ods text = "^{style [fontweight=bold fontsize=14pt] 4. Measuring success}";
ods text = "^{style [fontweight=bold] Screening completion rate}";
ods text = "Measure: patients recorded as up to date divided by eligible patients, with verified external screenings included. Baseline: 76.4% recorded in this dataset. Why it matters: tracks screening access and outreach effectiveness. Desired direction: increase.";
ods text = "^{style [fontweight=bold] Abnormal imaging follow-up completion rate}";
ods text = "Measure: patients completing recommended follow-up within the defined clinical interval divided by patients requiring follow-up. Establish a validated baseline. Why it matters: measures closed-loop result management and safety. Desired direction: increase.";
ods text = "^{style [fontweight=bold] Potential data quality issue rate}";
ods text = "Measure: records flagged for potential issues divided by assessed records using a consistent definition. Baseline: 11.0% flagged. Why it matters: monitors documentation reliability. Desired direction: decrease after validation; improved detection may temporarily increase flags.";
ods text = "Monitor all three measures over the next year, overall and by clinic; stratify by rural and urban residence when appropriate, with clear denominators and attention to small groups.";
ods text = "^{style [fontweight=bold fontsize=14pt] 5. Final recommendation}";
ods text = "Yes. Leadership should invest in EHR data validation, interoperable imaging exchange and closed-loop follow-up, beginning with an audit across the health system. Pair those efforts with evidence-based reminders and explore mobile outreach for patients facing documented travel barriers. Our findings do not justify restricting data quality work to rural clinics, nor do they rule out rural disparities. Establish validated baselines, assign a cross-functional workgroup and review progress quarterly before scaling investments.";
ods text = "^{style [fontweight=bold fontsize=14pt] References}";
ods text = "Sprague BL, Ahern TP, Herschorn SD, Sowden M, Weaver DL, Wood ME. Identifying key barriers to effective breast cancer control in rural settings. Prev Med. 2021;152(Pt 2):106741. https://doi.org/10.1016/j.ypmed.2021.106741";
ods text = "CRICO. Delayed Breast Cancer Diagnosis due to Automated EHR Report Error. 2025. https://rmfcd2-prod.rmf.harvard.edu/Risk-Prevention-and-Education/Case-Study-Catalog-Page/Case-Study/2025/Delayed-Breast-Cancer-Diagnosis-due-to-Automated-EHR-Report-Error";
ods text = "Community Preventive Services Task Force. Breast Cancer Screening: Client Reminders. The Community Guide. https://thecommunityguide.cdc.gov/findings/cancer-screening-client-reminders-breast-cancer.html";
ods text = "Community Preventive Services Task Force. Breast Cancer Screening: Provider Reminders. The Community Guide. https://thecommunityguide.cdc.gov/findings/cancer-screening-provider-reminder-and-recall-systems-breast-cancer.html";

ods text = "^{style [fontweight=bold fontsize=14pt] Part 5: AI Evaluation}";
ods text = "The original recommendation author selected Claude over ChatGPT and Microsoft Copilot because its outputs were detailed, concise and organized for a leadership audience. The author supplied an outline, SAS output, assignment guidelines, a case study summary and iterative revisions. Claude organized the material into a memo, extracted the regression results accurately and treated the nonsignificant finding as inconclusive rather than proof of no disparity. Its structured recommendations and direct investment decision were appropriate for the Chief Quality Officer and Quality Improvement Committee, although terms such as odds ratios and confidence intervals may need plain-language explanation.";
ods text = "The initial draft lacked the Harvard case because Claude did not have the case source, and the original author reported checking Sprague-related claims against the article. The team needed to verify all statistics, citations and proposed interventions. A potential inaccuracy identified during the later review was describing the analysis as underpowered without a formal power calculation; the revised text instead describes limited precision. Another risk is confusing the absence of statistical significance with equivalence or treating potential flags as confirmed errors. ChatGPT assisted with the later revisions at the team's request, checked the saved SAS output and verified the cited article, CRICO case and Community Guide recommendations against their published sources. The team should independently review the revised wording and verify the final SAS run before submission. The original Claude prompts and first draft are preserved in the accompanying transcript.";
ods text = "^{style [fontweight=bold fontsize=14pt] AI materials}";
ods text = "Original Claude conversation and first-draft appendix: Reports/Executive Recommendation AI Transcript.pdf. Later ChatGPT revision request and scope: Reports/AI_Revision_Note.md.";

/*************************************************************************/
/* CLOSE ODS                                                            */
/*************************************************************************/

ods html close;
