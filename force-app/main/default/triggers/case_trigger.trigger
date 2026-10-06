trigger case_trigger on Case (before update, after update) {
    if(trigger.isBefore){
        if(trigger.isUpdate){
            Case_Trigger_Handler.setPriorityasMedium(Trigger.new,Trigger.old);
        }
       }
        
    }