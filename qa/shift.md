[← Profile](../README.md)

# Shift · Morning photo reports

**Test design exercise.** This is a proposed test plan using example rules. It does not describe the result of a production test.

## What counts as a second submission?

An employee may submit one report per day. A manager can reject it and ask for corrections. Blocking a second upload would prevent the employee from correcting the report.

I would ask the product owner whether a correction should create a new report or a new version of the original. For this exercise, a correction creates a **new version of the same report**.

## Assumptions

- One morning report per shop per Moscow calendar day. The server determines the time.
- The window runs from 07:00 inclusive to 11:00 exclusive, including corrections.
- Staff can submit a photo for their shop. Only its manager can approve or reject it.
- Rejection allows a correction. Approval closes the report for the day.

## Test cases

Use a test shop, one employee, one manager and a valid sample photo. Reset the report between independent cases and set the test clock explicitly.

| ID | Action | Expected result |
| --- | --- | --- |
| 01 | Submit at 06:59:59, then again at 07:00:00. | First request rejected. Second creates one pending report. |
| 02 | In separate runs, submit at 10:59:59 and 11:00:00. | Only the earlier request creates a report. |
| 03 | At 08:00, submit without a photo. | Validation explains what is missing. No report is stored. |
| 04 | Send two simultaneous submissions for the same shop at 08:00. | Exactly one pending report exists. Only one review task is created. |
| 05 | At 09:00, reject a pending report. Upload a corrected photo at 09:05. | One report, two versions. The first retains the rejection. The second awaits review. |
| 06 | Reject the report at 10:59:58. Try a correction at 11:00:00. | Correction refused under the assumed cutoff. The original remains accessible. |
| 07 | Submit an approval request as the employee in the test environment. | Access denied. The report stays pending. |
| 08 | Approve a report. Submit again that morning, then at 07:00 the next day. | Same-day submission refused. Next day creates a separate report. |

## Evidence to collect

For case 04, compare the two request timestamps, response bodies, report IDs and the manager’s review queue. Two successful responses with the same report ID can be valid if the retry returns an existing result. Two stored reports violate the rule.
