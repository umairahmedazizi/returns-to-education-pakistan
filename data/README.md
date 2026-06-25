# Data

| File | Size | In the repo? |
|------|------|--------------|
| `LFS 2024-25.dta` (full survey) | about 417 MB | No, it is over GitHub's 100 MB limit |
| `LFS_2024-25_sample.csv` | small | Yes, a 1,000-row sample (168 columns) |

## Getting the full data

The Labour Force Survey 2024-25 is published by the Pakistan Bureau of Statistics
(https://www.pbs.gov.pk/). Download the microdata `.dta`, save it in this folder as
`LFS 2024-25.dta`, and update the `use` line at the top of
[`../stata/returns_to_education.do`](../stata/returns_to_education.do).
