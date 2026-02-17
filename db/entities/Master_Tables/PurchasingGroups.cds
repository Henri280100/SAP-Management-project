namespace Practice.Master_Tables;

entity PurchasingGroups {
    key Code        : String(3)  @title: 'Purchasing Group'  @Common.Label: 'Purchasing Group';
        Name        : String(60) @title: 'Name';
        Responsible : String(12) @title: 'Responsible'; // User ID of the responsible person for the purchasing group
}
