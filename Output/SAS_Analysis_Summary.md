
# SAS Statistical Analysis Summary

## Research Question
Are potential EHR data quality issues more likely to occur among patients attending clinics that serve higher proportions of rural patients?

## Methods
A cross-sectional analysis of 500 patient records across eight primary care clinics was conducted using SAS 9.4. Descriptive statistics and crude and adjusted logistic regression models were used. The adjusted model controlled for age, insurance type, and annual wellness visit completion. The outcome was the potential EHR data quality issue flag (Yes versus No). Clinic rural proportion was calculated from patient residence records and multiplied by 10 so that each model unit represents a 10-percentage-point increase. Both models used all 500 observations; statistical significance was assessed at the 0.05 level. Commercial insurance and completed annual wellness visits were the reference categories.

## Key Findings
- Total patients: 500
- Rural patients: 170 (34%)
- Urban patients: 330 (66%)
- Mean age: 57.85 years
- Potential EHR data quality issues: 55 (11%)
- Up-to-date breast cancer screening: 382 (76.4%)

## Logistic Regression Results

| Model | Odds Ratio | 95% CI | P-value |
|---|---|---|---|
| Crude | 1.058 | 0.630–1.775 | 0.8318 |
| Adjusted | 1.083 | 0.641–1.830 | 0.7664 |

Odds ratios represent a 10-percentage-point increase in the proportion of rural patients served by a clinic.

## Conclusion
Neither regression model demonstrated a statistically significant association between clinic rural patient proportion and potential EHR data quality issues. Therefore, there was insufficient evidence to reject the null hypothesis. Potential issues occurred in all eight clinics, with rates ranging from 6.58% to 15.15%. The findings support considering system-wide data validation, but do not establish equivalent data quality across clinics or exclude a meaningful association.

## Limitations
The analysis included only eight clinics, and the regression models did not account for clustering of patients within clinics. Potential data quality issues also do not necessarily represent confirmed EHR errors. The wide confidence intervals indicate limited precision. Clinic rural proportion is a clinic-level exposure and cannot establish an individual rural-residence effect. The cross-sectional design does not establish causation.

## Reproducing the Analysis
1. Download the repository, keeping its folder structure intact.
2. Open [Final_Project.sas](../SAS/Final_Project.sas) in SAS Enterprise Guide.
3. Set the data_dir macro variable to the SAS-accessible folder containing bc.sas7bdat and output_dir to an existing output folder.
4. Run the entire program and save the SAS log.
5. Confirm both models converge, use 500 observations, and model Quality_Issue = Yes.
6. Keep the generated HTML and graph PNG files together and verify the graphs display in a browser.

## Submitted Outputs
- [HTML analysis notebook](Final_Project.html)
- [SAS log](../Logs/Final_Project.log)
- [Figure 1](SGPlot.png) and [Figure 2](SGPlot1.png)
- [Crude odds ratio plot](ORPlot.png) and [adjusted odds ratio plot](ORPlot1.png)
- [EHR validity assessment](../Reports/EHR%20Data%20Quality.pdf)
- [Executive recommendation](../Reports/Executive%20Recommendation.pdf)
- [AI evaluation](../Reports/AI%20Evaluation.pdf) and [AI transcript](../Reports/Executive%20Recommendation%20AI%20Transcript.pdf)

The December 8 SAS run converged with unchanged estimates; all four graph files are retained. On December 9, the added report narratives were removed from the SAS program and HTML in favor of the original team reports. The log remains an unmodified record of the December 8 run. Rerun the restored SAS program for a matching new log and HTML before final submission.
