namespace Practice.Master_Tables;

using {Practice.Master_Tables.Suppliers} from './Suppliers';
using {Practice.Master_Tables.PurchasingGroups} from './PurchasingGroups';
entity SupplierPurchOrgData {
    key SupplierPurchOrgCode   : String(4)  @title: 'Supplier-Purchasing Org Code'  @Common.Label: 'Supplier-Purchasing Org Code';
    key SupplierCode           : String(4)  @title: 'Supplier Code';
    key PurchasingGroupCode    : String(3);
        incoterms              : String(3);
        paymentTerms           : String(4);

        to_PurchasingGroupCode : Association to PurchasingGroups
                                     on to_PurchasingGroupCode.Code = $self.PurchasingGroupCode;

        to_Supplier            : Association to Suppliers
                                     on to_Supplier.SupplierCode = $self.SupplierCode;
}
