trigger Lead_Triggers on Lead (before insert ,before update) {
    
    if(Trigger.isbefore){
        if(Trigger.isInsert){
            Lead_Triggers_Handler.EmailToEmailHistoryIsInsert(Trigger.new);
        }
        if(Trigger.isUpdate){
            Lead_Triggers_Handler.EmailToEmailHistoryIsUpdate(Trigger.new,Trigger.old);
        }
    }

}