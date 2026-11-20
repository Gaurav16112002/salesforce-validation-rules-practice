//1. Set Default Rating: When a new Account is created, automatically set its Rating to Warm if Rating is blank.

trigger autofieldPopulate on Account (before insert){
    for (account a: trigger.new){
        if(a.rating == null){
            a.rating = 'Warm';
        }
    }
}