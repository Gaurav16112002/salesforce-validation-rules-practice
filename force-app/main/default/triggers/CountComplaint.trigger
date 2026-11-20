trigger CountComplaint on Complaint__c (after insert, after delete) {

    if (trigger.isAfter && trigger.isInsert) {

        set<Id> contactIdInComplaint = new set<Id>();
        for (Complaint__c c : trigger.new) {

            if (c.Contact__c != null) {
                contactIdInComplaint.add(c.Contact__c);
            }
        }

        list<Contact> contacts = [SELECT Id, AccountId FROM Contact WHERE Id IN :contactIdInComplaint];

        Set<Id> accountIdInContact = new Set<Id>();
        for (Contact con : contacts) {
            if (con.AccountId != null) {
                accountIdInContact.add(con.AccountId);
            }
        }

        List<Account> accounts = [SELECT Id, TotalComplaints__c FROM Account WHERE Id IN :accountIdInContact];

        for (Account acc : accounts) {
            if (acc.TotalComplaints__c == null) {
                acc.TotalComplaints__c = 1;
            }
            else {
                acc.TotalComplaints__c =
                    acc.TotalComplaints__c + 1;
            }
        }
        if (!accounts.isEmpty()) {
            update accounts;
        }
    }

    if (Trigger.isAfter && Trigger.isDelete) {

        Set<Id> contactIdInComplaint1 = new Set<Id>();
        for (Complaint__c c : Trigger.old) {
            if (c.Contact__c != null) {
                contactIdInComplaint1.add(c.Contact__c);
            }
        }

        List<Contact> contacts1 = [ SELECT Id, AccountId FROM Contact WHERE Id IN :contactIdInComplaint1];

        Set<Id> accountIdInContact1 = new Set<Id>();
        for (Contact con : contacts1) {
            if (con.AccountId != null) {
                accountIdInContact1.add(con.AccountId);
            }
        }

        List<Account> accounts1 = [SELECT Id, TotalComplaints__c FROM Account WHERE Id IN :accountIdInContact1];
        
        for (Account acc : accounts1) {
            if (acc.TotalComplaints__c != null && acc.TotalComplaints__c > 0) {
                acc.TotalComplaints__c = acc.TotalComplaints__c - 1;
            }
        }

        if (!accounts1.isEmpty()) {
            update accounts1;
        }
    }
}