USE library;
CREATE TABLE IF NOT EXISTS readers
(
    reader_num     INT AUTO_INCREMENT PRIMARY KEY,
    reader_name    VARCHAR(50),
    reader_adress VARCHAR(150),
    reader_phone   VARCHAR(20) NOT NULL
);
CREATE TABLE IF NOT EXISTS books
(
    book_num    INT AUTO_INCREMENT PRIMARY KEY,
    book_author VARCHAR(50),
    book_name   VARCHAR(150),
    book_count  INT NOT NULL DEFAULT 0
);
CREATE TABLE IF NOT EXISTS books_in_use
(
    reader_num  INT,
    book_num    INT ,
    issue_date  DATE,
    return_date DATE,
    return_period TINYINT NOT NULL DEFAULT 14,
    fine_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (reader_num, book_num, issue_date),
    FOREIGN KEY (book_num) REFERENCES books(book_num),
    FOREIGN KEY (reader_num) REFERENCES readers(reader_num)
);