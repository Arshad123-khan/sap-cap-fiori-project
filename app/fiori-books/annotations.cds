using AdminService as service from '../../srv/admin-service';
using CatalogService from '../../srv/cat-service';

annotate service.Books with {
    author @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Authors',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : author_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'dateOfBirth',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'dateOfDeath',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'placeOfBirth',
            },
        ],
    }
};


annotate CatalogService.submitOrder with @(
  UI.ParameterDialog : [
    {
      $Type : 'UI.DataField',
      Value : 'quantity',
      Label : 'Quantity'
    }
  ]
);

// --- Main Book UI ---
annotate CatalogService.Books with @(
  UI: {
    Identification: [
      { Value: ID },
      { Value: title },
      { Value: author },
      { Value: stock },
      { Value: price },
      { Value: currency_code },
      {
      $Type : 'UI.DataFieldForAction',
      Action : 'CatalogService.submitOrder',
      Label : 'Order Book',
      InvocationGrouping : #Isolated
      }
    ],
    OperationAvailable : true,
    Facets: [
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Book Details',
        Target : '@UI.Identification'
      }
    ],
    LineItem: [
      { Value: title, Label: 'Title' },
      { Value: author, Label: 'Author' },
      { Value: stock, Label: 'Stock' },
      { Value: price, Label: 'Price' },
      { Value: currency_code, Label: 'Currency' },
      {
        $Type       : 'UI.DataFieldForAction',
        Action      : 'CatalogService.submitOrder',
        Label       : 'Submit Order',
        Inline      : true,
        Determining : true
      }
    ]
  }
);


