global class AccountColdRatingBatch implements Database.Batchable<SObject> {

  
    global Database.QueryLocator start(Database.BatchableContext bc) {
        String soql = 'SELECT Id, Description FROM Account ' +
                      'WHERE Rating = \'Cold\'';
        return Database.getQueryLocator(soql);
    }

    // Execute method updates the Description for the scope of Accounts
    global void execute(Database.BatchableContext bc, List<Account> scope) {
        if (scope == null || scope.isEmpty()) {
            return;
        }
        // Filter in-memory because Description may not be filterable in SOQL WHERE
        List<Account> toUpdate = new List<Account>();
        for (Account acc : scope) {
            if (acc.Description == null || acc.Description != 'Leave it for now') {
                acc.Description = 'Leave it for now...Chill';
                toUpdate.add(acc);
            }
        }
        if (!toUpdate.isEmpty()) {
            update toUpdate;
        }
    }

    // Finish method - placeholder for post-processing/logging if needed
    global void finish(Database.BatchableContext bc) {
        // No-op
    }
}