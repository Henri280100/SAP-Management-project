namespace Practice.Master_Tables;

using {Practice.Master_Tables.Plants} from './Plants';
using {managed} from '@sap/cds/common';


type StorageLocation : String(4);

entity StorageLocations : managed {
    key StorageLocation : StorageLocation @title: 'Storage Location';
        Name            : String(60)      @title: 'Name';
        PlantCode       : String(4)       @title: 'Plant Code';
        Plant           : Association to Plants
                              on Plant.PlantCode = $self.PlantCode;
}
