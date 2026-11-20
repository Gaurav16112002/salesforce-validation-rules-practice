public class GetAllAccounts {

    @InvocableMethod(label='Get All Accounts' description='Queries all Account records')
    public static List<Account> getAccounts() {
        List<Account> accountList = [SELECT Id, Name, Phone, Industry FROM Account];
        return accountList;
    }
}