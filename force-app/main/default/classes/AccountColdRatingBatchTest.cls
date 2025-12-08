@IsTest
private class AccountColdRatingBatchTest {

    @IsTest
    static void testUpdatesOnlyColdAccountsNeedingChange() {
        // Test data setup
        List<Account> accts = new List<Account>{
            new Account(Name = 'Cold Null Desc', Rating = 'Cold', Description = null),
            new Account(Name = 'Cold Other Desc', Rating = 'Cold', Description = 'Something else'),
            new Account(Name = 'Cold Already Set', Rating = 'Cold', Description = 'Leave it for now'),
            new Account(Name = 'Warm Account', Rating = 'Warm', Description = 'Do not touch'),
            new Account(Name = 'Hot Account', Rating = 'Hot', Description = null)
        };
        insert accts;

        // Identify ids for later assertions
        Id coldNullDescId     = accts[0].Id;
        Id coldOtherDescId    = accts[1].Id;
        Id coldAlreadySetId   = accts[2].Id;
        Id warmId             = accts[3].Id;
        Id hotId              = accts[4].Id;

        Test.startTest();
        // Execute the batch with a small scope size to exercise batching
        Database.executeBatch(new AccountColdRatingBatch(), 50);
        Test.stopTest();

        // Reload records
        Map<Id, Account> afterMap = new Map<Id, Account>([
            SELECT Id, Rating, Description
            FROM Account
            WHERE Id IN :new Set<Id>{coldNullDescId, coldOtherDescId, coldAlreadySetId, warmId, hotId}
        ]);

        // Assert: Cold accounts that did not have the target Description should be updated
        System.assertEquals('Leave it for now', afterMap.get(coldNullDescId).Description, 'Cold/null desc should be updated');
        System.assertEquals('Leave it for now', afterMap.get(coldOtherDescId).Description, 'Cold/other desc should be updated');

        // Assert: Cold account already having the target Description remains as-is (no change necessary but still equals target)
        System.assertEquals('Leave it for now', afterMap.get(coldAlreadySetId).Description, 'Cold/already set remains the same');

        // Assert: Non-Cold accounts are not modified
        System.assertEquals('Do not touch', afterMap.get(warmId).Description, 'Warm account should remain unchanged');
        System.assertEquals(null, afterMap.get(hotId).Description, 'Hot account should remain unchanged');
    }
}