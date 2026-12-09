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
/* COMPANION REPORTS: PARTS 3-5                                         */
/*************************************************************************/
ods text = "^{style [fontweight=bold fontsize=14pt] Companion Reports}";
ods text = "Parts 3-5 are maintained separately in the repository Reports folder: EHR Data Quality.pdf, Executive Recommendation.pdf, AI Evaluation.pdf, and Executive Recommendation AI Transcript.pdf.";
/*************************************************************************/
/* CLOSE ODS                                                            */
/*************************************************************************/

ods html close;
