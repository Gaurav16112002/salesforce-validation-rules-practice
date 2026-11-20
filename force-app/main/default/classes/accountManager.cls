// 1. Create an Account record with Name, Phone, and Industry fields using an Apex class.

public class accountManager {
    
    public void createAccount(){
    
    account acc = new account();
    acc.name = 'admin';
    acc.phone = '1111111111';
    acc.industry = 'technology';
    
    insert acc;
    }
}