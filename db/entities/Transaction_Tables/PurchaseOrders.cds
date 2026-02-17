namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';
using {Practice.Transaction_Tables.PurchaseOrderItems} from './PurchaseOrderItems';
using {Practice.Transaction_Tables.PurchaseOrderHistory} from './PurchaseOrderHistory';

entity PurchaseOrders {
    key PurchaseOrderID        : String(10)                              @title: 'Purchase Order ID'  @Common.Label: 'Purchase Order ID';
        Plant                  : Association to Master_Tables.Plants;
        Company                : Association to Master_Tables.Company;
        Supplier               : Association to Master_Tables.Suppliers  @title: 'Supplier / Vendor'  @Common.Label: 'Supplier';
        PurchasingOrganization : String(4)                               @title: 'Purchasing Organization';
        PurchasingGroup        : String(4)                               @title: 'Purchasing Group';
        DocumentDate           : DateTime                                @title: 'Document Date';
        CreationDate           : DateTime                                @title: 'Creation Date';
        ExpectedDeliveryDate   : DateTime                                @title: 'Expected Delivery Date';
        OverallStatus          : String(1)                               @title: 'Overall Status'; // E.g., 'N' for New, 'P' for Processed, 'C' for Completed
        Currency               : Association to Master_Tables.Currency;
        Items                  : Composition of many PurchaseOrderItems
                                     on Items.Header = $self;
        History                : Composition of many PurchaseOrderHistory
                                     on History.PurchaseOrder = $self;
}
