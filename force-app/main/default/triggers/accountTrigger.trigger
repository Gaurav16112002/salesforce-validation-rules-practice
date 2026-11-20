trigger accountTrigger on Account(before insert,before update,after insert){
    
    if (Trigger.isBefore) {
    for (account a : trigger.new){
        a.industry = 'Education';
        
        if (string.isBlank(a.description)){
            a.description = 'Account Description is Blank';
        }
    }
    
    for (Account ac : trigger.new){
        if (string.isBlank(ac.BillingCountry)){
            ac.ShippingCountry = ac.BillingCountry;
        
        }if (string.isBlank(ac.BillingStreet)){
            ac.ShippingStreet = ac.BillingStreet;
        
        }if (string.isBlank(ac.BillingCity)){
            ac.ShippingCity = ac.BillingCity;
        }
    }
    }
    
    if (Trigger.isAfter && Trigger.isInsert) {
    
    list<task> taskRecordInsertList = new list<task>();
    for (Account acc : trigger.new){
        Task t = New Task();
        t.subject = 'Created by Apex Trigger';
        t.description = 'Created by Apex Trigger';
        t.Status = 'Not Started';
        t.Priority = 'High';
        t.ActivityDate = system.today().addDays(7);
        t.WhatId = acc.Id;
        t.OwnerId = acc.OwnerId;
        taskRecordInsertList.add(t);
    }
    insert taskRecordInsertList;
        
        
        
        
        
        
        for (Account acc : Trigger.new) {

        if (acc.Name != null) {

            List<Account> existingAccounts = [
                SELECT Id, Name
                FROM Account
                WHERE Name =: acc.Name
                AND Id !=: acc.Id
            ];

            if (existingAccounts.isEmpty()) {
                acc.addError('Your record is duplicate.');
            }
        }
    }
        
        
}
}