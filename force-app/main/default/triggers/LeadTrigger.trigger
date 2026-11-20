trigger LeadTrigger on Lead (before insert,before update,after insert,after update) {

    if (Trigger.isBefore) {

        if (Trigger.isInsert || Trigger.isUpdate) {

            LeadTriggerHandler.validateLeadData(Trigger.new);
        }
    }


    if (Trigger.isAfter) {

        // After Lead is created
        if (Trigger.isInsert) {

            LeadTriggerHandler.createInitialFollowUp(Trigger.new);
        }


        // After Lead is updated
        if (Trigger.isUpdate) {

            LeadTriggerHandler.handleStatusChange(Trigger.new,Trigger.oldMap);
        }
    }
}