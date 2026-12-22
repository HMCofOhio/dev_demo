# 018: Capstone: CSV export

**Labels:** phase-4,complexity-L,human-led
**Suggested branch:** `feature/018-csv-export`

## Goal
A download button on the list page exports the current filtered set as CSV.

## Scope
- In scope: export trigger, CSV generation, tests.
- Out of scope: other formats, scheduled reports.

## Constraints
- The team decides FIRST, in the ticket: client-side generation or an API endpoint. Write the decision here before assigning.
- CSV must escape descriptions containing a comma or quote correctly.

## Tests
Export of a filtered set matches expected CSV, including a description with a comma and one with a quote.

## Definition of done
- Reviewer downloads and opens the file in a spreadsheet app; escaping verified.
