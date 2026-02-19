namespace Practice.Master_Tables;


entity Suppliers {
    key SupplierID   : String(5);
    key SupplierCode : String(4);
        SupplierName : String(100);
        ContactName  : String(100);
        Address      : String(200);
        City         : String(50);
        PostalCode   : String(10);
        Country      : String(50);
        Phone        : String(25);

}
