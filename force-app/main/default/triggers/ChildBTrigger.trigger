trigger ChildBTrigger on child_B__c (before insert) {

    for (child_B__c child : Trigger.new) {
        if (child.amount__c != null) {
            child.amount__c += 1000;
        }
    }
}