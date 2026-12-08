using { Northwind as external } from './external/Northwind';

service NorthwindService {

  @readonly
  entity Products as projection on external.Products {
    ProductID,
    ProductName,
    UnitPrice,
    UnitsInStock
  };

  @readonly
  entity Categories as projection on external.Categories {
    CategoryID,
    CategoryName,
    Description
  };
}