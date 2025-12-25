CREATE DATABASE hackathon;
USE hackathon;
CREATE TABLE Customer (
    customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL UNIQUE,
    customer_phone VARCHAR(15) NOT NULL UNIQUE,
    customer_address VARCHAR(255) NOT NULL
);

CREATE TABLE Product (
    product_id VARCHAR(5) PRIMARY KEY NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    category VARCHAR(20) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(5) NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    order_date DATE,
    order_quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customer(customer_id,customer_name,customer_email,customer_phone,customer_address) VALUES
('C001','Nguyen Anh Tu','tu.nguyen@example.com','0987654321','Hanoi'),
('C002','Tran Thi Mai','mai.tran@example.com','0987654322','Ho Chi Minh'),
('C003','Le Minh Hoang','hoang.le@example.com','0987654323','Danang'),
('C004','Pham Hoang Nam','nam.pham@example.com','0987654324','Hue'),
('C005','Vu Minh Thu','thu.vu@example.com','0987654325','Hai Phong');

INSERT INTO Product( product_id,product_name,product_price,category,stock_quantity) VALUES
('P001','Laptop Dell',15000.00,'Electronics',10),
('P002','iPhone 15',20000.00,'Electronics',5),
('P003','T-Shirt',200.00,'Clothing',50),
('P004','Running Shoes',1500.00,'Footwear',20),
('P005','Table Lamp',500.00,'Furniture',15);

INSERT INTO Orders(order_id,customer_id,product_id,order_date,order_quantity,total_amount ) VALUES
(1,'C001','P001','2025-06-01',1,15000.00),
(2,'C002','P003','2025-06-02',2,400.00),
(3,'C003','P002','2025-06-03',1,20000.00),
(4,'C001','P004','2025-06-03',1,1500.00),
(5,'C005','P001','2025-06-04',2,30000.00);

INSERT INTO Payment( payment_id,order_id,payment_method,payment_date,payment_status) VALUES
(1,1,'Banking','2025-06-01','Paid'),
(2,2,'Cash','2025-06-02','Paid'),
(3,3,'Credit Card','2025-06-03','Paid'),
(4,4,'Banking','2025-06-04','Pending'),
(5,5,'Credit Card','2025-06-05','Paid');

-- Cập nhật thông tin khách hàng. Hãy viết câu lệnh thay đổi số điện thoại của khách hàng có customer_id = 'C001' thành "0999888777"
UPDATE Customer
SET customer_phone = '0999888777'
WHERE customer_id = 'C001';

-- Thay đổi kho hàng. Do sản phẩm có mã P003 đang bán chạy, hãy cập nhật stock_quantity tăng thêm 50 đơn vị và tăng product_price lên 10%
UPDATE Product
SET 
    stock_quantity = stock_quantity + 50,
    product_price = product_price * 1.1
WHERE product_id = 'P003';

-- Viết câu lệnh xóa tất cả các bản ghi trong bảng Payment có payment_status là "Pending" và phương thức thanh toán là "Banking"
DELETE FROM Payment
WHERE payment_status = 'Pending'
  AND payment_method = 'Banking';

-- Liệt kê danh sách sản phẩm gồm các cột: product_id, product_name, product_price thuộc danh mục 'Electronics' và có giá lớn hơn 10000
SELECT product_id, product_name, product_price
FROM Product
WHERE category = 'Electronics'
  AND product_price > 10000;

-- Lấy thông tin customer_name, customer_email, customer_address của những khách hàng có họ là 'Nguyen'
SELECT customer_name, customer_email, customer_address
FROM Customer
WHERE customer_name LIKE 'Nguyen%';

-- Hiển thị danh sách tất cả các đơn hàng gồm: order_id, order_date, total_amount. Kết quả sắp xếp theo total_amount giảm dần.
SELECT order_id, order_date, total_amount
FROM Orders
ORDER BY total_amount DESC;

-- Lấy thông tin 3 bản ghi thanh toán mới nhất theo payment_date trong bảng Payment
SELECT *
FROM Payment
ORDER BY payment_date DESC
LIMIT 3;

-- Hiển thị thông tin các sản phẩm (product_id, product_name) từ bảng Product, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo
SELECT product_id, product_name
FROM Product
LIMIT 3 OFFSET 2;

-- Hiển thị danh sách đơn hàng gồm: order_id, customer_name , product_name và total_amount. Chỉ lấy những đơn hàng có total_amount lớn hơn 1000.
SELECT 
    od.order_id,
    cs.customer_name,
    pd.product_name,
    od.total_amount
FROM Orders od
JOIN Customer cs ON od.customer_id = cs.customer_id
JOIN Product pd ON od.product_id = pd.product_id
WHERE od.total_amount > 1000;

-- Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng (nếu có). Kết quả phải bao gồm cả những sản phẩm chưa từng được đặt hàng. 
SELECT 
    p.product_id,
    p.product_name,
    o.order_id
FROM Product p
LEFT JOIN Orders o ON p.product_id = o.product_id;

-- Tính tổng danh thu cho từng loại sản phẩm. Kết quả hiển thị 2 cột: category và Total_Revenue
SELECT 
    pd.category,
    SUM(od.total_amount) AS Total_Revenue
FROM Orders od
JOIN Product pd ON od.product_id = pd.product_id
GROUP BY pd.category;

-- Thống kê số lượng đơn hàng của mỗi khách hàng. Hiển thị customer_name và Order_Count. Chỉ hiện những khách hàng đã đặt từ 2 đơn trở lên
SELECT 
    cs.customer_name,
    COUNT(od.order_id) AS Order_Count
FROM Customer cs
JOIN Orders od ON cs.customer_id = od.customer_id
GROUP BY cs.customer_id
HAVING COUNT(od.order_id) >= 2;

-- Lấy thông tin chi tiết các đơn hàng (order_id, customer_name, rototal_amount) có giá trị đơn hàng cao hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order
SELECT 
    od.order_id,
    cs.customer_name,
    od.total_amount
FROM Orders od
JOIN Customer cs ON od.customer_id = cs.customer_id
WHERE od.total_amount > (
    SELECT AVG(total_amount) FROM Orders
);

-- Hiển thị customer_name và customer_phone của những khách hàng đã từng mua sản phẩm có danh mục là 'Electronics'
SELECT DISTINCT
    cs.customer_name,
    cs.customer_phone
FROM Customer cs
JOIN Orders od ON cs.customer_id = od.customer_id
JOIN Product pd ON od.product_id = pd.product_id
WHERE pd.category = 'Electronics';

-- Hiển thị thông tin tổng hợp gồm: order_id, customer_name, product_name, payment_method và payment_status
SELECT 
    od.order_id,
    cs.customer_name,
    pd.product_name,
    py.payment_method,
    py.payment_status
FROM Orders od
JOIN Customer cs ON od.customer_id = cs.customer_id
JOIN Product pd ON od.product_id = pd.product_id
LEFT JOIN Payment py ON od.order_id = py.order_id;
