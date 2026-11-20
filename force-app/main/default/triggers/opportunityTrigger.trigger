trigger opportunityTrigger on Opportunity (before insert) {
    /*
     Agar Opportunity ka Amount negative hai, record save nahi hona chahiye.

     */
    
    for (Opportunity o : trigger.new) {
        if(o.Amount < 0) {
            o.addError('Amount Field is Compulasry');
        }if(o.Amount == 0){
            o.addError('Amount field must be less than 1');
        }
    }

}