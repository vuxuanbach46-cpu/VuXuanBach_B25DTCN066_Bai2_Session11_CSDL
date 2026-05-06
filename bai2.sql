use demoss2 ;

-- Tạo bảng Inventory
DROP TABLE IF EXISTS Inventory;

CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- Chèn dữ liệu mẫu
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200),
(13, 'Ong tiem y te', 300),
(14, 'Nuoc muoi sinh ly', 150);

-- Kiểm tra dữ liệu
SELECT * FROM Inventory;

-- code lỗi 
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END //

DELIMITER ;

call AddInventory(10 , -500) ;

-- xóa proceure 
drop procedure AddInventory ;

-- code đã sửa 
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id and p_quantity > 0; 
END //

DELIMITER ;

call AddInventory(10 , 5) ;

select * from inventory ;
