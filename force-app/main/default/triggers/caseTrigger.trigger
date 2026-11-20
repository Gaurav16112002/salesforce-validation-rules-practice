trigger caseTrigger on Case (before insert,before update) {
    
    for (case c : trigger.new){
        if (c.priority != 'low' && c.priority != 'medium' && c.priority != 'high'){
            c.addError('case priority must by low or medium or high');
        }
    }

}