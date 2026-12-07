# Training and Certificate Tracker

**Independent demonstration · Fictional records and rules · Not a hospital system or client delivery.**

## Purpose

Track mandatory training assignments, evidence availability and renewal deadlines in a fictional organization. Each row represents one required staff/training pair; no names, real certificates or personal information are used.

## Reproduce the example

Import [sample_training.csv](sample_training.csv) into Excel or Google Sheets, with columns A:E and headers in row 1. Import dates as dates. Set H1 to the reporting date **2026-12-07**. Add Status in F1 and copy this formula from F2 down to F9:

```excel
=IF(C2="",IF(OR(D2<>"",E2<>""),"Review","Missing"),IF(OR(NOT(ISNUMBER(C2)),NOT(ISNUMBER(D2)),E2="",D2<C2,C2>$H$1),"Review",IF(D2<$H$1,"Expired",IF(D2<=$H$1+30,"Due soon","Current"))))
```

Use semicolons instead of commas if your spreadsheet locale requires them. The expiry date is inclusive; due soon means expiry today through 30 calendar days ahead. Expiry dates are supplied as inputs, not calculated from a real regulatory requirement. Evidence IDs are fictional references, not proof of competence.

## Expected results

| Status | Count | Action |
|---|---:|---|
| Current | 2 | Routine monitoring |
| Due soon | 3 | Schedule renewal |
| Expired | 1 | Escalate for review |
| Missing | 1 | Arrange initial training |
| Review | 1 | Resolve evidence or date issue |

Valid documented coverage (Current + Due soon) = 5/8 = **62.5%**. Renewal backlog (Due soon + Expired) = 3/8 = **37.5%**. Missing and Review remain in the denominator and are tracked separately. Example coverage formula: `=(COUNTIF(F2:F9,"Current")+COUNTIF(F2:F9,"Due soon"))/COUNTA(A2:A9)`.

## Quality controls and boundary checks

- Require unique staff/training pairs; flag duplicates with `=COUNTIFS(A$2:A$9,A2,B$2:B$9,B2)>1`. Resolve duplicates before reporting.
- Reject blank identifiers; validate date types and evidence references against an authorized register.
- E006 expires on the reporting date: Due soon, not Expired.
- E007 expires 31 days after reporting: Current.
- E005 has no evidence reference: Review, even though the dates appear valid.
- E004 has no completion, expiry or evidence: Missing.
- A future completion date or expiry before completion must be reviewed.
- Status counts must sum to the number of unique required assignments (eight here).

## Operating workflow

Training coordinator maintains the assignment list and evidence references; team lead reviews renewal exceptions weekly; quality reviewer reconciles duplicates, missing evidence and reporting totals. Restrict access to real evidence and maintain an audit trail in any production implementation.

This sample is a spreadsheet design with synthetic inputs and expected outputs, not a validated learning management system. It does not certify staff competence or establish clinical authorization.
