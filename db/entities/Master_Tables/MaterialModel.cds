namespace Practice.Master_Tables;

using {Practice.Master_Tables.UnitOfMeasures} from './UnitOfMeasures';
using {Practice.Master_Tables.ProductCategories} from './ProductCategories';
using {Country} from '@sap/cds/common';

type ProductID         : String(5);
type ProductTypeCode   : String(4);
type MaterialGroupCode : String(9);
type BaseUnitOfMeasure : String(3);
type Weight            : Decimal(19, 6);
type Volume            : Decimal(19, 6);


entity MaterialModel {
    key ProductID              : ProductID             @title: 'Product ID'  @Common.Label: 'Material';

        ProductType            : ProductTypeCode       @title                           : 'Material Type';
        MaterialGroup          : MaterialGroupCode     @title                           : 'Material Group';

        // Descriptions (multi-language support via localized)
        ProductName            : localized String(60)  @title                           : 'Product Name';
        Description            : localized String(255) @title                           : 'Description';

        // Base / Sales / Purchasing units
        BaseUnit               : Association to UnitOfMeasures
                                                       @Common.FieldControl             : #Mandatory;
        SalesUnit              : Association to UnitOfMeasures;
        PurchaseUnit           : Association to UnitOfMeasures;

        // Weight & Dimensions (common in MM / Logistics)
        NetWeight              : Weight                @Semantics.quantity.unitOfMeasure: baseUnit;
        GrossWeight            : Weight                @Semantics.quantity.unitOfMeasure: baseUnit;
        Volume                 : Volume                @Semantics.quantity.unitOfMeasure: 'CBM';

        // Valuation / Accounting relevant
        @Semantics.amount.currencyCode: 'valuationCurrency'
        StandardPrice          : Decimal(12, 2);
        ValuationCurrency      : String(3);

        // Inventory flags
        IsBatchManaged         : Boolean default false @title                           : 'Batch Management';
        IsSerialNumberManaged  : Boolean default false @title                           : 'Serial Number Management';
        IsSplitValuationActive : Boolean default false @title                           : 'Split Valuation';

        // Plant/Storage location level data can be added via composition if needed
        // plantData                   : Composition of many PlantData on plantData.product = $self;

        // Additional common fields
        IndustrySector         : String(1); // e.g., M = Mechanical engineering
        ProductCategory        : Association to ProductCategories;
        CountryOfOrigin        : Country;

        // Status / lifecycle
        isActive               : Boolean default true;
        deletionFlag           : Boolean default false;
}
