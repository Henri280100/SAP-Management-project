namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.InvoiceReceipts} from './InvoiceReceipts';
using {Practice.Transaction_Tables.PurchaseOrders} from './PurchaseOrders';
using {Practice.Master_Tables} from '../schema';

entity InvoiceReceiptsItems {
    key ItemID        : String(10);
        Header        : Association to InvoiceReceipts;
        PurchaseOrder : Association to PurchaseOrders;
        POItemID      : String(10);
        Quantity      : Decimal(13, 6);
        Amount        : Decimal(15, 2);
        Currency      : Association to Master_Tables.Currency;
}
