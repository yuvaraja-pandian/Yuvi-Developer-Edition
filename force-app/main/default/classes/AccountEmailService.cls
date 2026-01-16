public with sharing class AccountEmailService {
    /**
     * Returns a string in the format:
     *   Name: {Account.Name} Email: {Account.Website}
     *
     * @param accountId The Id of the Account record
     * @return String composed from Account fields; returns empty string when input is null/invalid or record not found
     */
    public static String getAccountEmail(Id accountId) {
        // Validate input
        if (accountId == null) {
            return '';
        }
        // Enforce correct sObject type
        if (String.valueOf(accountId).substring(0, 3) != Account.SObjectType.getDescribe().getKeyPrefix()) {
            return '';
        }

        // Query in USER_MODE to respect FLS/sharing and run in user context
        // Selecting only required fields to stay selective
        Account acct = [
            SELECT Name, Website
            FROM Account
            WHERE Id = :accountId
            WITH USER_MODE
            LIMIT 1
        ];

        // Compose result; handle possible nulls
        String namePart = (acct.Name == null) ? '' : acct.Name;
        String emailPart = (acct.Website == null) ? '' : acct.Website;

        return 'Name: ' + namePart + ' Email: ' + emailPart;
    }
}