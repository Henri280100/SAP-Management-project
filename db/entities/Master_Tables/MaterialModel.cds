namespace Practice.Master_Tables;

using {Practice.Master_Tables.UnitOfMeasures} from './UnitOfMeasures';
using {Practice.Master_Tables.ProductCategories} from './ProductCategories';
using {Practice.Master_Tables.Company} from './Company';
using {Practice.Master_Tables.Plants} from './Plants';
using {Practice.Master_Tables.Currency} from './Currency';
using {Country} from '@sap/cds/common';

type MaterialCode      : String(5);
type ProductTypeCode   : String(4);
type MaterialGroupCode : String(9);
type BaseUnitOfMeasure : String(3);
type Weight            : Decimal(19, 6);
type Volume            : Decimal(19, 6);

entity MaterialModel {
    key MaterialCode           : MaterialCode          @title: 'Material Code'  @Common.Label: 'Material';
    key CompanyCode            : String(4)             @title: 'Company Code'   @Common.Label: 'Company Code';
    key PlantCode              : String(4)             @title: 'Plant Code'     @Common.Label: 'Plant Code';
    key FiscalYear             : String(4)             @title: 'Fiscal Year'    @Common.Label: 'Fiscal Year';
    key CurrencyCode           : String(3)             @title: 'Currency Code'  @Common.Label: 'Currency';

        ProductType            : ProductTypeCode       @title                           : 'Material Type';
        MaterialGroup          : MaterialGroupCode     @title                           : 'Material Group';
        MaterialName           : String(60)            @title                           : 'Material Name';
        Description            : String(255)           @title                           : 'Description';
        BaseUnit               : Association to UnitOfMeasures
                                                       @Common.FieldControl             : #Mandatory;
        SalesUnit              : Association to UnitOfMeasures;
        PurchaseUnit           : Association to UnitOfMeasures;
        NetWeight              : Weight                @Semantics.quantity.unitOfMeasure: baseUnit;
        GrossWeight            : Weight                @Semantics.quantity.unitOfMeasure: baseUnit;
        Volume                 : Volume                @Semantics.quantity.unitOfMeasure: 'CBM';
        Price                  : Decimal(19, 3);
        IsBatchManaged         : Boolean default false @title                           : 'Batch Management';
        IsSerialNumberManaged  : Boolean default false @title                           : 'Serial Number Management';
        IsSplitValuationActive : Boolean default false @title                           : 'Split Valuation';
        IndustrySector         : String(1); // e.g., M = Mechanical engineering
        ProductCategoryCode    : String(10);
        to_ProductCategoryCode : Association to ProductCategories
                                     on to_ProductCategoryCode.ProductCategoryCode = $self.ProductCategoryCode;
        CountryOfOrigin        : Country;
        isActive               : Boolean default true;
        deletionFlag           : Boolean default false;
        to_CompanyCode         : Association to Company
                                     on to_CompanyCode.CompanyCode = $self.CompanyCode;
        to_PlantCode           : Association to Plants
                                     on to_PlantCode.PlantCode = $self.PlantCode;
        to_CurrencyCode        : Association to Currency
                                     on to_CurrencyCode.CurrencyCode = $self.CurrencyCode;
}
