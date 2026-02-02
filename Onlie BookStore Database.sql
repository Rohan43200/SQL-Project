-- Create Database
CREATE DATABASE OnlineBookstore;
USE OnlineBookstore;

-- 1. Author Table
CREATE TABLE Author (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- 2. Publisher Table
CREATE TABLE Publisher (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL,
    website VARCHAR(255)
);

-- 3. Category Table
CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- 4. Customer Table
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    address VARCHAR(255),
    city VARCHAR(50)
);

-- 5. Book Table
CREATE TABLE Book (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    author_id INT,
    category_id INT,
    publisher_id INT,
    FOREIGN KEY (author_id) REFERENCES Author(author_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id),
    FOREIGN KEY (publisher_id) REFERENCES Publisher(publisher_id)
);

-- 6. Order Table
CREATE TABLE `Order` (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

-- 7. Order Item Table
CREATE TABLE Order_Item (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    book_id INT,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES `Order`(order_id) ,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- 8. Payment Table
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_method ENUM('Credit Card','Debit Card','UPI','Net Banking','Cash on Delivery'),
    amount DECIMAL(10,2) NOT NULL,
    payment_status ENUM('Pending','Completed','Failed') ,
    FOREIGN KEY (order_id) REFERENCES `Order`(order_id)
);

-- 9. Review Table
CREATE TABLE Review (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    customer_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

-- 10. Promotion Table
CREATE TABLE Promotion (
    promotion_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    code VARCHAR(50) UNIQUE,
    discount_value DECIMAL(5,2),
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- 11. Shipment Table
CREATE TABLE Shipment (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    shipment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    delivery_date DATETIME,
    tracking_number VARCHAR(100) UNIQUE,
    carrier VARCHAR(100),
    shipment_status ENUM('Processing','In Transit','Delivered','Returned') DEFAULT 'Processing',
    FOREIGN KEY (order_id) REFERENCES `Order`(order_id)
);

-- 12. Price Log Table (Track price changes of books)
CREATE TABLE Price_Log (
    price_log_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- 13. Inventory Table (Real-time inventory tracking)
CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    stock_level INT NOT NULL,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- 14. Stock Change Log Table (Track stock movements)
CREATE TABLE Stock_Change_Log (
    stock_change_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    quantity INT NOT NULL,
    change_date DATETIME,
    remarks VARCHAR(255),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

INSERT INTO Category (category_name) VALUES
('Fiction'),
('Science and Technology'),
('History'),
('Biography'),
('Self Help'),
('Fantasy'),
('Mystery'),
('Romance'),
('Adventure'),
('Children'),
('Poetry'),
('Drama'),
('Horror'),
('Travel'),
('Philosophy');

INSERT INTO Author (author_name, country) VALUES
('John Smith', 'USA'),
('Amit Sharma', 'India'),
('Emily Johnson', 'UK'),
('Carlos Mendez', 'Mexico'),
('Yuki Tanaka', 'Japan'),
('Fatima Ali', 'Pakistan'),
('David Lee', 'Canada'),
('Olga Ivanova', 'Russia'),
('Chen Wei', 'China'),
('Liam O’Connor', 'Ireland'),
('Sofia Rossi', 'Italy'),
('Hans Müller', 'Germany'),
('Pierre Dubois', 'France'),
('Ahmed Hassan', 'Egypt'),
('Grace Williams', 'Australia');

INSERT INTO Publisher (publisher_name, website) VALUES
('Penguin Books', 'www.penguin.com'),
('HarperCollins', 'www.harpercollins.com'),
('Random House', 'www.randomhouse.com'),
('Oxford Press', 'www.oxford.com'),
('Cambridge Press', 'www.cambridge.com'),
('Macmillan', 'www.macmillan.com'),
('Pearson', 'www.pearson.com'),
('Bloomsbury', 'www.bloomsbury.com'),
('Rupa Publications', 'www.rupabooks.com'),
('Simon & Schuster', 'www.simonandschuster.com'),
('Scholastic', 'www.scholastic.com'),
('Hachette', 'www.hachette.com'),
('Vintage Books', 'www.vintage.com'),
('Sage Publishing', 'www.sagepub.com'),
('Elsevier', 'www.elsevier.com');

INSERT INTO Customer (first_name, last_name, email, phone, address, city) VALUES
('Ravi', 'Kumar', 'ravi@example.com', '9999990001', 'MG Road', 'Delhi'),   -- will purchase 7+ books
('Priya', 'Sharma', 'priya@example.com', '9999990002', 'Park Street', 'Kolkata'), -- pending 30 days
('Arun', 'Mehta', 'arun@example.com', '9999990003', 'Marine Drive', 'Mumbai'), -- spent 10000+
('Sneha', 'Patel', 'sneha@example.com', '9999990004', 'Brigade Road', 'Bangalore'), -- 3 orders
('Rahul', 'Verma', 'rahul@example.com', '9999990005', 'Anna Nagar', 'Chennai'),
('Neha', 'Rao', 'neha@example.com', '9999990006', 'Sector 18', 'Noida'),
('Amit', 'Das', 'amit@example.com', '9999990007', 'Salt Lake', 'Kolkata'),
('Karan', 'Singh', 'karan@example.com', '9999990008', 'MG Road', 'Pune'),
('Sunita', 'Joshi', 'sunita@example.com', '9999990009', 'Civil Lines', 'Jaipur'),
('Anil', 'Yadav', 'anil@example.com', '9999990010', 'Patel Nagar', 'Lucknow'),
('Rohit', 'Nair', 'rohit@example.com', '9999990011', 'MG Road', 'Kochi'),
('Pooja', 'Bansal', 'pooja@example.com', '9999990012', 'Ring Road', 'Ahmedabad'),
('Suresh', 'Pillai', 'suresh@example.com', '9999990013', 'MG Road', 'Trivandrum'),
('Geeta', 'Kapoor', 'geeta@example.com', '9999990014', 'Old City', 'Hyderabad'),
('Ajay', 'Kulkarni', 'ajay@example.com', '9999990015', 'Civil Lines', 'Nagpur');

INSERT INTO Book (book_name, price, stock_quantity, author_id, category_id, publisher_id) VALUES
('Midnight Journey', '500', '20', '1', '1', '1'),     -- Special book
('The Science Explorer', '1200', '50', '2', '2', '2'), -- Science & Tech
('Life of a Genius', '600', '1000', '3', '4', '3'),   -- 1000 copies sold
('The Last Copy', '400', '3', '4', '1', '4'),         -- stock < 5
('Never Purchased Book', '300', '15', '5', '5', '5'), -- never purchased
('World History', '800', '25', '6', '3', '6'),
('Love & Dreams', '450', '10', '7', '8', '7'),
('Hidden Secrets', '700', '15', '8', '7', '8'),
('Future Tech', '1500', '30', '9', '2', '9'),
('Dark Forest', '550', '12', '10', '6', '10'),
('Legends of India', '950', '20', '11', '3', '11'),
('Space Odyssey', '2000', '8', '12', '2', '12'),
('Whispers in the Wind', '350', '40', '13', '1', '13'),
('Ocean Tales', '400', '22', '14', '10', '14'),
('The Thinker’s Guide', '650', '18', '15', '15', '15');
INSERT INTO `Order` (customer_id, order_date, total_amount) VALUES
('1','2024-01-01','1000');

INSERT INTO `Order` (customer_id, order_date, total_amount) VALUES
('1', '2025-06-01', '3500'),  -- Ravi Order 1
('1', '2025-06-10', '3000'),  -- Ravi Order 2
('1', '2025-06-20', '4000'),  -- Ravi Order 3 (Ravi has 3 orders, 7+ books)
('2', '2025-07-01', '2000'),  -- Priya (pending 30 days)
('3', '2025-07-15', '15000'), -- Arun spent >10000
('4', '2025-07-20', '2500'),  -- Sneha Order 1
('4', '2025-07-25', '1800'),  -- Sneha Order 2
('4', '2025-08-01', '2200'),  -- Sneha Order 3 (Sneha placed 3 orders)
('5', '2025-08-05', '1200'),
('6', '2025-08-07', '1400'),
('7', '2025-08-10', '1600'),
('8', '2025-08-12', '1750'),
('9', '2025-08-15', '800'),
('10', '2025-08-18', '950'),
('11', '2025-08-20', '1500');
INSERT INTO Order_Item (order_id, book_id, quantity, total_amount) VALUES
('16','1','2','1000');

INSERT INTO Order_Item (order_id, book_id, quantity, total_amount) VALUES
('1', '1', '2', '1000'),   -- Midnight Journey
('1', '2', '2', '2400'),
('2', '4', '5', '3000'),   -- Life of a Genius
('3', '4', '995', '597000'), -- Total 1000 copies sold
('4', '3', '2', '1600'),
('5', '2', '10', '12000'), -- Arun spent big
('6', '6', '1', '400'),    -- Low stock book
('7', '7', '2', '900'),
('8', '8', '3', '2100'),
('9', '9', '1', '1500'),
('10', '10', '2', '1100'),
('11', '11', '1', '950'),
('12', '12', '2', '4000'),
('13', '13', '1', '350'),
('14', '14', '2', '800'),
('15', '15', '3', '1950');
set sql_safe_updates=0;

INSERT INTO Payment (order_id, payment_method, amount, payment_status) VALUES
('1', 'Credit Card', '3500', 'Completed'),
('2', 'UPI', '3000', 'Completed'),
('3', 'Net Banking', '597000', 'Completed'),
('4', 'Debit Card', '2000', 'Pending'), -- Priya’s pending for 30 days
('5', 'Credit Card', '15000', 'Completed'),
('6', 'UPI', '2500', 'Completed'),
('7', 'Credit Card', '1800', 'Completed'),
('8', 'Cash on Delivery', '2200', 'Completed'),
('9', 'Net Banking', '1200', 'Completed'),
('10', 'UPI', '1400', 'Completed'),
('11', 'Credit Card', '1600', 'Completed'),
('12', 'Debit Card', '1750', 'Completed'),
('13', 'UPI', '800', 'Completed'),
('14', 'Credit Card', 950, 'Completed'),
('15', 'Net Banking', '2000', 'Completed');

INSERT INTO Review (book_id, customer_id, rating, comments) VALUES
('1', '1', '5', 'Amazing story!'),
('2', '2', '4', 'Good science details'),
('4', '1', '5', 'Life-changing book'),
('3', '3', '4', 'Very detailed'),
('6', '4', '3', 'Average'),
('7', '5', '5', 'Loved it'),
('8', '6', '4', 'Great mystery'),
('9', '7', '5', 'Fascinating'),
('10', '8', '4', 'Nice suspense'),
('11', '9', '5', 'Informative'),
('12', '10', '4', 'Exciting'),
('13', '11', '3', 'Okay'),
('14', '12', '5', 'Beautifully written'),
('15', '13', '4', 'Helpful guide'),
('2', '14', '5', 'Superb book');

INSERT INTO Promotion (book_id, code, discount_value, start_date, end_date) VALUES
('1', 'MIDNIGHT10', '10.00', '2025-06-01', '2025-06-30'),
('2', 'SCI20', '20.00', '2025-07-01', '2025-07-31'),
('3', 'HIST5', '5.00', '2025-07-01', '2025-07-31'),
('4', 'GENIUS15', '15.00', '2025-08-01', '2025-08-31'),
('6', 'LASTCOPY25', '25.00', '2025-08-01', '2025-08-31'),
('7', 'LOVE10', '10.00', '2025-08-01', '2025-08-31'),
('8', 'SECRET15', '15.00', '2025-08-01', '2025-08-31'),
('9', 'TECH20', '20.00', '2025-08-01', '2025-08-31'),
('10', 'FOREST5', '5.00', '2025-08-01', '2025-08-31'),
('11', 'INDIA10', '10.00', '2025-08-01', '2025-08-31'),
('12', 'SPACE15', '15.00', '2025-08-01', '2025-08-31'),
('13', 'WIND10', '10.00', '2025-08-01', '2025-08-31'),
('14', 'OCEAN5', '5.00', '2025-08-01', '2025-08-31'),
('15', 'THINK20', '20.00', '2025-08-01', '2025-08-31'),
('5', 'NEVERUSED', 50.00, '2025-06-01', '2025-12-31'); -- Book never purchased

INSERT INTO Shipment (order_id, shipment_date, delivery_date, tracking_number, carrier, shipment_status) VALUES
('1', '2025-06-02', '2025-06-05', 'TRK1001', 'FedEx', 'Delivered'),
('2', '2025-06-12', '2025-06-15', 'TRK1002', 'DHL', 'Delivered'),
('3', '2025-06-22', '2025-06-28', 'TRK1003', 'BlueDart', 'Delivered'),
('4', '2025-07-02', NULL, 'TRK1004', 'IndiaPost', 'In Transit'), -- Priya pending
('5', '2025-07-16', '2025-07-20', 'TRK1005', 'FedEx', 'Delivered'),
('6', '2025-07-22', '2025-07-26', 'TRK1006', 'DHL', 'Delivered'),
('7', '2025-07-28', '2025-08-01', 'TRK1007', 'FedEx', 'Delivered'),
('8', '2025-08-03', '2025-08-06', 'TRK1008', 'BlueDart', 'Delivered'),
('9', '2025-08-07', '2025-08-11', 'TRK1009', 'DHL', 'Delivered'),
('10', '2025-08-09', '2025-08-13', 'TRK1010', 'FedEx', 'Delivered'),
('11', '2025-08-11', '2025-08-15', 'TRK1011', 'BlueDart', 'Delivered'),
('12', '2025-08-13', '2025-08-17', 'TRK1012', 'FedEx', 'Delivered'),
('13', '2025-08-15', '2025-08-20', 'TRK1013', 'DHL', 'Delivered'),
('14', '2025-08-18', '2025-08-22', 'TRK1014', 'IndiaPost', 'Delivered'),
('15', '2025-08-20', '2025-08-25', 'TRK1015', 'FedEx', 'Delivered');

INSERT INTO Price_Log (book_id, old_price, new_price, change_date) VALUES
('1', '450', '500', '2025-06-01'),
('2', '1000', '1200', '2025-06-15'),
('3', '750', '800', '2025-07-01'),
('4', '550', '600', '2025-07-10'),
('5', '280', '300', '2025-07-15'),
('6', '350', '400', '2025-07-20'),
('7', '400', '450', '2025-07-25'),
('8', '650', '700', '2025-08-01'),
('9', '1400', '1500', '2025-08-05'),
('10', '500', '550', '2025-08-10'),
('11', '900', '950', '2025-08-12'),
('12', '1800', '2000', '2025-08-14'),
('13', '300', '350', '2025-08-16'),
('14', '350', '400', '2025-08-18'),
('15', '600', '650', '2025-08-20');

INSERT INTO Inventory (book_id, stock_level, last_updated) VALUES
(1, 18, CURDATE()),
(2, 48, CURDATE()),
(3, 3, CURDATE()),
(4, 0, CURDATE()),
(5, 15, CURDATE()),
(6, 2, CURDATE()),
(7, 8, CURDATE()),
(8, 12, CURDATE()),
(9, 20, CURDATE()),
(10, 15, CURDATE()),
(11, 18, CURDATE()),
(12, 5, CURDATE()),
(13, 30, CURDATE()),
(14, 10, CURDATE()),
(15, 7, CURDATE());

INSERT INTO Stock_Change_Log (book_id, quantity, remarks) VALUES
('1', '2', 'Sold in Order 1'),
('2', '2', 'Sold in Order 1'),
('4', '5', 'Sold in Order 2'),
('4', '995', 'Bulk sale in Order 3'),
('3', '2', 'Sold in Order 4'),
('6', '1', 'Sold in Order 6'),
('7', '2', 'Sold in Order 7'),
('8', '3', 'Sold in Order 8'),
('9', '1', 'Sold in Order 9'),
('10', '2', 'Sold in Order 10'),
('11', '1', 'Sold in Order 11'),
('12', '2', 'Sold in Order 12'),
('13', '1', 'Sold in Order 13'),
('14', '2', 'Sold in Order 14'),
('15', '3', 'Sold in Order 15');



-- Task 1: Retrieve all books from the "Fiction" category that are currently in stock
SELECT b.book_id, b.book_name, b.price, b.stock_quantity
FROM Book b
JOIN Category c ON b.category_id = c.category_id
WHERE c.category_name = 'Fiction'
  AND b.stock_quantity > 0;

-- Task 2: Customers who purchased at least five books in the last 3 months
SELECT c.customer_id, c.first_name, c.last_name, c.email,
       SUM(oi.quantity) AS books_purchased_last_3mo
FROM Customer c
JOIN `Order` o ON c.customer_id = o.customer_id
JOIN Order_Item oi ON o.order_id = oi.order_id
WHERE o.order_date >= DATE_SUB(NOW(), INTERVAL 3 MONTH)
GROUP BY c.customer_id
HAVING SUM(oi.quantity) >= '5';

-- Task 3: All orders placed in January 2024 (with customer, book titles and totals)
SELECT o.order_id, o.order_date, o.total_amount,
       c.customer_id, c.first_name, c.last_name, c.email,
       b.book_name,oi.quantity
FROM `Order` o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN book b ON oi.book_id = b.book_id
WHERE month(o.order_date) =01 and year(o.order_date)=2024
GROUP BY o.order_id, o.order_date, o.total_amount,
       c.customer_id, c.first_name, c.last_name, c.email,
       b.book_name,oi.quantity;


-- Task 4: Books with fewer than five copies left (restock alert)
SELECT book_id, book_name,  stock_quantity FROM book
WHERE  stock_quantity <'5';

-- Task 5: 
SELECT b.book_id, b.book_name,
       SUM(oi.total_amount) AS Revenue,
       SUM(oi.quantity) AS total_units_sold
FROM Order_Item oi
JOIN `Order` o ON oi.order_id = o.order_id
JOIN Book b ON oi.book_id = b.book_id
WHERE YEAR(o.order_date) = YEAR(CURDATE())
GROUP BY b.book_id
ORDER BY SUM(oi.total_amount) DESC
LIMIT 5;


-- Task 6: — Retrieve all reviews & ratings for "The Midnight journey" with customer names
SELECT r.review_id, r.rating, r.comments,
       c.customer_id, c.first_name, c.last_name
FROM Review r
JOIN Book b ON r.book_id = b.book_id
JOIN Customer c ON r.customer_id = c.customer_id
WHERE b.book_name = 'Midnight Journey';

-- Task 7: Authors whose books sold > 1,000 copies in last 6 months
SELECT a.author_id, a.author_name,
       SUM(oi.quantity) AS total_sold_6mo
FROM Author a
JOIN Book b ON a.author_id = b.author_id
JOIN Order_Item oi ON b.book_id = oi.book_id
JOIN `Order` o ON oi.order_id = o.order_id
WHERE o.order_date >= DATE_SUB(NOW(), INTERVAL 6 MONTH)
GROUP BY a.author_id
HAVING SUM(oi.quantity) >= '1000';

-- Task 8: Orders that include at least one book from the "Science & Technology" category
SELECT  o.order_id, o.order_date, o.customer_id
FROM `Order` o
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Book b ON oi.book_id = b.book_id
JOIN Category c ON b.category_id = c.category_id
WHERE c.category_name = 'Science and Technology';

-- Task 9: Report: name, price, category, stock level of each book
SELECT b.book_id, b.book_name, b.price, c.category_name, b.stock_quantity
FROM Book b
LEFT JOIN Category c ON b.category_id = c.category_id
ORDER BY b.book_name;

-- Task 10: Details of all pending orders, with estimated delivery date & customer contact
SELECT o.order_id, o.order_date, o.total_amount,
       c.first_name, c.last_name, c.email, c.phone,
       s.shipment_id, s.delivery_date AS estimated_delivery, s.shipment_status
FROM `Order` o
JOIN Customer c ON o.customer_id = c.customer_id
 JOIN Shipment s ON o.order_id = s.order_id
 JOIN Payment p ON o.order_id = p.order_id
WHERE (p.payment_status = 'Pending' OR s.shipment_status = 'Processing' OR s.shipment_status = 'In Transit')
  OR s.shipment_id IS NULL; -- include orders not yet shipped

-- Task 11: Customers who spent more than ₹10,000 in the past year
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM Customer c
JOIN `Order` o ON c.customer_id = o.customer_id
JOIN Payment p ON o.order_id = p.order_id
WHERE p.payment_status = 'Completed'
  AND p.amount IS NOT NULL
  AND o.order_date >= DATE_SUB(NOW(), INTERVAL 1 YEAR)
GROUP BY c.customer_id
HAVING SUM(p.amount) >'10000';

-- Task 12: Total revenue per book category (highest → lowest)
SELECT cat.category_id, cat.category_name,
       SUM(oi.quantity * (oi.total_amount)) AS revenue
FROM Order_Item oi
JOIN Book b ON oi.book_id = b.book_id
JOIN Category cat ON b.category_id = cat.category_id
JOIN `Order` o ON oi.order_id = o.order_id
GROUP BY cat.category_id
ORDER BY SUM(oi.quantity * (oi.total_amount)) DESC;

-- Task 13: Books that have never been purchased
SELECT book_id, book_name
FROM Book where book_id not in(select book_id from order_item);

-- Task 14: Average rating of each book, only books with ≥ 2 reviews
SELECT b.book_id, b.book_name,
       AVG(r.rating) AS avg_rating,
       COUNT(r.review_id) AS review_count
FROM Book b
JOIN Review r ON b.book_id = r.book_id
GROUP BY b.book_id
HAVING COUNT(r.review_id) >= '2'
ORDER BY AVG(r.rating) DESC;

-- Task 15: Total number of books sold each month for the past 12 months
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(oi.quantity) AS books_sold
FROM `Order` o
JOIN Order_Item oi ON o.order_id = oi.order_id
WHERE o.order_date >= DATE_SUB((NOW()), INTERVAL 12 MONTH)
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- Task 16: Customers who placed >3 orders and have given at least one review
SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(DISTINCT o.order_id) AS order_count,
       COUNT(r.review_id) AS review_count
FROM Customer c
JOIN `Order` o ON c.customer_id = o.customer_id
JOIN Review r ON c.customer_id = r.customer_id
GROUP BY c.customer_id
HAVING COUNT(DISTINCT o.order_id) > 3
   AND COUNT(r.review_id) >= '1';
   
-- task 17 Create a process to update stock levels automatically when an order is placed, ensuring real-time inventory management.
DELIMITER $$
CREATE TRIGGER trg_update_stock_after_order
AFTER INSERT ON order_Item
FOR EACH ROW
BEGIN
    UPDATE inventory
    SET stock_level = stock_level - NEW.quantity
    WHERE book_id = NEW.book_id;
END;$$ 
DELIMITER ;
select * from inventory;

INSERT INTO Order_Item (order_id, book_id, quantity, total_amount) VALUES
('14','1','2','1000');

-- Task 18: Sales report: total number of books sold and total revenue per author
SELECT a.author_id, a.author_name,
       SUM(oi.quantity) AS copies_sold,
       SUM(oi.total_amount) AS revenue
FROM author a
JOIN book b ON a.author_id = b.author_id
JOIN order_item oi ON b.book_id = oi.book_id
JOIN `order` o ON oi.order_id = o.order_id
JOIN shipment s on o.order_id = s.order_id
GROUP BY a.author_id
ORDER BY SUM(oi.total_amount) DESC;

-- Task 19: Trigger to block new order if customer has pending payment > 30 days
DELIMITER $$

CREATE TRIGGER prevent_order_if_pending_payment
BEFORE INSERT ON `Order`
FOR EACH ROW
BEGIN
  DECLARE unpaid_count INT DEFAULT 0;

  SELECT COUNT(*) INTO unpaid_count
  FROM `Payment` p
  JOIN `Order` o ON p.order_id = o.order_id
  WHERE o.customer_id = NEW.customer_id
    AND p.payment_status = 'Pending'
    AND o.order_date < DATE_SUB(NOW(), INTERVAL 30 DAY);

  IF unpaid_count > 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Order blocked: You have pending payments older than 30 days.';
  END IF;
END $$
DELIMITER ;

INSERT INTO `Order` (customer_id, order_date, total_amount)
VALUES (1, NOW(), 500);


-- Task 20
DELIMITER $$

CREATE PROCEDURE BatchUpdateBooks(IN books_json JSON)
BEGIN
    DECLARE v_is_valid INT DEFAULT 0;

    -- check JSON validity
    SET v_is_valid = JSON_VALID(books_json);

    IF v_is_valid = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid JSON input to BatchUpdateBooks';
    END IF;

    -- ensure temp table is fresh for this session
    -- DROP TEMPORARY TABLE IF EXISTS temp_books_update;

    CREATE TEMPORARY TABLE temp_books_update (
        book_id INT,
        book_name VARCHAR(200),
        price DECIMAL(10,2),
        stock_quantity INT
    );

    -- Parse JSON and populate temporary table (alias required)
    INSERT INTO temp_books_update (book_id, book_name, price, stock_quantity)
    SELECT 
        jt.book_id,
        jt.book_name,
        jt.price,
        jt.stock_quantity
    FROM JSON_TABLE(
        books_json,
        '$[*]' COLUMNS (
            book_id INT PATH '$.book_id',
            book_name VARCHAR(200) PATH '$.book_name',
            price DECIMAL(10,2) PATH '$.price',
            stock_quantity INT PATH '$.stock_quantity'
        )
    ) AS jt;

    -- Update books using the temporary table
    UPDATE Book AS b
    JOIN temp_books_update AS tbu ON b.book_id = tbu.book_id
    SET 
        b.book_name = tbu.book_name,
        b.price = tbu.price,
        b.stock_quantity = tbu.stock_quantity;

    -- optional: drop temp table (will be dropped automatically at session end)
    -- DROP TEMPORARY TABLE IF EXISTS temp_books_update;
END$$

DELIMITER ;

CALL BatchUpdateBooks(
  '[
    {"book_id": 1, "book_name": "Midnight Journey", "price": 549.00, "stock_quantity": 10},
    {"book_id": 2, "book_name": "The Science Explorer", "price": 799.50, "stock_quantity": 5}
  ]'
);

-- Task 21: Create a view: each customer's name, order count, and total spending
CREATE VIEW v_customer_summary AS
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.order_id) AS orders_count,
       SUM(o.total_amount) AS total_spent
FROM customer c
JOIN `order` o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

-- Task 22: Create a view: total revenue generated per book category
CREATE VIEW v_category_revenue AS
SELECT c.category_id, c.category_name AS category_name,
       SUM(oi.total_amount) AS revenue
FROM order_item oi
JOIN book b ON b.book_id = oi.book_id
JOIN category c ON c.category_id = b.category_id
GROUP BY c.category_id;

-- task 23 To automate daily process  at midnight to generate a list of low stock books
CREATE TABLE Low_Stock_Report (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    book_name VARCHAR(200),
    stock_level INT,
    report_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    alert_message VARCHAR (50)
);


DELIMITER //
CREATE EVENT daily_low_stock_report
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP + INTERVAL 1 MINUTE
DO
BEGIN
    INSERT INTO Low_Stock_Report (book_id, book_name, stock_level,alert_message)
    SELECT b.book_id, b.book_name, i.stock_level, CONCAT('ALERT: Only ', i.stock_level, ' copies left in stock!')
    FROM Book b
    JOIN Inventory i ON b.book_id = i.book_id
    WHERE i.stock_level < 10;
END;
//
DELIMITER ;

 -- Task 24 Automate Monthly Sales Revenue Report
 CREATE TABLE IF NOT EXISTS Monthly_Sales_Report (
    report_month VARCHAR(7), -- 'YYYY-MM'
    total_sales DECIMAL(10,2),
    generated_at DATETIME DEFAULT CURRENT_TIMESTAMP);

DELIMITER //
CREATE EVENT monthly_sales_summary
ON SCHEDULE EVERY 1 month 
STARTS CURRENT_TIMESTAMP + INTERVAL 1 MINUTE
DO
BEGIN
    INSERT INTO Monthly_Sales_Report (report_month, total_sales)
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') AS report_month,
        SUM(total_amount) as total_sales
    FROM `Order`
    where month(order_date)=month(curdate());
  
END;
//
DELIMITER ;

select * from Monthly_Sales_Report;

-- task 25 To Ensure total order value updates when cart items change (before payment)

--  procedure to update order total
DELIMITER //
CREATE PROCEDURE UpdateOrderTotal(IN orderId INT)
BEGIN
    UPDATE `Order`
    SET total_amount = (
        SELECT SUM(total_amount) FROM Order_Item WHERE order_id = orderId
    )
    WHERE order_id = orderId;
END;
//
DELIMITER ;
INSERT INTO Order_Item (order_id, book_id, quantity, total_amount) VALUES
('16','1','2','1000');
CALL UpdateOrderTotal(16);  

-- Task 26
DELIMITER $$
CREATE PROCEDURE PlaceOrderWithStockCheck (
    IN p_customer_id INT,
    IN p_book_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_total DECIMAL(10,2);
    DECLARE v_order_id INT;

    -- Start transaction
    START TRANSACTION;

    -- Lock the book's inventory row
    SELECT i.stock_level, b.price
    INTO v_stock, v_price
    FROM Inventory i
    JOIN book b ON b.book_id = i.book_id
    WHERE i.book_id = p_book_id
    FOR UPDATE;

    -- Check if enough stock is available
    IF v_stock < p_quantity THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Not enough stock available';
    ELSE
        -- Deduct stock
        UPDATE Inventory
        SET stock_level = stock_level - p_quantity
        WHERE book_id = p_book_id;

        -- Create order
        SET v_total = v_price * p_quantity;

        INSERT INTO `Order` (customer_id, total_amount)
        VALUES (p_customer_id, v_total);

        SET v_order_id = LAST_INSERT_ID();

        -- Create order item
        INSERT INTO Order_Item (order_id, book_id, quantity, total_amount)
        VALUES (v_order_id, p_book_id, p_quantity, v_total);
    END IF;

    -- Commit transaction
    COMMIT;
END; $$

CALL PlaceOrderWithStockCheck(2, 2, 8);

-- Task 27
DELIMITER $$

CREATE TRIGGER trg_prevent_shipment_if_payment_pending_update
BEFORE UPDATE ON Shipment
FOR EACH ROW
BEGIN
    -- only enforce when changing INTO 'Shipped'
    IF NEW.shipment_status = 'Delivered' AND OLD.shipment_status <> 'Delivered' THEN
        IF EXISTS (
            SELECT 1
            FROM Payment p
            WHERE p.order_id = NEW.order_id
              AND p.payment_status = 'Pending'
        ) THEN
            SIGNAL SQLSTATE '45000'
              SET MESSAGE_TEXT = 'Cannot mark shipment as Shipped: there is at least one Pending payment for this order';
        END IF;
    END IF;
END$$

update shipment
set shipment_status = 'Delivered' where shipment_id = 4;

-- Task 28
CREATE TABLE IF NOT EXISTS BookPriceLog (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    old_price DECIMAL(10,2) NOT NULL,
    new_price DECIMAL(10,2) NOT NULL,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- 2. Create trigger to log price changes
DELIMITER $$
CREATE TRIGGER trg_book_price_update1
BEFORE UPDATE ON Book
FOR EACH ROW
BEGIN
    -- Only log if price actually changed (handles NULLs safely)
    IF (OLD.price IS NULL AND NEW.price IS NOT NULL)
       OR (OLD.price IS NOT NULL AND NEW.price IS NULL)
       OR (OLD.price <> NEW.price) THEN

        INSERT INTO BookPriceLog (book_id, old_price, new_price, changed_by)
        VALUES (OLD.book_id, OLD.price, NEW.price, CURRENT_USER());
    END IF;
END$$
DELIMITER ;

update book 
set price = 2500 where book_id = 1;


-- Task 29
-- enable event scheduler (run once)
SET GLOBAL event_scheduler = ON;
-- 1) alerts table
CREATE TABLE Pending_Order_Alert (
  alert_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  customer_id INT NULL,
  order_date DATETIME NULL,
  detected_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  total_order_amount DECIMAL(15,2) NULL,
  paid_amount DECIMAL(15,2) NULL,
  alert_sent TINYINT(1) NOT NULL DEFAULT 0,
  sent_at DATETIME NULL,
  notes TEXT NULL,
  UNIQUE KEY uniq_order (order_id),
  INDEX (alert_sent),
  INDEX (detected_at)
);

-- 2) event that runs hourly and inserts / refreshes alerts
DROP EVENT ev_pending_order_check;
DELIMITER $$
CREATE EVENT ev_pending_order_check
ON SCHEDULE EVERY 1 minute
DO
BEGIN
  -- Find orders still Pending older than 48 hours where paid < total.
  -- Replace o.order_status and Payment fields to match your schema if different.
  INSERT INTO Pending_Order_Alert (
    order_id, customer_id, order_date, total_order_amount, paid_amount, detected_at, alert_sent, sent_at
  )
  SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.total_amount,
    IFNULL(SUM(CASE WHEN p.payment_status = 'Completed' THEN p.amount ELSE 0 END), 0) AS paid_amount,
    NOW(), 0, NULL
  FROM `Order` o
  LEFT JOIN Payment p ON p.order_id = o.order_id
  WHERE
    p.payment_status = 'Pending'
    AND o.order_date < (NOW() - INTERVAL 48 HOUR)
  GROUP BY o.order_id, o.customer_id, o.order_date, o.total_amount
  ON DUPLICATE KEY UPDATE
    detected_at = VALUES(detected_at),
    total_order_amount = VALUES(total_order_amount),
    paid_amount = VALUES(paid_amount),
    alert_sent = 0,    -- reset so notifier will resend (if desired)
    sent_at = NULL;
END$$
DELIMITER ;