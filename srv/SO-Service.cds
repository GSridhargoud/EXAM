using EXAM.db from '../db/Schema';

service MyService {

        // @(restrict:
        //     [{grand:'*',to:'Manager'},
        //     {grand:'*',to:'Employee'}]
        // )
        entity SalesOrderApprovel as projection on db.SalesOrderApprovel
        actions{
            action approvaSalesOrder() returns SalesOrderApprovel;
            action rejectSalesOrder() returns SalesOrderApprovel;
        };
        entity A_SalesOrder as projection on db.A_SalesOrder
}
