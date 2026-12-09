# Medical Wholesalers CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-medical-wholesaler)

**Category:** Industry Vertical  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
B2B medical supply distribution CRM tracking FDA/lot numbers, cold-chain compliance, hospital/clinic purchasing accounts, and wholesale order fulfillment.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Medical_Product__c`** (Medical Product): 4 custom fields
- **`Inventory_Lot__c`** (Inventory Lot): 5 custom fields
- **`Wholesale_Order__c`** (Wholesale Order): 4 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Medical Wholesalers CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `WholesaleOrderTrigger`, `WholesaleOrderTriggerHandler`, and `WholesaleOrderTriggerTest` (Prevents shipping a Wholesale Order if Order Total <= 0 or if Temp Log Verified is unchecked on Shipped status.)
- **Record-Triggered Flow:** Automated after-save Flow on `Inventory_Lot__c` (Flags Inventory Lots when Recall Flag is checked to halt downstream wholesale fulfillment.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Medical_Product {
        string Name
        text SKU_Code
        picklist FDA_Class
        checkbox Cold_Chain_Required
        currency Unit_Wholesale_Price
    }
    Inventory_Lot {
        string Name
        lookup Medical_Product
        text Lot_Number
        number Quantity_On_Hand
        date Expiration_Date
        checkbox Recall_Flag
    }
    Wholesale_Order {
        string Name
        lookup Inventory_Lot
        picklist Order_Status
        currency Order_Total
        checkbox Temp_Log_Verified
    }
    Medical_Product ||--o{ Inventory_Lot : "Medical Product"
    Inventory_Lot ||--o{ Wholesale_Order : "Inventory Lot"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-medical-wholesaler.git
cd sf-crm-medical-wholesaler
sf org create scratch -f config/project-scratch-def.json -a sf-crm-medical-wholesaler -d 14
sf project deploy start -o sf-crm-medical-wholesaler
sf org assign permset -n sf_crm_medical_wholesaler_Admin -o sf-crm-medical-wholesaler
sf data import tree -p data/sample-data-plan.json -o sf-crm-medical-wholesaler
sf apex run test -n WholesaleOrderTriggerTest -r human -o sf-crm-medical-wholesaler
sf org open -o sf-crm-medical-wholesaler
```
