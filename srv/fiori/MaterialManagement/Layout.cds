using PracticeService as service from '../../services';


annotate service.MaterialModel with @(UI.SelectionFields: [
    CompanyCode,
    Plants,
    FiscalYear,
    CurrencyCode
]);

annotate service.MaterialModel with {
    CompanyCode @UI.SelectionMode: #Single;
    PlantCode   @UI.SelectionMode: #Single;
    FiscalYear  @UI.SelectionMode: #Single;
    CurrencyCode @UI.SelectionMode: #Single;
};
