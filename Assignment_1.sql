
BEGIN TRY
CREATE DATABASE LibraryDB;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ERROR;
END CATCH

USE LibraryDB;


CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE DEFAULT GETDATE()
);


CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Price DECIMAL(10,2),
    TotalCopies INT,
    AvailableCopies INT
);

CREATE TABLE BorrowingRecords (
    BorrowID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT,
    BookID INT,
    BorrowDate DATE DEFAULT GETDATE(),
    ReturnDate DATE NULL,
    
  CONSTRAINT FK_Member FOREIGN KEY (MemberID)
  REFERENCES Members(MemberID),
        
  CONSTRAINT FK_Book FOREIGN KEY (BookID)
  REFERENCES Books(BookID)
);


------Insertion_Of_Reacords------


INSERT INTO Members (FullName, Email)
VALUES
('Karan Malhotra', 'karan@email.com'),
('Priya Sharma', 'priya@email.com'),
('Rohit Verma', 'rohit@email.com'),
('Anjali Mehta', 'anjali@email.com'),
('Vikram Singh', 'vikram@email.com'),
('Meera Iyer', 'meera@email.com'),
('Arjun Kapoor', 'arjun@email.com' ),
('Harsh Sharma', 'harsh@email.com'),
('Abhishek Jain', 'abhishek@email.com'),
('Jayesh Lodha', 'jayesh@email.com');

INSERT INTO Books (Title, Author, Genre, Price, TotalCopies, AvailableCopies)
VALUES 
('Atomic Habits', 'James Clear', 'Self-Help', 450.00, 12, 10),
('The Pragmatic Programmer', 'Andrew Hunt', 'Programming', 650.00, 6, 4),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 399.00, 8, 5),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 550.00, 9, 7),
('Deep Work', 'Cal Newport', 'Productivity', 480.00, 7, 6),
('Introduction to Algorithms', 'Thomas H. Cormen', 'Programming', 1200.00, 4, 3),
('Sapiens', 'Yuval Noah Harari', 'History', 520.00, 10, 9),
('Think and Grow Rich', 'Napoleon Hill', 'Self-Help', 350.00, 11, 8),
('Data Science from Scratch', 'Joel Grus', 'Programming', 700.00, 5, 5),
('The Psychology of Money', 'Morgan Housel', 'Finance', 430.00, 8, 6),
('The Alchemist', 'Paulo Coelho', 'Fiction', 349.99, 10, 8),
('Clean Code', 'Robert Martin', 'Programming', 549.70, 5, 5),
('Harry Potter', 'J.K. Rowling', 'Fantasy', 449.50, 7, 6);

INSERT INTO BorrowingRecords (MemberID, BookID, BorrowDate, ReturnDate)
VALUES
(1, 1, '2026-02-01', NULL),
(2, 3, '2026-01-20', '2026-01-30'),
(3, 1, '2026-01-15', NULL);

----Retrieve_all_records_from_a_table----

SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM BorrowingRecords;

---COUNT,SUM,MIN&MAX,GROUP BY ,AVG--- 


SELECT COUNT(*) AS TotalBorrowedBooks
FROM BorrowingRecords;

SELECT Genre, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Genre;

SELECT SUM(Price * TotalCopies) AS TotalLibraryValue
FROM Books;

SELECT AVG(Price) AS AverageBookPrice
FROM Books;


SELECT 
    MIN(Price) AS CheapestBook,
    MAX(Price) AS MostExpensiveBook
FROM Books;

SELECT m.memberId, m.FullName , COUNT(br.memberId) AS BooksAllocated
FROM
Members m LEFT JOIN BorrowingRecords br
ON m.memberId = br.memberId
GROUP BY m.memberId,m.FullName ; 

-------Join_For_Combining_Table------


SELECT M.FullName,B.Title,BR.BorrowDate
FROM Members M
LEFT JOIN BorrowingRecords BR
ON M.MemberID = BR.MemberID
LEFT JOIN Books B
ON BR.BookID = B.BookID
ORDER BY M.FullName;


DECLARE @Count INT = 1;

WHILE @Count <= 3
BEGIN
    UPDATE Books
    SET AvailableCopies = AvailableCopies - 1
    WHERE BookID = 1;

    SET @Count = @Count + 1;
END;

SELECT 
    M.FullName,
    M.Email,
    B.Title,
    B.Author,
    BR.BorrowDate,
    BR.ReturnDate
FROM BorrowingRecords BR
INNER JOIN Members M 
    ON BR.MemberID = M.MemberID
INNER JOIN Books B
    ON BR.BookID = B.BookID;






