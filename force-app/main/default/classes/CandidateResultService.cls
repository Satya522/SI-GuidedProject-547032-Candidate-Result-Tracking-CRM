public with sharing class CandidateResultService {
    /**
     * Automatically sums internal marks (Assignment + Midterm + Attendance)
     * and assigns Grade and Pass/Fail status before save.
     */
    public static void calculateInternalMarksAndGrade(List<Candidate_Result__c> records) {
        for (Candidate_Result__c rec : records) {
            Decimal assignment = rec.Assignment_Marks__c != null ? rec.Assignment_Marks__c : 0;
            Decimal midterm = rec.Midterm_Marks__c != null ? rec.Midterm_Marks__c : 0;
            Decimal attendance = rec.Attendance_Marks__c != null ? rec.Attendance_Marks__c : 0;

            Decimal total = assignment + midterm + attendance;
            rec.Total_Internal_Marks__c = total;

            if (total >= 90) {
                rec.Grade__c = 'A+';
                rec.Result_Status__c = 'Pass';
            } else if (total >= 75) {
                rec.Grade__c = 'A';
                rec.Result_Status__c = 'Pass';
            } else if (total >= 60) {
                rec.Grade__c = 'B';
                rec.Result_Status__c = 'Pass';
            } else if (total >= 40) {
                rec.Grade__c = 'C';
                rec.Result_Status__c = 'Pass';
            } else {
                rec.Grade__c = 'F';
                rec.Result_Status__c = 'Fail';
            }
        }
    }
}
