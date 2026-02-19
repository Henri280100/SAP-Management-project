namespace Practice.Transaction_Tables;

using {Practice.Master_Tables} from '../schema';
using {Practice.Transaction_Tables.InvoiceReceiptsItems} from './InvoiceReceiptsItems';

entity InvoiceReceipts {
    key InvoiceReceiptID : String(10);
    key FiscalYear       : String(4);
    key SupplierCode     : String(4);
    key CompanyCode      : String(4);
    key CurrencyCode     : String(3);
        DocumentDate     : Date;
        PostingDate      : Date;
        GrossAmount      : Decimal(15, 2);
        Reference        : String(16);
        Status           : String(1); // O = Open, P = Posted, C = Cancelled

        to_CurrencyCode  : Association to Master_Tables.Currency
                               on to_CurrencyCode.CurrencyCode = CurrencyCode;
        Items            : Composition of many InvoiceReceiptsItems
                               on Items.Header = $self;
        to_CompanyCode   : Association to Master_Tables.Company
                               on to_CompanyCode.CompanyCode = CompanyCode;
        to_SupplierCode  : Association to Master_Tables.Suppliers
                               on to_SupplierCode.SupplierCode = SupplierCode;
}
