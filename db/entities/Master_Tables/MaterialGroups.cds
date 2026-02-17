namespace Practice.Master_Tables;

entity MaterialGroups {
    key Code        : String(9)  @title: 'Material Group'  @Common.Label: 'Material Group';
        Description : String(60) @title: 'Description';
        Name        : String(60) @title: 'Name';
}
