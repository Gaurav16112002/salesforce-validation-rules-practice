public with sharing class CricketController {

    @AuraEnabled(cacheable=true)
    public static List<Cricketer__c> getCricketerList() {

        return [
            SELECT Id, Name, Image_URL__c, Runs__c, Age__c, Nationality__c
            FROM Cricketer__c
            LIMIT 100
        ];
    }
}