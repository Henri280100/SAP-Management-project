namespace Practice.Master_Tables;


entity Suppliers {
    key SupplierID   : String(5);
    key SupplierCode : String(4);
        SupplierName : localized String(100);
        ContactName  : localized String(100);
        Address      : localized String(200);
        City         : localized String(50);
        PostalCode   : String(10);
        Country      : String(50);
        Phone        : String(25);

}
