trigger newCase on Case (before insert) {
    
    list<case> caselist = new list<case> ();
    for (case c : trigger.new){       
        case n = new case();
        n.subject = 'follow up Case';
        n.status = 'new';
        n.origin = 'Internet';
        
        if (c.ContactId != null){
            n.ContactId = c.ContactId; 
        }
        caselist.add(c);
    }
    insert caseList;
}