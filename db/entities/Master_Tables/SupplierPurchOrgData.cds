namespace Practice.Master_Tables;

using {Practice.Master_Tables.Suppliers} from './Suppliers';


entity SupplierPurchOrgData {
    key purchasingOrganization : String(4) @title: 'Purchasing Organization';
        supplier               : Association to Suppliers;

        purchasingGroup        : String(3);
        incoterms              : String(3);
        paymentTerms           : String(4);
}
