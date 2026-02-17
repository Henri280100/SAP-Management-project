namespace Practice.Master_Tables;

using {Practice.Master_Tables.MaterialTypes} from './MaterialTypes';

entity ValuationClasses {
    key Code       : String(4)  @title: 'Valuation Class'  @Common.Label: 'Valuation Class';
        Name        : String(60) @title: 'Name';
        MaterialType : Association to MaterialTypes;
}