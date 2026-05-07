sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'ns.customerdep',
            componentId: 'BusinessDocumentsList',
            contextPath: '/BusinessDocuments'
        },
        CustomPageDefinitions
    );
});