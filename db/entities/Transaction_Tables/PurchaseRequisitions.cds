namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.PurchaseRequisitionItems} from './PurchasingRequisitionItems';
using {Practice.Master_Tables} from '../schema';

entity PurchasingRequisitions {
    key RequisitionCode             : String(10)  @title: 'Requisition ID'    @Common.Label: 'Requisition ID';
    key PlantCode                   : String(4)   @title: 'Plant Code'        @Common.Label: 'Plant Code';
    key CompanyCode                 : String(4)   @title: 'Company Code'      @Common.Label: 'Company Code';
    key PurchasingGroup             : String(4)   @title: 'Purchasing Group'  @Common.Label: 'Purchasing Group';
        // Additional fields for tracking the requisition
        // This can be updated with User management app later to link with actual user IDs
        RequestedBy                 : String(12)  @title: 'Requested By'      @Common.Label: 'Requested By';
        CreationDate                : DateTime    @title: 'Creation Date';
        DeliveryDate                : DateTime    @title: 'Delivery Date';
        OverallStatus               : String(1)   @title: 'Overall Status'; // E.g., 'N' for New, 'P' for Processed, 'C' for Completed

        to_PurchasingGroup          : Association to Master_Tables.PurchasingGroups
                                          on to_PurchasingGroup.Code = PurchasingGroup;
        to_PurchaseRequisitionItems : Composition of many PurchaseRequisitionItems
                                          on to_PurchaseRequisitionItems.RequisitionCode = $self.RequisitionCode;
        to_Plant                    : Association to Master_Tables.Plants
                                          on to_Plant.PlantCode = PlantCode;
        to_Company                  : Association to Master_Tables.Company
                                          on to_Company.CompanyCode = CompanyCode;
}
