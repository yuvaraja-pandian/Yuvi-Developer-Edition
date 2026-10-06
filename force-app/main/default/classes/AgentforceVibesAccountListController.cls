public with sharing class AgentforceVibesAccountListController {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [
            SELECT Id, Name, Agentforce_Vibes__c
            FROM Account
            ORDER BY Name ASC
            LIMIT 1000
        ];
    }
}