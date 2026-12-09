/**
 * @description Domain trigger for Wholesale_Order__c (Medical Wholesalers CRM)
 * Rule: Prevents shipping a Wholesale Order if Order Total <= 0 or if Temp Log Verified is unchecked on Shipped status.
 */
trigger WholesaleOrderTrigger on Wholesale_Order__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        WholesaleOrderTriggerHandler.validateRecords(Trigger.new);
    }
}
