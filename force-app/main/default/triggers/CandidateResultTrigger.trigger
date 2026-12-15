trigger CandidateResultTrigger on Candidate_Result__c (before insert, before update) {
    CandidateResultService.calculateInternalMarksAndGrade(Trigger.new);
}
