namespace EXAM.db;
using { managed } from '@sap/cds/common';


entity SalesOrderApprovel: managed{
    key id : UUID;
    salesOrder : String;
    salesOrd : String;
    soldToparty : String;
    netvalue : String;
    currency : String;
    @assert.enum
    approvelStatus : String enum{
        Pending;
        Approved;
        Rejected
    };
    approvalComments : String;
    to_SO : Association to many A_SalesOrder on to_SO.SalesOrder = salesOrder;
}

entity A_SalesOrder{
        key SalesOrder : String;
        SalesOrderType : String;
        SalesOrganization : String;
        
        SalesDocApprovalStatus :String;
}

@odata.singleton @cds.persistence.skip
entity Configuration {
    key ID: String;
    isAdmin : Boolean;
}