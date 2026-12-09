@IsTest
private class WholesaleOrderTriggerTest {
    @IsTest
    static void testValidInsert() {
        Wholesale_Order__c rec = new Wholesale_Order__c(Name = 'Test WholesaleOrder Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        Wholesale_Order__c inserted = [SELECT Id, Name FROM Wholesale_Order__c WHERE Id = :rec.Id];
        System.assertEquals('Test WholesaleOrder Record', inserted.Name, 'Record should insert cleanly.');
    }
}
