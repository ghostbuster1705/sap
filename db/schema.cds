namespace sales;

using { managed, cuid, Currency } from '@sap/cds/common';

type OrderStatus : String enum {
  OPEN;
  IN_PROCESS;
  CLOSED;
  CANCELLED;
};

entity Customers : cuid, managed {
  customerNo : String(10) @mandatory;
  name       : String(111) @mandatory;
  region     : String(40);
  country    : String(3);
  industry   : String(60);
  orders     : Composition of many SalesOrders on orders.customer = $self;
}

entity Products : cuid, managed {
  sku         : String(30) @mandatory;
  name        : String(100) @mandatory;
  category    : String(60);
  unitPrice   : Decimal(15, 2) @mandatory;
  currency    : Currency default 'EUR';
  availability: Integer default 0;
}

@cds.persistence.journal
entity SalesOrders : cuid, managed {
  orderNo                : String(20) @mandatory;
  customer               : Association to Customers @mandatory;
  orderDate              : Date @mandatory;
  requestedDeliveryDate  : Date;
  currency               : Currency default 'EUR';
  grossAmount            : Decimal(15, 2) @mandatory;
  taxAmount              : Decimal(15, 2) default 0;
  status                 : OrderStatus default 'OPEN';
  items                  : Composition of many SalesOrderItems on items.order = $self;
}

@cds.persistence.journal
entity SalesOrderItems : cuid, managed {
  order      : Association to SalesOrders @mandatory;
  product    : Association to Products @mandatory;
  quantity   : Decimal(13, 3) @mandatory;
  unitPrice  : Decimal(15, 2) @mandatory;
  amount     : Decimal(15, 2) @mandatory;
}

@readonly
entity SalesByRegion as select from SalesOrders as so
  inner join Customers as c on c.ID = so.customer_ID {
    key c.region            as region,
    key so.currency         as currency,
    sum(so.grossAmount)     as grossAmount : Decimal(15, 2),
    count(so.ID)            as orderCount : Integer
  } group by c.region, so.currency;
