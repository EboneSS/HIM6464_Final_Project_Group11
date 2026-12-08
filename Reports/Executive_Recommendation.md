# Part 4: Executive Recommendation

To: Chief Quality Officer and Quality Improvement Committee

From: Group 11, Health Informatics Consulting Team

## 1. Summary of findings

Breast cancer screening performance is below organizational targets and varies across patients and clinics. Our team was engaged to investigate whether limitations in EHR data may distort quality measurement, particularly in clinics serving rural populations, and to recommend a course of action. Sprague et al. (2021) describe rural barriers across the breast cancer care continuum, particularly travel distance for diagnostic and treatment services. The assigned CRICO case (2025) illustrates a separate safety concern: an abnormal mammogram remained unfinalized while an erroneous normal-result notification was sent, delaying a stage II cancer diagnosis by 18 months.

Research question: Are potential EHR data quality issues more likely to occur among patients attending clinics that serve higher proportions of rural patients?

Of 500 patient records from eight clinics, 382 (76.4%) were documented as up to date with breast cancer screening and 55 (11.0%) had potential data quality concerns. Clinic-level issue rates ranged from 6.58% to 15.15%. For each 10-percentage-point increase in clinic rural patient proportion, the crude odds ratio was 1.058 (95% CI 0.630-1.775; p = 0.8318) and the adjusted odds ratio was 1.083 (95% CI 0.641-1.830; p = 0.7664), controlling for age, insurance and annual wellness visit completion. Neither model was statistically significant. Potential issues occurred in every clinic.

These results do not establish equivalent data quality. The EHR captures documented rather than all actual care, and missing outside imaging or follow-up can misclassify screening status. Only eight clinics were studied, confidence intervals are wide, and the models did not account for patient clustering within clinics. The clinic-level predictor does not establish individual rural-residence effects. Screening rates should therefore be interpreted as recorded performance until validated.

## 2. Recommended interventions

**Intervention 1: Clinic EHR data quality audit and validation**

Evidence: Our analysis identified 55 potentially affected records across all eight clinics, and the CRICO case demonstrates the consequences of unreliable reporting. Review a stratified sample of records against source documents, including outside imaging reports and documented follow-up. Expected benefit: a more accurate estimate of documentation gaps and better targeting of quality improvement resources.

**Intervention 2: Patient reminders and provider screening prompts**

Evidence: The Community Preventive Services Task Force recommends both patient reminders and provider reminder systems to improve mammography screening. Use text, portal, mail or phone outreach and point-of-care reminders after reconciling outside screening records. Expected benefit: improved completion of indicated screening and fewer unnecessary reminders.

**Intervention 3: Closed-loop abnormal imaging follow-up**

Evidence: The CRICO case demonstrates the risk of incomplete result communication, while Sprague et al. identify barriers to rural diagnostic care. Assign a responsible clinician, track recommended imaging or biopsy to completion, escalate overdue actions, and prevent unfinalized results from triggering normal-result letters. Expected benefit: fewer missed abnormal findings, more timely diagnostic follow-up and reduced avoidable harm.

## 3. Data infrastructure recommendations

First, build structured tracking for callbacks, recommended procedures and follow-up completion, with ownership and escalation deadlines. Second, strengthen electronic exchange with outside imaging facilities and the HIE; reconcile received results to the patient record. Third, standardize quality-measure definitions and automated completeness checks, including periodic source-record audits. Fourth, test EHR templates, defaults and notification rules before changes go live and monitor them afterward. These improvements should be implemented across clinics rather than only at rural sites.

## 4. Measuring success

**Screening completion rate**

Measure: patients recorded as up to date divided by eligible patients, with verified external screenings included. Baseline: 76.4% recorded in this dataset. Why it matters: tracks screening access and outreach effectiveness. Desired direction: increase.

**Abnormal imaging follow-up completion rate**

Measure: patients completing recommended follow-up within the defined clinical interval divided by patients requiring follow-up. Establish a validated baseline. Why it matters: measures closed-loop result management and safety. Desired direction: increase.

**Potential data quality issue rate**

Measure: records flagged for potential issues divided by assessed records using a consistent definition. Baseline: 11.0% flagged. Why it matters: monitors documentation reliability. Desired direction: decrease after validation; improved detection may temporarily increase flags.

Monitor all three measures over the next year, overall and by clinic; stratify by rural and urban residence when appropriate, with clear denominators and attention to small groups.

## 5. Final recommendation

Yes. Leadership should invest in EHR data validation, interoperable imaging exchange and closed-loop follow-up, beginning with an audit across the health system. Pair those efforts with evidence-based reminders and explore mobile outreach for patients facing documented travel barriers. Our findings do not justify restricting data quality work to rural clinics, nor do they rule out rural disparities. Establish validated baselines, assign a cross-functional workgroup and review progress quarterly before scaling investments.

## References

Sprague BL, Ahern TP, Herschorn SD, Sowden M, Weaver DL, Wood ME. Identifying key barriers to effective breast cancer control in rural settings. Prev Med. 2021;152(Pt 2):106741. https://doi.org/10.1016/j.ypmed.2021.106741

CRICO. Delayed Breast Cancer Diagnosis due to Automated EHR Report Error. 2025. https://rmfcd2-prod.rmf.harvard.edu/Risk-Prevention-and-Education/Case-Study-Catalog-Page/Case-Study/2025/Delayed-Breast-Cancer-Diagnosis-due-to-Automated-EHR-Report-Error

Community Preventive Services Task Force. Breast Cancer Screening: Client Reminders. The Community Guide. https://thecommunityguide.cdc.gov/findings/cancer-screening-client-reminders-breast-cancer.html

Community Preventive Services Task Force. Breast Cancer Screening: Provider Reminders. The Community Guide. https://thecommunityguide.cdc.gov/findings/cancer-screening-provider-reminder-and-recall-systems-breast-cancer.html
