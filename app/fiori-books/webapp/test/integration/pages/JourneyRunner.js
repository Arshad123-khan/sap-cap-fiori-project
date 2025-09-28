sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"sap/capire/bookshop/fioribooks/test/integration/pages/BooksList",
	"sap/capire/bookshop/fioribooks/test/integration/pages/BooksObjectPage"
], function (JourneyRunner, BooksList, BooksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('sap/capire/bookshop/fioribooks') + '/test/flp.html#app-preview',
        pages: {
			onTheBooksList: BooksList,
			onTheBooksObjectPage: BooksObjectPage
        },
        async: true
    });

    return runner;
});

