namespace Practice.Master_Tables;

using {managed} from '@sap/cds/common';


entity Plants : managed {
    key CompanyCode : String(4)             @title: 'Company Code' @Common.Label: 'Company';
    key PlantCode   : String(5)             @title: 'Plant Code'  @Common.Label: 'Plant';
        PlantName   : String(60)  @title: 'Plant Name';
        
        // Additional fields can be added as needed
        Location    : String(100);
        IsActive    : Boolean default true;
}
