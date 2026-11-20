public class wireDemo {
    @auraEnabled(cacheable=true)
    public static list<account> getaccountlist(){
        list<account> details = [select id,name from account];
        return details;
    }
}