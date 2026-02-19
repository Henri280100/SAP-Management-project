namespace Practice.Master_Tables;

using {Practice.Master_Tables.Company} from './Company';

type PurchasingOrg : String(4);


entity PurchasingOrganizations {
    key PurchasingOrg  : PurchasingOrg  @title: 'Purchasing Organization'  @Common.Label: 'Purchasing Organization';
        Name           : String(60)     @title: 'Name';
        CompanyCode    : String(4)      @title: 'Company Code';
        to_CompanyCode : Association to Company
                             on to_CompanyCode.CompanyCode = $self.CompanyCode;
}
