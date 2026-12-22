# 013: UI: summary page with category breakdown

**Labels:** phase-3,complexity-M,agent-with-steer
**Suggested branch:** `feature/013-summary-page`

## Goal
A second page shows the month's total, count, and a bar per category.

## Scope
- In scope: summary page, month picker, plain CSS bars, link from the list page.
- Out of scope: charts libraries, trends over time.

## Constraints
- Bars are plain CSS; width proportional to the category total.
- Works on a phone-width viewport.

## Tests
Known fixture renders bars with proportional widths.

## Definition of done
- Reviewer opens it on their phone or a narrow window.
