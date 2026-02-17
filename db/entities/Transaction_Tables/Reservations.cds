namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';

entity Reservations {
    key ReservationID   : String(10);
        Material        : Association to Master_Tables.MaterialModel;
        Plant           : Association to Master_Tables.Plants;
        StorageLocation : String(4);
        Quantity        : Decimal(13, 6);
        MovementType    : String(3) default '101'; // e.g., 101 for goods receipt, 201 for goods issue
        Unit            : Association to Master_Tables.UnitOfMeasures;
        RequirementDate : Date;
        ReservedFor     : String(12); // e.g., Cost Center, Sales Order, etc.
        Status          : String(1); // O = Open, C = Completed, X = Cancelled
}