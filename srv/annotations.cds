using SalesService as service from './sales-service';

annotate service.SalesOrders with @(
  UI.HeaderInfo: {
    TypeName: 'Sales Order',
    TypeNamePlural: 'Sales Orders',
    Title: {
      $Type: 'UI.DataField',
      Value: orderNo
    },
    Description: {
      $Type: 'UI.DataField',
      Value: customer.name
    }
  },
  UI.SelectionFields: [orderNo, customer_ID, status, orderDate, requestedDeliveryDate],
  UI.LineItem: [
    {
      $Type: 'UI.DataField',
      Label: 'Order',
      Value: orderNo
    },
    {
      $Type: 'UI.DataField',
      Label: 'Customer',
      Value: customer.name
    },
    {
      $Type: 'UI.DataField',
      Label: 'Region',
      Value: customer.region
    },
    {
      $Type: 'UI.DataField',
      Label: 'Order Date',
      Value: orderDate
    },
    {
      $Type: 'UI.DataField',
      Label: 'Status',
      Value: status
    },
    {
      $Type: 'UI.DataField',
      Label: 'Gross Amount',
      Value: grossAmount
    }
  ],
  UI.Identification: [
    {
      $Type: 'UI.DataField',
      Label: 'Order Number',
      Value: orderNo
    },
    {
      $Type: 'UI.DataField',
      Label: 'Customer',
      Value: customer.name
    },
    {
      $Type: 'UI.DataField',
      Label: 'Requested Delivery Date',
      Value: requestedDeliveryDate
    },
    {
      $Type: 'UI.DataField',
      Label: 'Gross Amount',
      Value: grossAmount
    }
  ],
  UI.FieldGroup #General: {
    Data: [
      {
        $Type: 'UI.DataField',
        Label: 'Order Number',
        Value: orderNo
      },
      {
        $Type: 'UI.DataField',
        Label: 'Customer',
        Value: customer.name
      },
      {
        $Type: 'UI.DataField',
        Label: 'Status',
        Value: status
      },
      {
        $Type: 'UI.DataField',
        Label: 'Order Date',
        Value: orderDate
      },
      {
        $Type: 'UI.DataField',
        Label: 'Requested Delivery Date',
        Value: requestedDeliveryDate
      },
      {
        $Type: 'UI.DataField',
        Label: 'Tax Amount',
        Value: taxAmount
      },
      {
        $Type: 'UI.DataField',
        Label: 'Gross Amount',
        Value: grossAmount
      }
    ]
  },
  UI.Facets: [
    {
      $Type: 'UI.ReferenceFacet',
      Label: 'General',
      Target: '@UI.FieldGroup#General'
    },
    {
      $Type: 'UI.ReferenceFacet',
      Label: 'Items',
      Target: 'items/@UI.LineItem'
    }
  ]
);

annotate service.SalesOrderItems with @(
  UI.LineItem: [
    {
      $Type: 'UI.DataField',
      Label: 'Product',
      Value: product.name
    },
    {
      $Type: 'UI.DataField',
      Label: 'Quantity',
      Value: quantity
    },
    {
      $Type: 'UI.DataField',
      Label: 'Unit Price',
      Value: unitPrice
    },
    {
      $Type: 'UI.DataField',
      Label: 'Amount',
      Value: amount
    }
  ]
);

annotate service.SalesByRegion with @(
  Aggregation.ApplySupported: {
    Transformations: ['aggregate', 'groupby', 'filter', 'topcount', 'bottomcount'],
    GroupableProperties: [region, currency],
    AggregatableProperties: [
      {
        $Type: 'Aggregation.AggregatablePropertyType',
        Property: grossAmount
      },
      {
        $Type: 'Aggregation.AggregatablePropertyType',
        Property: orderCount
      }
    ]
  },
  UI.Chart #GrossByRegion: {
    ChartType: #Column,
    Dimensions: [region],
    DimensionAttributes: [
      {
        $Type: 'UI.ChartDimensionAttributeType',
        Dimension: region,
        Role: #Category
      }
    ],
    Measures: [grossAmount],
    MeasureAttributes: [
      {
        $Type: 'UI.ChartMeasureAttributeType',
        Measure: grossAmount,
        Role: #Axis1
      }
    ]
  },
  UI.PresentationVariant #GrossByRegion: {
    Text: 'Gross Revenue by Region',
    Visualizations: ['@UI.Chart#GrossByRegion'],
    SortOrder: [
      {
        $Type: 'Common.SortOrderType',
        Property: grossAmount,
        Descending: true
      }
    ]
  },
  UI.SelectionPresentationVariant #GrossByRegion: {
    Text: 'Gross Revenue by Region',
    PresentationVariant: '@UI.PresentationVariant#GrossByRegion'
  }
);
