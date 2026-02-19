sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"invoicemonitorui/test/integration/pages/FlaggedInvoicesList",
	"invoicemonitorui/test/integration/pages/FlaggedInvoicesObjectPage"
], function (JourneyRunner, FlaggedInvoicesList, FlaggedInvoicesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('invoicemonitorui') + '/test/flpSandbox.html#invoicemonitorui-tile',
        pages: {
			onTheFlaggedInvoicesList: FlaggedInvoicesList,
			onTheFlaggedInvoicesObjectPage: FlaggedInvoicesObjectPage
        },
        async: true
    });

    return runner;
});

