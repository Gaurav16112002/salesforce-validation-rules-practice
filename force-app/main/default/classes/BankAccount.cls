public class BankAccount {

    public String accountNumber = 'aa101';
    public Decimal balance = 1000;

    public void deposit(Decimal amount) {
        balance += amount;
    }

    public void withdraw(Decimal amount) {

       if (amount > balance) {
   	   		System.debug('insufficient');
	   } else {
    		balance -= amount;
    		System.debug('blance: ' + balance);
    		System.debug('withdraw succes');
		}
    }
}