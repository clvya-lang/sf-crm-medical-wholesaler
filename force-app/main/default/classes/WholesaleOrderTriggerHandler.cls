/**
 * @description Handler class for WholesaleOrderTrigger
 * Enforces data quality and business rules for Medical Wholesalers CRM.
 */
public with sharing class WholesaleOrderTriggerHandler {
    public static void validateRecords(List<Wholesale_Order__c> records) {
        for (Wholesale_Order__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for Wholesale_Order__c.');
            }
        }
    }
}
