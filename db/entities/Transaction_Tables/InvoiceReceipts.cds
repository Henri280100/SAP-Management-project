namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';
using {Practice.Transaction_Tables.InvoiceReceiptsItems} from './InvoiceReceiptsItems';

entity InvoiceReceipts {
    key InvoiceReceiptID : String(10);
    key FiscalYear       : String(4);
        Supplier         : Association to Master_Tables.Suppliers;
        Company          : Association to Master_Tables.Company;
        DocumentDate     : Date;
        PostingDate      : Date;
        GrossAmount      : Decimal(15, 2);
        Currency         : Association to Master_Tables.Currency;
        Reference        : String(16);
        Status           : String(1); // O = Open, P = Posted, C = Cancelled
        Items            : Composition of many InvoiceReceiptsItems
                               on Items.Header = $self;
}
