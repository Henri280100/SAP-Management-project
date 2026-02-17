namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.PurchaseOrders} from './PurchaseOrders';
using {Practice.Master_Tables} from '../schema';

entity PurchaseOrderItems {
        Header          : Association to PurchaseOrders;
    key ItemID          : String(10)  @title: 'Item ID'  @Common.Label: 'Item ID';
        Material        : Association to Master_Tables.MaterialModel;
        QuantityOrdered : Decimal(13, 3);
        Unit            : Association to Master_Tables.UnitOfMeasures;
        NetPrice        : Decimal(12, 2);
        Currency        : Association to Master_Tables.Currency;
        Plant           : Association to Master_Tables.Plants;
        StorageLocation : String(4);
        DeliveryDate    : DateTime;
}