using MyService as service from '../../srv/SO-Service';
annotate service.SalesOrderApprovel with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'id',
                Value : id,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesOrder',
                Value : salesOrder,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesOrd',
                Value : salesOrd,
            },
            {
                $Type : 'UI.DataField',
                Label : 'soldToparty',
                Value : soldToparty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'netvalue',
                Value : netvalue,
            },
            {
                $Type : 'UI.DataField',
                Label : 'currency',
                Value : currency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvelStatus',
                Value : approvelStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvalComments',
                Value : approvalComments,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'S4HANA DATA',
            ID : 'S4HANADATA',
            Target : 'to_SO/@UI.LineItem#S4HANADATA',
        },],

    UI.Facets #se:[
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : 'to_SO/@UI.LineItem',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'id',
            Value : id,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesOrder',
            Value : salesOrder,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesOrd',
            Value : salesOrd,
        },
        {
            $Type : 'UI.DataField',
            Label : 'soldToparty',
            Value : soldToparty,
        },
        {
            $Type : 'UI.DataField',
            Label : 'netvalue',
            Value : netvalue,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Label : 'Accepted',
            Action:'MyService.approvaSalesOrder',
            Inline : true,
            UI.UpdateHidden : { $edmJson: {$Not: { $Path: '/CatalogService.EntityContainer/Configuration/isAdmin'} } },
        },
        {
            $Type : 'UI.DataFieldForAction',
            Label : 'Reject',
            Action:'MyService.rejectSalesOrder',
            Inline : true,
            UI.UpdateHidden : { $edmJson: {$Not: { $Path: '/CatalogService.EntityContainer/Configuration/isAdmin'} } },
        },
    ],
);


annotate service.A_SalesOrder with @(
        UI.LineItem : [
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrder',
                Value : SalesOrder,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrderType',
                Value : SalesOrderType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrganization',
                Value : SalesOrganization,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DistributionChannel',
                Value : DistributionChannel,
            },
            {
                $Type : 'UI.DataField',
                Label : 'OrganizationDivision',
                Value : OrganizationDivision,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesDocApprovalStatus',
                Value : currency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvelStatus',
                Value : SalesDocApprovalStatus,
            },
    
        ],
    UI.LineItem #S4HANADATA : [
        {
            $Type : 'UI.DataField',
            Value : SalesOrder,
            Label : 'SalesOrder',
        },
        {
            $Type : 'UI.DataField',
            Value : SalesOrderType,
            Label : 'SalesOrderType',
        },
    ],
    )