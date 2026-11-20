trigger calculatePriorityCase on Case(before insert) {
    
    for (case c : trigger.new) {
        
        if (c.Type == 'Technical') {
            c.Priority = 'High';
        }else if ( c.Type == 'Billing') {
            c.Priority = 'Medium';
        }else if (c.Type == 'Product') {
            c.Priority = 'High';
        }else{
            c.Priority = 'low';
        }
    }
}