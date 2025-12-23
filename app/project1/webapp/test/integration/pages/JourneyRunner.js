sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ust/exam/project1/test/integration/pages/SalesOrderApprovelList",
	"ust/exam/project1/test/integration/pages/SalesOrderApprovelObjectPage",
	"ust/exam/project1/test/integration/pages/A_SalesOrderObjectPage"
], function (JourneyRunner, SalesOrderApprovelList, SalesOrderApprovelObjectPage, A_SalesOrderObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ust/exam/project1') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderApprovelList: SalesOrderApprovelList,
			onTheSalesOrderApprovelObjectPage: SalesOrderApprovelObjectPage,
			onTheA_SalesOrderObjectPage: A_SalesOrderObjectPage
        },
        async: true
    });

    return runner;
});

