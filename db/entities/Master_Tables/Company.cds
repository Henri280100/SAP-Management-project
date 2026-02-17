namespace Practice.Master_Tables;

entity Company {
    key CompanyID   : String(5);
    key CompanyCode : String(4);
        CompanyName : localized String(100);
        Address     : localized String(200);
        City        : String(50);
        PostalCode  : String(10);
        Country     : String(50);
        Phone       : String(25);
}
