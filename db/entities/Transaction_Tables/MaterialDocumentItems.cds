namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.MaterialDocuments} from './MaterialDocuments';
using {Practice.Transaction_Tables.PurchaseOrders} from './PurchaseOrders';
using {Practice.Master_Tables} from '../schema';

entity MaterialDocumentItems {
    key ItemID        : String(10)                     @title: 'Item ID'         @Common.Label: 'Item ID';
        Material      : Association to Master_Tables.MaterialModel;
        Plant         : Association to Master_Tables.Plants;
        Quantity      : Decimal(13, 3);
        Unit          : Association to Master_Tables.UnitOfMeasures;
        MovementType  : String(3)                      @title: 'Movement Type'   @Common.Label: 'Movement Type'; // E.g., '101' for Goods Receipt, '201' for Goods Issue
        Amount        : Decimal(15, 2);
        Currency      : Association to Master_Tables.Currency;
        PurchaseOrder : Association to PurchaseOrders  @title: 'Purchase Order'  @Common.Label: 'Purchase Order';
        Header        : Association to MaterialDocuments;
        POItemID      : String(5)                      @title: 'PO Item ID'      @Common.Label: 'PO Item ID';

}
