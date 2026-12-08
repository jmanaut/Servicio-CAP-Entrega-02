sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/empresa/clientespagos/test/integration/pages/ClientesList.gen",
	"com/empresa/clientespagos/test/integration/pages/ClientesObjectPage.gen",
	"com/empresa/clientespagos/test/integration/pages/PagosObjectPage.gen"
], function (JourneyRunner, ClientesListGenerated, ClientesObjectPageGenerated, PagosObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/empresa/clientespagos') + '/test/flp.html#app-preview',
        pages: {
			onTheClientesListGenerated: ClientesListGenerated,
			onTheClientesObjectPageGenerated: ClientesObjectPageGenerated,
			onThePagosObjectPageGenerated: PagosObjectPageGenerated
        },
        async: true
    });

    return runner;
});

