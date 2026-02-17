namespace Practice.Master_Tables;

entity MaterialTypes {
    key MaterialCode : String(4)  @title: 'Material Type'  @Common.Label: 'Material Type';
        Description  : String(60) @title: 'Description';
        Name         : String(60) @title: 'Name';
}
