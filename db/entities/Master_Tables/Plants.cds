namespace Practice.Master_Tables;

using {Practice.Master_Tables.Company} from './Company';
using {managed} from '@sap/cds/common';


type PlantCode : String(5);

entity Plants : managed {
    key PlantCode   : PlantCode             @title: 'Plant Code'  @Common.Label: 'Plant';
        CompanyCode : Association to Company;
        // Descriptions (multi-language support via localized)
        PlantName   : localized String(60)  @title: 'Plant Name';
        Description : localized String(255) @title: 'Description';

        // Additional fields can be added as needed
        Location    : String(100);
        IsActive    : Boolean default true;
}
