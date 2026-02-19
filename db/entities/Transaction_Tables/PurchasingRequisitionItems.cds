namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';
using {Practice.Transaction_Tables.PurchasingRequisitions} from './PurchaseRequisitions';

entity PurchaseRequisitionItems {
    key ItemID                   : String(10)      @title: 'Item ID'           @Common.Label: 'Item ID';

    key RequisitionCode            : String(10)      @title: 'Requisition ID'    @Common.Label: 'Requisition ID';
    key MaterialCode             : String(18)      @title: 'Material Code'     @Common.Label: 'Material Code';
    key PlantCode                : String(4)       @title: 'Plant Code'        @Common.Label: 'Plant Code';
    key CurrencyCode             : String(3)       @title: 'Currency Code'     @Common.Label: 'Currency Code';
    key StorageLocation          : String(10)      @title: 'Storage Location'  @Common.Label: 'Storage Location';
        Quantity                 : Decimal(13, 3)  @title: 'Quantity'          @Common.Label: 'Quantity';
        Unit                     : Association to Master_Tables.UnitOfMeasures;
        DeliveryDate             : Date            @title: 'Delivery Date'     @Common.Label: 'Delivery Date';
        EstimatedPrice           : Decimal(19, 3)  @title: 'Estimated Price'   @Common.Label: 'Estimated Price';

        to_StorageLocation       : Association to Master_Tables.StorageLocations
                                       on  to_StorageLocation.StorageLocation = StorageLocation
                                       and to_StorageLocation.PlantCode       = PlantCode;
        to_Currency              : Association to Master_Tables.Currency
                                       on to_Currency.CurrencyCode = CurrencyCode;

        to_Plant                 : Association to Master_Tables.Plants
                                       on to_Plant.PlantCode = PlantCode;
        to_PurchasingRequisition : Association to PurchasingRequisitions
                                       on to_PurchasingRequisition.RequisitionCode = RequisitionCode;

        to_Material              : Association to Master_Tables.MaterialModel
                                       on to_Material.MaterialCode = MaterialCode;
}
