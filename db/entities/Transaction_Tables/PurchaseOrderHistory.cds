namespace Practice.Transaction_Tables;

using {Practice.Transaction_Tables.PurchaseOrders} from './PurchaseOrders';
using {Practice.Master_Tables} from '../schema';

entity PurchaseOrderHistory {
    key PurchaseOrderHistory : String(10);
    key PurchaseOrderCode    : String(10);
    key Currency             : String(3);
        HistoryCategory      : String(20)      @title: 'History Category'        @Common.Label: 'History Category'; // E.g., 'Status Change', 'Quantity Change', 'Price Change'
        PostingDate          : Date            @title: 'Posting Date'            @Common.Label: 'Posting Date';
        Quantity             : Decimal(13, 3)  @title: 'Quantity'                @Common.Label: 'Quantity';
        Amount               : Decimal(15, 2)  @title: 'Amount'                  @Common.Label: 'Amount';
        MaterialDocument     : String(10)      @title: 'Material Document'       @Common.Label: 'Material Document';
        MaterialDocumentYear : String(4)       @title: 'Material Document Year'  @Common.Label: 'Material Document Year';

        to_PurchaseOrderCode : Association to PurchaseOrders
                                   on to_PurchaseOrderCode.PurchaseOrderID = $self.PurchaseOrderCode;
        to_CurrencyCode      : Association to Master_Tables.Currency
                                   on to_CurrencyCode.CurrencyCode = $self.Currency;
}
