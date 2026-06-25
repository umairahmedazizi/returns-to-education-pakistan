# Returns to Education in Pakistan

How much does an extra level of education raise someone's wage in Pakistan? This project answers
that with a Mincer earnings regression fitted on the Labour Force Survey 2024-25, the national
household survey run by the Pakistan Bureau of Statistics.

It was a term report for Econometrics I in the BS-Economics programme at IBA Karachi, written with
Umer Naveed and Rayyan Afzal Khan.

## The idea

Human capital theory says education raises a worker's productivity and therefore their pay. The
goal here is to put a number on that for Pakistan, while accounting for the other things that shape
wages: work experience, hours, gender, marital status, and where a person lives.

## The data

The source is the Labour Force Survey 2024-25 (`LFS 2024-25.dta`), which has 168 variables. The
raw file is about 417 MB, well past GitHub's 100 MB limit, so it is not stored here. A 1,000-row
sample sits in [`data/LFS_2024-25_sample.csv`](data/LFS_2024-25_sample.csv), and
[`data/README.md`](data/README.md) explains where to download the full survey from the Pakistan
Bureau of Statistics.

## The model

The wage equation is estimated by OLS in log form:

```
ln(Wage) = b0 + b1*Education_Level + b2*Experience + b3*Experience^2
           + b4*Hours_worked + b5*Gender + b6*Marital_Status
           + b7*Region + b8*Province + b9*Training + e
```

The do-file ([`stata/returns_to_education.do`](stata/returns_to_education.do)) handles the variable
construction:

- The dependent variable is the natural log of the monthly wage.
- Each education code is mapped to years of schooling and then grouped into six ordered levels,
  from no education up to a Masters or PhD.
- Experience follows the usual Mincer definition, age minus years of schooling minus six, with a
  squared term so the wage-experience profile can bend.
- Hours worked, gender, marital status, region (urban or rural), province, and training enter as
  controls.

## What's in the repo

| File | What it is |
|------|------------|
| [`stata/returns_to_education.do`](stata/returns_to_education.do) | The full Stata script: cleaning, variable construction, and the regression |
| [`stata/returns_to_education_log.smcl`](stata/returns_to_education_log.smcl) | The Stata session log |
| [`reports/Returns_to_Education_Report.docx`](reports/Returns_to_Education_Report.docx) | The written report, with the literature review, methodology, and results |
| [`reports/Returns_to_Education_Presentation.pptx`](reports/Returns_to_Education_Presentation.pptx) | The slides |
| [`data/LFS_2024-25_sample.csv`](data/LFS_2024-25_sample.csv) | A 1,000-row sample of the survey |

## Reproducing the results

1. Download `LFS 2024-25.dta` from the Pakistan Bureau of Statistics and put it in the `data` folder.
2. Point the `use` line at the top of the do-file to that file.
3. Run the do-file in Stata to rebuild the variables and the regression.

## Licence

The do-file is under the MIT licence. The report and slides are coursework, shared here as part of
my portfolio.
