using {Practice.Master_Tables as Master_Tables} from '../db/entities/schema';
using {Practice.Transaction_Tables as Transaction_Tables} from '../db/entities/schema';


@imp: 'srv/handlers/services.js'
service PracticeService {
    // MASTER MANAGEMENT ENTITIES PROJECTIONS
    entity Company                  as projection on Master_Tables.Company;
    entity Plants                   as projection on Master_Tables.Plants;
    entity MaterialModel            as projection on Master_Tables.MaterialModel;
    entity UnitOfMeasures           as projection on Master_Tables.UnitOfMeasures;
    entity ProductCategories        as projection on Master_Tables.ProductCategories;
    entity Suppliers                as projection on Master_Tables.Suppliers;
    entity SupplierPurchOrgData     as projection on Master_Tables.SupplierPurchOrgData;
    entity PurchasingGroups         as projection on Master_Tables.PurchasingGroups;
    entity Currency                 as projection on Master_Tables.Currency;
    entity MaterialGroups           as projection on Master_Tables.MaterialGroups;
    entity MaterialTypes            as projection on Master_Tables.MaterialTypes;
    entity StorageLocations         as projection on Master_Tables.StorageLocations;
    entity ValuationClasses         as projection on Master_Tables.ValuationClasses;

    // TRANSACTION ENTITIES PROJECTIONS
    entity InvoiceReceipts          as projection on Transaction_Tables.InvoiceReceipts;
    entity InvoiceReceiptsItems     as projection on Transaction_Tables.InvoiceReceiptsItems;
    entity MaterialDocuments        as projection on Transaction_Tables.MaterialDocuments;
    entity MaterialDocumentItems    as projection on Transaction_Tables.MaterialDocumentItems;
    entity PurchaseOrders           as projection on Transaction_Tables.PurchaseOrders;
    entity PurchaseOrderHistory     as projection on Transaction_Tables.PurchaseOrderHistory;
    entity PurchaseOrderItems       as projection on Transaction_Tables.PurchaseOrderItems;
    entity PurchaseRequisitionItems as projection on Transaction_Tables.PurchaseRequisitionItems;
    entity PurchasingRequisitions   as projection on Transaction_Tables.PurchasingRequisitions;
    entity Reservations             as projection on Transaction_Tables.Reservations;

    // ACTIONS
    // ────────────────────────────────────────────────
    // ACTIONS – MaterialModel Management (Existing + Expanded)
    // ────────────────────────────────────────────────
    action activateMaterialModel(materialID: String)                          returns Boolean;
    action deactivateMaterialModel(materialID: String)                        returns Boolean;
    action deleteMaterialData(materialID: String)                             returns Boolean;
    action addMaterialData()                                                  returns MaterialModel;

    action uploadMaterialExcel(companyCode: String,
                               plant: String,
                               fileName: String,
                               fileContent: LargeBinary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )                                                                         returns many MaterialModel;

    action downloadMaterialExcel(companyCode: String,
                                 plant: String,
                                 fileName: String)                            returns Binary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

    action getMaterialData(companyCode: String,
                           plant: String)                                     returns many MaterialModel;

    // New: Edit (update) action for MaterialModel
    action editMaterialModel(materialID: String)                              returns MaterialModel;

    // ────────────────────────────────────────────────
    // ACTIONS – Suppliers Management (New)
    // ────────────────────────────────────────────────
    action createSupplier()                                                   returns Suppliers;
    action getSupplier(supplierID: String)                                    returns Suppliers;
    action editSupplier(supplierID: String)                                   returns Suppliers;
    action deleteSupplier(supplierID: String)                                 returns Boolean;
    action activateSupplier(supplierID: String)                               returns Boolean;
    action deactivateSupplier(supplierID: String)                             returns Boolean;

    action uploadSuppliersExcel(companyCode: String,
                                purchasingOrg: String,
                                fileName: String,
                                fileContent: LargeBinary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )                                                                         returns many Suppliers;

    action downloadSuppliersExcel(companyCode: String,
                                  purchasingOrg: String,
                                  fileName: String)                           returns Binary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

    // ────────────────────────────────────────────────
    // ACTIONS – Purchase Requisitions Management (New + Existing Pattern)
    // ────────────────────────────────────────────────
    action createPurchaseRequisition()                                        returns PurchasingRequisitions;
    action getPurchaseRequisition(prNumber: String)                           returns PurchasingRequisitions;
    action editPurchaseRequisition(prNumber: String)                          returns PurchasingRequisitions;
    action deletePurchaseRequisition(prNumber: String)                        returns Boolean;
    action approvePurchaseRequisition(prNumber: String)                       returns Boolean; // MM approval workflow
    action releasePurchaseRequisition(prNumber: String)                       returns Boolean; // Release for PO creation
    action checkBudgetForRequisition(prNumber: String)                        returns Boolean; // Budget commitment check (Budget + FI integration)

    action uploadRequisitionsExcel(companyCode: String,
                                   plant: String,
                                   fileName: String,
                                   fileContent: LargeBinary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )                                                                         returns many PurchasingRequisitions;

    action downloadRequisitionsExcel(companyCode: String,
                                     plant: String,
                                     fileName: String)                        returns Binary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

    // ────────────────────────────────────────────────
    // ACTIONS – Purchase Orders Management (Existing + Expanded)
    // ────────────────────────────────────────────────
    action createPurchaseOrder()                                              returns PurchaseOrders;
    action getPurchaseOrder(poNumber: String)                                 returns PurchaseOrders;
    action editPurchaseOrder(poNumber: String)                                returns PurchaseOrders;
    action deletePurchaseOrder(poNumber: String)                              returns Boolean;
    action approvePurchaseOrder(poNumber: String)                             returns Boolean;
    action releasePurchaseOrder(poNumber: String)                             returns Boolean;
    action cancelPurchaseOrder(poNumber: String)                              returns Boolean;
    action checkBudgetForOrder(poNumber: String)                              returns Boolean; // Budget commitment (Budget + FI)

    action uploadPurchaseOrdersExcel(companyCode: String,
                                     purchasingOrg: String,
                                     fileName: String,
                                     fileContent: LargeBinary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )                                                                         returns many PurchaseOrders;

    action downloadPurchaseOrdersExcel(companyCode: String,
                                       purchasingOrg: String,
                                       fileName: String)                      returns Binary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

    // ────────────────────────────────────────────────
    // ACTIONS – Goods Receipts / Material Documents (New)
    // ────────────────────────────────────────────────
    action createGoodsReceipt(poNumber: String)                               returns MaterialDocuments; // Post GR against PO
    action getMaterialDocument(materialDocNumber: String, fiscalYear: String) returns MaterialDocuments;
    action cancelGoodsReceipt(materialDocNumber: String, fiscalYear: String)  returns Boolean; // Reversal (e.g., 102 movement)
    action postFinancialForReceipt(materialDocNumber: String)                 returns Boolean; // FI posting integration
    action checkBudgetForReceipt(materialDocNumber: String)                   returns Boolean; // Actuals update in Budget

    // ────────────────────────────────────────────────
    // ACTIONS – Invoice Receipts Management (New)
    // ────────────────────────────────────────────────
    action createInvoiceReceipt(poNumber: String)                             returns InvoiceReceipts; // Invoice verification (MIRO-like)
    action getInvoiceReceipt(invoiceNumber: String, fiscalYear: String)       returns InvoiceReceipts;
    action editInvoiceReceipt(invoiceNumber: String, fiscalYear: String)      returns InvoiceReceipts;
    action deleteInvoiceReceipt(invoiceNumber: String, fiscalYear: String)    returns Boolean;
    action postInvoice(invoiceNumber: String)                                 returns Boolean; // FI posting (park/post)
    action cancelInvoice(invoiceNumber: String)                               returns Boolean; // Reversal
    action checkBudgetForInvoice(invoiceNumber: String)                       returns Boolean; // Budget actuals (Budget + FI)

    action uploadInvoicesExcel(companyCode: String,
                               supplierID: String,
                               fileName: String,
                               fileContent: LargeBinary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )                                                                         returns many InvoiceReceipts;

    action downloadInvoicesExcel(companyCode: String,
                                 supplierID: String,
                                 fileName: String)                            returns Binary @Core.MediaType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

    // ────────────────────────────────────────────────
    // ACTIONS – Reservations / Inventory Management (New)
    // ────────────────────────────────────────────────
    action createReservation(materialID: String, plant: String)               returns Reservations;
    action getReservation(reservationNumber: String)                          returns Reservations;
    action cancelReservation(reservationNumber: String)                       returns Boolean;

    // ────────────────────────────────────────────────
    // ACTIONS – Budget and FI Cross-Integrations (New – High-Level)
    // ────────────────────────────────────────────────
    action checkOverallBudget(companyCode: String, fiscalYear: String)        returns Decimal(15, 2); // Available budget query
    action commitBudgetForDocument(docType: String, docNumber: String)        returns Boolean; // Commit funds (e.g., for PR/PO)
    action releaseBudgetCommitment(docType: String, docNumber: String)        returns Boolean; // Reduce commitment after GR/Invoice
    action postFinancialDocument(docType: String, docNumber: String)          returns Boolean; // Generic FI posting (e.g., for MM-FI sync)

    // Additional actions for other entities (e.g., Company, Plants, etc.) can be defined similarly following the patterns above.
    action getDisplayCurrencyByCompany(oFilter: String)                       returns Currency;
}
