// Street_Address__c = null then set 'abcd..' and rating according to revenue

trigger st on student__c(before insert){
    
    for (student__c s : trigger.new){
        
        if (s.Street_Address__c == null){
            s.Street_Address__c = 'abcd...';   
            
        }if (s.revenue__c == null){
            s.rating__c = 'null';
            
        }else if (s.revenue__c > 100000){
            s.rating__c = 'Hot';
            
        }else if (s.revenue__c > 10000 && s.revenue__c < 100000){
            s.rating__c = 'Warm';
            
        }else{
            s.rating__c = 'Cold';
        }
    }
}