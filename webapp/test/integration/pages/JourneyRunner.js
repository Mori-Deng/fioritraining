sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"hidenoauthbtn/test/integration/pages/HeaderList",
	"hidenoauthbtn/test/integration/pages/HeaderObjectPage"
], function (JourneyRunner, HeaderList, HeaderObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('hidenoauthbtn') + '/test/flp.html#app-preview',
        pages: {
			onTheHeaderList: HeaderList,
			onTheHeaderObjectPage: HeaderObjectPage
        },
        async: true
    });

    return runner;
});

