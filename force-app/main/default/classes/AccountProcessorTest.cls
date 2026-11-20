@isTest
public class AccountProcessorTest {

    @isTest
    static void testCountContacts() {

        // Create Accounts
        Account acc1 = new Account(Name = 'TCS');
        Account acc2 = new Account(Name = 'Infosys');

        insert new List<Account>{acc1, acc2};

        // Create Contacts
        List<Contact> contacts = new List<Contact>{
            new Contact(LastName = 'Rahul', AccountId = acc1.Id),
            new Contact(LastName = 'Amit', AccountId = acc1.Id),
            new Contact(LastName = 'Priya', AccountId = acc2.Id)
        };

        insert contacts;

        // Call future method
        Test.startTest();

        AccountProcessor.countContacts(
            new List<Id>{acc1.Id, acc2.Id}
        );

        Test.stopTest();

        // Verify results
        List<Account> updatedAccounts = [
            SELECT Id, Number_Of_Contacts__c
            FROM Account
            WHERE Id IN :new List<Id>{acc1.Id, acc2.Id}
        ];

        for (Account acc : updatedAccounts) {

            if (acc.Id == acc1.Id) {
                System.assertEquals(2, acc.Number_Of_Contacts__c);
            }

            if (acc.Id == acc2.Id) {
                System.assertEquals(1, acc.Number_Of_Contacts__c);
            }
        }
    }
}