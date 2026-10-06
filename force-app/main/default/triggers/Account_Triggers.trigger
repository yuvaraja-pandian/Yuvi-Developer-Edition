trigger Account_Triggers on Account (before insert , after insert , before update ,after update) {
    if(Trigger.isbefore){
        if(Trigger.isInsert){
            account_Trigger_Handler.AccountCopyBillingToShipping(Trigger.new);
            //account_Trigger_Handler.AccountPhoneisRequired(Trigger.new);
        }
    }
    if(Trigger.isAfter){
        if(Trigger.isInsert){
            //account_Trigger_Handler.createContactonTheCreatedAccount(Trigger.new);
        }
        if(Trigger.isUpdate){
            account_Trigger_Handler.updatePhoneOnContact(Trigger.new,Trigger.old);
           // account_Trigger_Handler.relatedContactsPhoneButton(Trigger.new,Trigger.old);
        }
        
    }

}