namespace Practice.Master_Tables;

entity Currency {
    key CurrencyCode : String(3)   @title: 'Currency Code'    @Common.Label: 'Currency Code';
        Name         : String(60)  @title: 'Currency Name'    @Common.Label: 'Currency Name';
}
