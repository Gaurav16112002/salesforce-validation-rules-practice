trigger copyTrigger on child_B__c (before insert,before update){
    for (child_B__c cp : trigger.new){
        cp.full_name__c = cp.name;
    }
}