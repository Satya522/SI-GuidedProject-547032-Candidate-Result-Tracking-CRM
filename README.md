# Implementing CRM for Result Tracking of a Candidate with Internal Marks

SmartInternz Guided Project (`547032`) implementing a Salesforce CRM application that tracks candidate internal assessments (`Assignment_Marks__c`, `Midterm_Marks__c`, `Attendance_Marks__c`) and computes total marks, grade (`A+`..`F`), and `Pass`/`Fail` status automatically via an Apex Trigger.

## Implemented Components
- `force-app/main/default/objects/Candidate_Result__c/Candidate_Result__c.object-meta.xml` — Custom object schema.
- `force-app/main/default/triggers/CandidateResultTrigger.trigger` — `before insert, before update` trigger.
- `force-app/main/default/classes/CandidateResultService.cls` — Bulkified marks & grade calculation service.
- `force-app/main/default/classes/CandidateResultServiceTest.cls` — Unit test verifying Pass (`A+`) and Fail (`F`) calculation.
