namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';
using {Practice.Transaction_Tables.PurchasingRequisitions} from './PurchaseRequisitions';

entity PurchaseRequisitionItems {
    key ItemID          : String(10)      @title: 'Item ID'           @Common.Label: 'Item ID';
        Header          : Association to PurchasingRequisitions;
        Material        : Association to Master_Tables.MaterialModel;
        Quantity        : Decimal(13, 3)  @title: 'Quantity'          @Common.Label: 'Quantity';
        Unit            : Association to Master_Tables.UnitOfMeasures;
        DeliveryDate    : Date            @title: 'Delivery Date'     @Common.Label: 'Delivery Date';
        Plant           : Association to Master_Tables.Plants;
        StorageLocation : String(10)      @title: 'Storage Location'  @Common.Label: 'Storage Location';
        EstimatedPrice  : Decimal(13, 2)  @title: 'Estimated Price'   @Common.Label: 'Estimated Price';
        Currency        : Association to Master_Tables.Currency;
}
