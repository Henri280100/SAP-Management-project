using PracticeService as service from '../../services';


annotate service.MaterialModel with {
    CompanyCode @(
        Common.Label                   : 'Company Code',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Company',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: CompanyCode,
                ValueListProperty: 'CompanyCode'
            }, ],
            Label         : 'Company Code'
        },
        Common.ValueListWithFixedValues: false
    );
    PlantCode   @(
        Common.Label                   : 'Plant Code',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Plants',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: PlantCode,
                ValueListProperty: 'PlantCode'
            }, ],
            Label         : 'Plant Code'
        },
        Common.ValueListWithFixedValues: false
    );
    CurrencyCode @(
        Common.Label                   : 'Currency',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Currency',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: CurrencyCode,
                ValueListProperty: 'CurrencyCode'
            }, ],
            Label         : 'Currency'
        },
        Common.ValueListWithFixedValues: false
    );
};
