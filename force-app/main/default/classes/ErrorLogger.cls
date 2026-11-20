public with sharing class ErrorLogger {

    public static void logError(
        String className,
        String methodName,
        String errorMessage,
        String recordId
    ) {

        try {

            Eror_Log__c log = new Eror_Log__c();

            log.Class_Name__c = className;
            log.Method_Name__c = methodName;
            log.error_massage__c = errorMessage;
            log.Record_Id__c = recordId;
            log.looged_date__c = System.now();

            insert log;

        } catch (Exception ex) {

            System.debug(
                'Error while logging exception: ' + ex.getMessage()
            );
        }
    }
}