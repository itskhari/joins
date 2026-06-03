-- 1. List the product id, product name, unit price and category name of all products.
-- Order by category name and within that, by product name.
SELECT
	p.ProductID,
    p.ProductName,
    p.UnitPrice,
    c.CategoryName
FROM
	Products AS p
    JOIN Categories AS c ON (p.categoryid = c.categoryid)
ORDER BY
	CategoryName, ProductName;
    
-- 2. List the product id, product name, unit price and supplier name of all products
-- that cost more than $75. Order by product name.
SELECT 
	p.ProductID,
    p.ProductName,
    p.UnitPrice,
    s.CompanyName
FROM
	Products AS p
    JOIN Suppliers AS s ON (p.supplierid = s.supplierid)
WHERE
	UnitPrice > 75
ORDER BY
	ProductName;
    
-- 3. List the product id, product name, unit price, category name, and supplier name
-- of every product. Order by product name.
SELECT 
	p.ProductId,
    p.ProductName,
    p.UnitPrice,
    c.CategoryName,
    s.CompanyName
FROM
	Products AS p
    JOIN Categories AS c ON (p.categoryid = c.categoryid)
    JOIN Suppliers AS s ON (p.supplierid = s.supplierid)
ORDER BY
	ProductName;
    
-- 4. What is the product name(s) and categories of the most expensive products?
-- HINT: Find the max price in a subquery and then use that in your more complex
-- query that joins products with categories.
SELECT
	p.ProductName,
    p.UnitPrice,
    c.CategoryName
FROM 
	Products AS p
    JOIN Categories AS c ON (p.categoryid = c.categoryid)
WHERE 
	UnitPrice = (SELECT
	MAX(UnitPrice)
FROM
	Products);
    
-- 5. List the order id, ship name, ship address, and shipping company name of every
-- order that shipped to Germany.
SELECT
	o.OrderId,
    o.ShipName,
    o.ShipAddress,
    o.ShipCountry,
    s.CompanyName
FROM
	Orders AS o
    JOIN Shippers AS s ON (o.shipvia = s.shipperid)
WHERE 
	ShipCountry = "Germany";
    
-- 6. List the order id, order date, ship name, ship address of all orders that ordered
-- "Sasquatch Ale"?
SELECT
	o.OrderID,
    o.OrderDate,
    o.ShipName,
    o.ShipAddress,
    p.ProductName
    
FROM
	Orders AS o
    JOIN `order details` AS od ON (o.orderid = od.orderid)
    JOIN Products AS p ON (od.productid = p.productid)
WHERE
	ProductName = "Sasquatch Ale";