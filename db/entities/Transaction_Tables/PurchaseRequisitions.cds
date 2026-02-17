namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.PurchaseRequisitionItems} from './PurchasingRequisitionItems';
using {Practice.Master_Tables} from '../schema';

entity PurchasingRequisitions {
    key RequisitionID   : String(10)  @title: 'Requisition ID'  @Common.Label: 'Requisition ID';
        Plant           : Association to Master_Tables.Plants;
        Company         : Association to Master_Tables.Company;
        RequestedBy     : String(12)  @title: 'Requested By'    @Common.Label: 'Requested By';
        CreationDate    : DateTime    @title: 'Creation Date';
        DeliveryDate    : DateTime    @title: 'Delivery Date';
        PurchasingGroup : String(4)   @title: 'Purchasing Group';
        OverallStatus   : String(1)  @title: 'Overall Status'; // E.g., 'N' for New, 'P' for Processed, 'C' for Completed
        Items           : Composition of many PurchaseRequisitionItems
                              on Items.Header = $self;
}
