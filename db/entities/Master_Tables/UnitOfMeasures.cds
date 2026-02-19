namespace Practice.Master_Tables;


entity UnitOfMeasures {
    key UnitCode : String(3);
        UnitName : String(25);
        ISOCode      : String(3); // ISO 3-letter code
}
