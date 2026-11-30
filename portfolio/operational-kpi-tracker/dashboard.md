# Operational dashboard — synthetic example

Reporting date: **2026-10-17**. All records and results are fictional. This is a static, reproducible dashboard view of [sample_requests.csv](sample_requests.csv), not a live dashboard or business result.

## KPI scorecard

| Measure | Result | Denominator / context |
|---|---:|---|
| On-time closure | 60% | 3 of 5 eligible closures |
| First-pass quality | 60% | 3 of 5 eligible reviewed requests |
| Open overdue backlog | 2 | 2 of 2 eligible open requests |
| Median cycle time | 6 days | 5 eligible closures |

## Status distribution

```mermaid
pie showData
    title All eight synthetic requests
    "Closed" : 5
    "Open" : 1
    "Waiting for information" : 1
    "Duplicate" : 1
```

## Workload and exceptions

| Owner | Eligible requests | Closed | Open overdue | First-review failures |
|---|---:|---:|---:|---:|
| Analyst A | 4 | 3 | 1 | 0 |
| Analyst B | 3 | 2 | 1 | 2 |
| Total | 7 | 5 | 2 | 2 |

| Request | Status | Days overdue at reporting date |
|---|---|---:|
| REQ-004 | Open | 7 |
| REQ-005 | Waiting for information | 5 |

## Suggested actions (illustrative)

- Review both overdue requests and record next actions and owners.
- Examine the two first-review defects (missing attachment and incorrect classification); consider improving intake validation.
- Do not infer individual performance from this small fictional sample.

## Reproduce in a spreadsheet

Import the CSV and follow the [measurement rules](README.md). Create a pivot table with status as rows and count of request_id as values, then insert a pie or bar chart. For workload, use owner as rows and status as columns, filtering out Duplicate and Cancelled. Filter eligible non-closed requests with original due dates before the reporting date to obtain the exception list. Refresh the pivot tables when the source changes.

No targets or measured improvements are claimed. This static example is not an Excel or Power BI workbook.
