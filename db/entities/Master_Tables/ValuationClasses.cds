namespace Practice.Master_Tables;

using {Practice.Master_Tables.MaterialTypes} from './MaterialTypes';

entity ValuationClasses {
    key Code             : String(4)  @title: 'Valuation Class'  @Common.Label: 'Valuation Class';
    key MaterialTypeCode : String(4)  @title: 'Material Type'    @Common.Label: 'Material Type';
        Name             : String(60) @title: 'Name';
        to_MaterialType  : Association to MaterialTypes
                               on to_MaterialType.MaterialCode = $self.MaterialTypeCode;
}
