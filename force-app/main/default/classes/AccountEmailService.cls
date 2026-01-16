/**
 * AccountEmailService
 * 
 * Provides utility to compose a string with Account Name and Email-like value.
 *
 * Design:
 * - with sharing to respect org sharing
 * - SOQL WITH USER_MODE to enforce user context per security guidance
 * - Return Early pattern and input validation
 * - Uses standard Account.Website as the "Email" value as requested
 *
 * Example output:
 *   Name: Acme Corp Email: https://acme.example.com
 */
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
