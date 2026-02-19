namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.MaterialDocuments} from './MaterialDocuments';
using {Practice.Transaction_Tables.PurchaseOrders} from './PurchaseOrders';
using {Practice.Master_Tables} from '../schema';

entity MaterialDocumentItems {
    key ItemID                   : String(10)  @title: 'Item ID'            @Common.Label: 'Item ID';
    key MaterialCode             : String(5)   @title: 'Material Code'      @Common.Label: 'Material Code';
    key PlantCode                : String(4)   @title: 'Plant Code'         @Common.Label: 'Plant Code';
    key CurrencyCode             : String(3)   @title: 'Currency Code'      @Common.Label: 'Currency Code';
    key PurchaseOrderCode        : String(10)  @title: 'Purchase Order'     @Common.Label: 'Purchase Order';
    key MaterialDocumentCode     : String(10)  @title: 'Material Document'  @Common.Label: 'Material Document';
    key UnitCode                 : String(3)   @title: 'Unit of Measure'    @Common.Label: 'Unit of Measure';
        Quantity                 : Decimal(13, 3);
        MovementType             : String(3)   @title: 'Movement Type'      @Common.Label: 'Movement Type'; // E.g., '101' for Goods Receipt, '201' for Goods Issue
        Amount                   : Decimal(15, 2);
        POItemID                 : String(5)   @title: 'PO Item ID'         @Common.Label: 'PO Item ID';


        to_UnitCode              : Association to Master_Tables.UnitOfMeasures
                                       on to_UnitCode.UnitCode = $self.UnitCode;
        to_MaterialDocumentsCode : Association to MaterialDocuments
                                       on to_MaterialDocumentsCode.MaterialDocument = $self.MaterialDocumentCode;
        to_PurchaseOrderCode     : Association to PurchaseOrders
                                       on to_PurchaseOrderCode.PurchaseOrderID = $self.PurchaseOrderCode;
        to_MaterialCode          : Association to Master_Tables.MaterialModel
                                       on to_MaterialCode.MaterialCode = $self.MaterialCode;
        to_PlantCode             : Association to Master_Tables.Plants
                                       on to_PlantCode.PlantCode = $self.PlantCode;
        to_Currency              : Association to Master_Tables.Currency
                                       on to_Currency.CurrencyCode = $self.CurrencyCode;

}
