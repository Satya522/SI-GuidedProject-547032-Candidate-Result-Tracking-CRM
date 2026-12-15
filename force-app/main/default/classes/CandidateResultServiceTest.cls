@isTest
private class CandidateResultServiceTest {
    @isTest
    static void testInternalMarksAndGradeCalculation() {
        List<Candidate_Result__c> results = new List<Candidate_Result__c>{
            new Candidate_Result__c(
                Candidate_Name__c = 'Satyendra Vishwakarma',
                Assignment_Marks__c = 28,
                Midterm_Marks__c = 36,
                Attendance_Marks__c = 28
            ),
            new Candidate_Result__c(
                Candidate_Name__c = 'Test Candidate Fail',
                Assignment_Marks__c = 10,
                Midterm_Marks__c = 12,
                Attendance_Marks__c = 10
            )
        };

        Test.startTest();
        insert results;
        Test.stopTest();

        Map<Id, Candidate_Result__c> saved = new Map<Id, Candidate_Result__c>([
            SELECT Total_Internal_Marks__c, Grade__c, Result_Status__c
            FROM Candidate_Result__c
            WHERE Id IN :results
        ]);
        System.assertEquals(92, saved.get(results[0].Id).Total_Internal_Marks__c);
        System.assertEquals('A+', saved.get(results[0].Id).Grade__c);
        System.assertEquals('Pass', saved.get(results[0].Id).Result_Status__c);

        System.assertEquals(32, saved.get(results[1].Id).Total_Internal_Marks__c);
        System.assertEquals('F', saved.get(results[1].Id).Grade__c);
        System.assertEquals('Fail', saved.get(results[1].Id).Result_Status__c);
    }
}
