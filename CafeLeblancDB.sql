CREATE DATABASE CafeLeblancDB;
GO
USE CafeLeblancDB;
GO

CREATE TABLE roles
(
	roleID int identity(1,1) primary key, --primary key makes the numbers unique like student id or track no of an order
	roleName varchar(50) not null unique

);

CREATE TABLE staff
(
	staffId int identity(1,1) primary key,
	fullName varchar(50) not null,
	email varchar(50) not null unique,
	roleId int not null foreign key references roles(roleId),
	hireDate date not null
);

CREATE TABLE customers
(
	customerId int not null identity(1,1) primary key,
	fullName varchar(50) not null,
	email varchar(50) not null unique,
	phone varchar(20),
	loyaltyPoints int default 0
);

CREATE TABLE categories
(
	categoryId int not null identity(1,1) primary key,
	name varchar(50)  not null unique
);

CREATE TABLE menuItems
(
	itemId int not null identity(1,1) primary key,
	name varchar(50) not null,
	price decimal(10,2) check(price > 0),
	categoryId int not null foreign key references categories(categoryId),
	isAvailable bit default 1
);

CREATE TABLE  ingredients 
(
	ingredientId int not null identity(1,1) primary key,
	name varchar(50) not null unique,
	stockQty decimal(10,2) check(stockQty >= 0),
	unit varchar(20)
);

CREATE TABLE recipes
(
	itemId int foreign key references menuItems(itemId),
	ingredientId int foreign key references ingredients(ingredientId),
	quantityNeeded decimal(10,2) check(quantityNeeded > 0),
	primary key (itemId, ingredientId)
);

CREATE TABLE tables
(
	tableId int not null identity(1,1) primary key,
	tableCode varchar(20) not null unique,
	capacity int check(capacity > 0 and capacity <= 6),
	location varchar(50) 
);

CREATE TABLE orders
(
	orderId int not null identity(1,1) primary key,
	customerId int foreign key references customers(customerId),
	staffId int foreign key references staff(staffId),
	tableId int foreign key references tables(tableId),
	orderedAt date default getdate(),
	status bit check(status in (0,1))
);

CREATE TABLE orderItems
(
	orderId int foreign key references orders(orderId),
	itemId int foreign key references menuItems(itemId),
	quantity int check(quantity >0),
	unitPrice decimal(10,2) check(unitPrice >= 0),
	primary key(orderId, itemId)

);

CREATE TABLE payments
(
	paymentId int identity(1,1) primary key,
	orderId int foreign key references orders(orderId),
	amount decimal(10,2) check(amount >= 0),
	method varchar(20) not null check(method in ('Cash', 'Card')),
	paidAt date default getdate()
);
