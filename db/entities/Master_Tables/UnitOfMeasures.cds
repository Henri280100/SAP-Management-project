namespace Practice.Master_Tables;


entity UnitOfMeasures {
    key code    : String(3);
        name    : localized String(25);
        isoCode : String(3); // ISO 3-letter code
}
