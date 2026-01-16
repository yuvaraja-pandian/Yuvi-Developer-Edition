/**
 * Unit tests for AccountEmailService
 */
@IsTest
private class AccountEmailServiceTest {
    @TestSetup
    static void setupData() {
        // Minimal Account with Name and Website
        Account a = new Account(Name = 'Test Acct', Website = 'https://example.test');
        insert a;
    }

    @IsTest
    static void testGetAccountEmail_HappyPath() {
        Account a = [SELECT Id, Name, Website FROM Account LIMIT 1];
        Test.startTest();
        String result = AccountEmailService.getAccountEmail(a.Id);
        Test.stopTest();

        System.assertNotEquals(null, result, 'Result should not be null');
        System.assert(result.contains('Name: ' + a.Name), 'Result should contain Name');
        System.assert(result.contains('Email: ' + (a.Website == null ? '' : a.Website)), 'Result should contain Website as Email');
    }

    @IsTest
    static void testGetAccountEmail_NullId() {
        Test.startTest();
        String result = AccountEmailService.getAccountEmail(null);
        Test.stopTest();

        System.assertEquals('', result, 'Null Id should return empty string');
    }

    @IsTest
    static void testGetAccountEmail_WrongSObjectType() {
        // Create a Contact to pass a non-Account Id
        Contact c = new Contact(LastName = 'Lname');
        insert c;

        Test.startTest();
        String result = AccountEmailService.getAccountEmail((Id)c.Id);
        Test.stopTest();

        System.assertEquals('', result, 'Non-Account Id should return empty string');
    }
}
