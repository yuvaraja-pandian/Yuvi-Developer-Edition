public class WorkingDayCalculator {
    
    /**
     * Calculates the fifth working day from the given date
     * @param inputDate The starting date
     * @return The date of the fifth working day (excluding Saturdays and Sundays)
     */
    
    public static Date getFifthWorkingDay(Date inputDate) {
        if (inputDate == null) {
            throw new IllegalArgumentException('Input date cannot be null');
        }
        
        Date currentDate = inputDate;
        Integer workingDaysCount = 0;
        
        // Loop until we count 5 working days
        while (workingDaysCount < 5) {
            // Move to the next day
            currentDate = currentDate.addDays(1);
            
            // Get the day of week (Sunday = 0, Monday = 1, ..., Saturday = 6)
            Datetime dt = Datetime.newInstance(currentDate.year(), currentDate.month(), currentDate.day());
            String dayOfWeek = dt.format('u'); // Returns 1-7 (Monday-Sunday)
            Integer dayNum = Integer.valueOf(dayOfWeek);
            
            // Check if it's a weekday (Monday=1 to Friday=5)
            if (dayNum >= 1 && dayNum <= 5) {
                workingDaysCount++;
            }
        }
        
        return currentDate;
    }


    
    
     //Alternative method using a different approach to check weekends
     
    public static Date getFifthWorkingDayAlt(Date inputDate) {
        if (inputDate == null) {
            throw new IllegalArgumentException('Input date cannot be null');
        }
        
        Date currentDate = inputDate;
        Integer workingDaysCount = 0;
        
        while (workingDaysCount < 5) {
            currentDate = currentDate.addDays(1);
            
            // Check if it's not Saturday or Sunday
            if (!isWeekend(currentDate)) {
                workingDaysCount++;
            }
        }
        
        return currentDate;
    }


    
    //Helper method to check if a date falls on weekend
 
    private static Boolean isWeekend(Date checkDate) {
        Datetime dt = Datetime.newInstance(checkDate.year(), checkDate.month(), checkDate.day());
        String dayOfWeek = dt.format('E'); // Returns day name (Mon, Tue, etc.)
        return (dayOfWeek == 'Sat' || dayOfWeek == 'Sun');
    }
}

// Example Usage:
// Date today = Date.today();
// Date fifthWorkingDay = WorkingDayCalculator.getFifthWorkingDay(today);
// System.debug('Fifth working day from ' + today + ' is: ' + fifthWorkingDay);