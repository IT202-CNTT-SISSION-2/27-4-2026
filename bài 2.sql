CREATE DATABASE book_worm2;
USE book_worm2;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    publish_year INT,
    CONSTRAINT chk_price CHECK (price >= 0),
    CONSTRAINT fk_books_authors
    FOREIGN KEY (author_id) REFERENCES authors(id)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt Biếc', 'Văn học', 1, 85000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 90000, 2010),
('And Then There Were None', 'Trinh thám', 2, 120000, 1939),
('Murder on the Orient Express', 'Trinh thám', 2, 110000, 1934),
('How to Win Friends and Influence People', 'Kỹ năng', 3, 150000, 1936),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 140000, 1936),
('The ABC Murders', 'Trinh thám', 2, 100000, 1936),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 95000, 2008);

INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'a@gmail.com', '0900000001'),
('Nguyễn Thị B', 'b@gmail.com', '0900000002'),
('Lê Văn C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');

INSERT INTO customers (full_name, email, phone) VALUES
('Test Trùng Email', 'a@gmail.com', '0900000006');
-- Kết quả: lỗi do email bị trùng vì đã có ràng buộc UNIQUE