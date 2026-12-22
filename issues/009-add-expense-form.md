# 009: UI: add-expense form

**Labels:** phase-2,complexity-M,agent-with-steer
**Suggested branch:** `feature/009-add-expense-form`

## Goal
Users can add an expense from the form and see it appear in the list.

## Scope
- In scope: form component, submit flow, inline errors.
- Out of scope: edit/delete UI, filters.

## Constraints
- Fields: description, amount, category dropdown, date defaulting to today.
- Submit posts to the API, then refreshes the list.
- Show the API's validation messages inline, field by field, using its `field` names.

## Tests
Valid submit appears in the list; empty description shows the inline error.

## Definition of done
- Reviewer adds an expense by hand and sees it appear.
