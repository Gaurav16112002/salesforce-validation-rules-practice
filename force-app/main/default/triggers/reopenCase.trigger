trigger reopenCase on case (before update) {
    list<case> existingCases = [select id,status from case where id in :trigger.new];
    
        for (case c1 : trigger.new) {
            for (case c2 : existingCases) {
                if (c2.id == c1.id){
                    if (c2.status == 'Closed' && c1.status == 'Reopened'){
                        
                    }
                }
            }
        }
}