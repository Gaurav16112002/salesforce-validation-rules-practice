trigger preventDuplicateCase on Case (before insert) {
    
    list<Id> contactIds = new list<Id> ();
    list<Id> ProductIds = new list<Id> ();
    
    for (Case c : trigger.new) {
        if (c.ContactId != null && c.Product__c != null) {
            ContactIds.add(c.ContactId);
            ProductIds.add(c.Product__c);
        }
    }
    
    list<case> existingCaseRecord = [select contactId,Product__c,Status from Case where contactId In: ContactIds and Product__c In: ProductIds
                                    and status != 'Closed'];
    
    for (case c1 : trigger.new) {
        for (case c2 : existingCaseRecord){
            if (c1.ContactId == c2.ContactId && c1.Product__c == c2.Product__c) {
                c1.addError('this record is alredy exist');
            }
        }
    }
    
}