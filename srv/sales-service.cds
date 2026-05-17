using { sales as db } from '../db/schema';

service SalesService @(path: '/sales') {
  entity Customers       as projection on db.Customers;
  entity Products        as projection on db.Products;
  entity SalesOrders     as projection on db.SalesOrders;
  entity SalesOrderItems as projection on db.SalesOrderItems;

  @readonly
  entity SalesByRegion   as projection on db.SalesByRegion;
}
