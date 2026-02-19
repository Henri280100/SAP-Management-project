namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.MaterialDocumentItems} from './MaterialDocumentItems';

entity MaterialDocuments {
    key MaterialDocument         : String(10)  @title: 'Material Document'   @Common.Label: 'Material Document';
    key FiscalYear               : String(4);
    key MaterialDocumentItems    : String(10);
        PostingDate              : Date        @title: 'Posting Date'        @Common.Label: 'Posting Date';
        DocumentDate             : Date        @title: 'Document Date'       @Common.Label: 'Document Date';
        MovementType             : String(3)   @title: 'Movement Type'       @Common.Label: 'Movement Type'; // E.g., '101' for Goods Receipt, '201' for Goods Issue
        CreatedBy                : String(12)  @title: 'Created By'          @Common.Label: 'Created By';
        ReferenceDocument        : String(10)  @title: 'Reference Document'  @Common.Label: 'Reference Document';
        ReferenceCategory        : String(1)   @title: 'Reference Category'  @Common.Label: 'Reference Category'; // E.g., P for Purchase Order, R for Requisition
        to_MaterialDocumentItems : Association to MaterialDocumentItems
                                       on to_MaterialDocumentItems.MaterialDocumentCode = $self.MaterialDocument;
}
