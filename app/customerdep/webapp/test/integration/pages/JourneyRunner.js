sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ns/customerdep/test/integration/pages/BusinessDocumentsList",
	"ns/customerdep/test/integration/pages/BusinessDocumentsObjectPage"
], function (JourneyRunner, BusinessDocumentsList, BusinessDocumentsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ns/customerdep') + '/test/flp.html#app-preview',
        pages: {
			onTheBusinessDocumentsList: BusinessDocumentsList,
			onTheBusinessDocumentsObjectPage: BusinessDocumentsObjectPage
        },
        async: true
    });

    return runner;
});

