CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    publication_year INT,
    pages INT
);
-- Bảng Lịch sử mượn sách
CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY,
    book_id INT,
    borrow_date DATE
);
-- Tổng số đầu sách
SELECT COUNT(*) AS total_books FROM Books;
--  Tổng số trang của toàn bộ sách
SELECT SUM(pages) AS total_pages_in_library FROM Books;
--  Số trang trung bình mỗi sách
SELECT AVG(pages) AS average_pages_per_book FROM Books;
--  Năm xuất bản của sách cũ nhất
SELECT MIN(publication_year) AS oldest_book_year FROM Books;
-- Năm xuất bản của sách mới nhất
SELECT MAX(publication_year) AS newest_book_year FROM Books;
--  Ngày mượn sách đầu tiên trong lịch sử
SELECT MIN(borrow_date) AS first_borrow_date FROM BorrowingRecords;
-- Đếm số sách xuất bản sau năm 2000
SELECT COUNT(*) AS books_after_2000 
FROM Books
WHERE publication_year > 2000;

