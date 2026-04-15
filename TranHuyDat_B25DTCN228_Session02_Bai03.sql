CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Age SMALLINT check(age > 0) default 18,
	Email VARCHAR(100) NOT NULL unique
);

CREATE TABLE ORDERS (
	OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(19,4) NOT NULL,
    CustomerID INT NOT NULL,

    CONSTRAINT fk_orders_customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- Khi mà người dùng không nhập ngày thì lấy thời gian hiện tai bằng current_timestamp
-- ID sẽ tự động thêm vào bằng AUTO_INCREMENT
-- Đặt tên cho cái foreign key để lỡ mà xảy ra sai sót thì nó sẽ báo hẳn luôn là sai ở cái khóa nào
-- ON DELETE RESTRIC là không xóa khách hàng nếu đang có đơn hàng
-- ON UPDATE CASCADE là tự động cập nhập id khi theo bảng cha 