sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'ust.exam.project1',
            componentId: 'SalesOrderApprovelObjectPage',
            contextPath: '/SalesOrderApprovel'
        },
        CustomPageDefinitions
    );
});