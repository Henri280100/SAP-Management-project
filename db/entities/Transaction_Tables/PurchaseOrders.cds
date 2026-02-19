namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';
using {Practice.Transaction_Tables.PurchaseOrderItems} from './PurchaseOrderItems';
using {Practice.Transaction_Tables.PurchaseOrderHistory} from './PurchaseOrderHistory';

entity PurchaseOrders {
    key PurchaseOrderID           : String(10)  @title: 'Purchase Order ID'  @Common.Label: 'Purchase Order ID';
    key PlantCode                 : String(4)   @title: 'Plant Code'         @Common.Label: 'Plant Code';
    key CompanyCode               : String(4)   @title: 'Company Code';
    key SupplierCode              : String(4)   @title: 'Supplier Code'      @Common.Label: 'Supplier Code';
    key CurrencyCode              : String(3)   @title: 'Currency Code'      @Common.Label: 'Currency Code';
    key PurchasingGroupCode       : String(4);
    key PurchasingOrganization    : String(4)   @title: 'Purchasing Organization';
        DocumentDate              : DateTime    @title: 'Document Date';
        CreationDate              : DateTime    @title: 'Creation Date';
        ExpectedDeliveryDate      : DateTime    @title: 'Expected Delivery Date';
        OverallStatus             : String(1)   @title: 'Overall Status'; // E.g., 'N' for New, 'P' for Processed, 'C' for Completed

        to_PurchasingOrganization : Association to Master_Tables.PurchasingOrganizations
                                        on to_PurchasingOrganization.PurchasingOrg = PurchasingOrganization;
        Currency                  : Association to Master_Tables.Currency
                                        on Currency.CurrencyCode = CurrencyCode;
        Items                     : Composition of many PurchaseOrderItems
                                        on Items.Header = $self;
        History                   : Composition of many PurchaseOrderHistory
                                        on History.PurchaseOrderCode = $self.PurchaseOrderID;
        to_PurchasingGroupCode    : Association to Master_Tables.PurchasingGroups
                                        on to_PurchasingGroupCode.Code = PurchasingGroupCode;
        to_Plant                  : Association to Master_Tables.Plants
                                        on to_Plant.PlantCode = PlantCode;
        to_CompanyCode            : Association to Master_Tables.Company
                                        on to_CompanyCode.CompanyCode = CompanyCode;
        to_SupplierCode           : Association to Master_Tables.Suppliers
                                        on to_SupplierCode.SupplierCode = SupplierCode;
}
