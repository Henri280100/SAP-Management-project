namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';

entity Reservations {
    key ReservationID   : String(10);
    key FiscalYear      : String(4);
    key MaterialCode    : String(18);
    key PlantCode       : String(4);
        StorageLocation : String(4);
        Quantity        : Decimal(13, 6);
        MovementType    : String(3) default '101'; // e.g., 101 for goods receipt, 201 for goods issue
        Unit            : Association to Master_Tables.UnitOfMeasures;
        RequirementDate : Date;
        ReservedFor     : String(12); // e.g., Cost Center, Sales Order, etc.
        Status          : String(1); // O = Open, C = Completed, X = Cancelled
        
        to_Material     : Association to Master_Tables.MaterialModel
                              on to_Material.MaterialCode = MaterialCode;
        to_Plant        : Association to Master_Tables.Plants
                              on to_Plant.PlantCode = PlantCode;
}
