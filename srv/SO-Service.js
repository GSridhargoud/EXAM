const cds = require('@sap/cds');

const {executeHttpRequest} = require('@sap-cloud-sdk/http-client');
const { UPDATE, SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(function(){
    const { SalesOrderApprovel , A_SalesOrder} = this.entities;
    this.on("READ",A_SalesOrder,async(req)=>{
        
        
        const responce = await executeHttpRequest(
            {destinationName : "S4HANA"},
            {method : "GET",url:"/A_SalesOrder"}
        )
        const data = responce.data.d.results;
        return data.map(r=>({
            SalesOrder : r.SalesOrder,
        SalesOrderType : r.SalesOrderType,
        SalesOrganization : r.SalesOrganization,
        DistributionChannel : r.DistributionChannel, 
        OrganizationDivision : r.OrganizationDivision, 
        SalesDocApprovalStatus : r.SalesDocApprovalStatus 
        }))
    })

    this.on("approvaSalesOrder",async(req)=>{
        const { id } = req.params[0];
        const data = await SELECT.one.from(SalesOrderApprovel).where({id});
        if (data.approvelStatus === 'Approved'){
            req.reject(400,"The status is alredy Approved")
        }
        else{
            await UPDATE(SalesOrderApprovel)
            .set({approvelStatus:'Approved'}).
            where({id})

        }

        // const pay={
        //     SalesOrderType : req.data.salesOrd,
        //     SalesOrganization : "OR",
        //     SalesDocApprovalStatus :req.data.approvelStatus
        // }
        // const responce = await executeHttpRequest(
        //     {destinationName : "S4HANA"},
        //     {method : "POST",url:"/A_SalesOrder",
        //         data:pay,
        //         headers : {
        //             "X-REQUESTED-WITH":"XMLHttpRequest",
        //             "Content-Type":"application/json"
        //         }   
        //     }
        // )
        // console.log(responce);
        return SELECT.one.from(SalesOrderApprovel).where({id});
    })
    this.on("rejectSalesOrder",async(req)=>{
        const { id } = req.params[0];
        const data = await SELECT.one.from(SalesOrderApprovel).where({id});
        console.log(data);
        if (data.approvelStatus === 'Approved'){
            req.reject(400,"The status is alredy Approved can't be changed")
        }
        else{
            await UPDATE(SalesOrderApprovel)
            .set({approvelStatus:'Rejected'}).
            where({id})
        }
        const respoce = {
            SalesDocApprovalStatus:req.approvelStatus
        }
        
        return SELECT.one.from(SalesOrderApprovel).where({id});
    })

    this.on('READ', 'Configuration', async req => {
    req.reply({
        isAdmin: req.user.is('Manager') //admin is the role, which for example is also used in @requires annotation
    });
});

})