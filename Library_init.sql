CREATE DATABASE Library;
GO

USE Library;
GO

CREATE TABLE Roles (
    RoleID INT IDENTITY(1,1) PRIMARY KEY,
    RoleName NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(200) NOT NULL,
    Email NVARCHAR(200) NOT NULL UNIQUE,
    Phone NVARCHAR(30) NULL,
    PasswordHash NVARCHAR(255) NOT NULL,
    RoleID INT NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (RoleID) REFERENCES Roles(RoleID)
);

CREATE TABLE Genres (
    GenreID INT IDENTITY(1,1) PRIMARY KEY,
    GenreName NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500)
);

CREATE TABLE Publishers (
    PublisherID INT IDENTITY(1,1) PRIMARY KEY,
    PublisherName NVARCHAR(150) NOT NULL UNIQUE,
    City NVARCHAR(100)
);

CREATE TABLE Authors (
    AuthorID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    PublishYear INT NOT NULL,
    ISBN NVARCHAR(20) NOT NULL UNIQUE,
    Copies INT NOT NULL DEFAULT 3,
    GenreID INT NOT NULL,
    PublisherID INT NOT NULL,
    FOREIGN KEY (GenreID) REFERENCES Genres(GenreID),
    FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
);

CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    BookID INT NOT NULL,
    ReaderID INT NOT NULL,
    LibrarianID INT NOT NULL,
    LoanDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    LoanStatus NVARCHAR(30) NOT NULL DEFAULT N'Выдана',
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (ReaderID) REFERENCES Users(UserID),
    FOREIGN KEY (LibrarianID) REFERENCES Users(UserID)
);
GO

INSERT INTO Roles (RoleName) VALUES
(N'Администратор'),
(N'Библиотекарь'),
(N'Читатель');

DECLARE @RawLoans TABLE (
    LoanNumber INT,
    LoanDate DATE,
    DueDate DATE,
    ReturnDate DATE NULL,
    ReaderName NVARCHAR(200),
    ReaderEmail NVARCHAR(200),
    ReaderPhone NVARCHAR(30),
    LibrarianName NVARCHAR(200),
    LibrarianEmail NVARCHAR(200),
    BookTitle NVARCHAR(200),
    AuthorName NVARCHAR(200),
    GenreName NVARCHAR(100),
    PublisherName NVARCHAR(150),
    PublishYear INT,
    ISBN NVARCHAR(20),
    LoanStatus NVARCHAR(30)
);

INSERT INTO @RawLoans VALUES
(2001,'2026-11-02','2026-11-16','2026-11-14',N'Иван Иванов',N'ivan@mail.com',N'+7-900-111-11-11',N'Ольга Белова',N'olga@library.com',N'Мастер и Маргарита',N'Михаил Булгаков',N'Роман',N'АСТ',2020,N'978-5-17-000001-1',N'Возвращена'),
(2002,'2026-11-05','2026-11-19','2026-11-25',N'Мария Смирнова',N'maria@mail.com',N'+7-900-222-22-22',N'Сергей Орлов',N'sergey@library.com',N'Преступление и наказание',N'Фёдор Достоевский',N'Роман',N'Эксмо',2019,N'978-5-04-000002-2',N'Возвращена'),
(2003,'2026-11-10','2026-11-24',NULL,N'Алексей Сидоров',N'alex@mail.com',N'+7-900-333-33-33',N'Ольга Белова',N'olga@library.com',N'Война и мир',N'Лев Толстой',N'Роман',N'Эксмо',2018,N'978-5-04-000003-3',N'Просрочена'),
(2004,'2026-11-15','2026-11-29','2026-11-27',N'Елена Кузнецова',N'elena@mail.com',N'+7-900-444-44-44',N'Сергей Орлов',N'sergey@library.com',N'Евгений Онегин',N'Александр Пушкин',N'Поэзия',N'Азбука',2021,N'978-5-389-00004-4',N'Возвращена'),
(2005,'2026-11-20','2026-12-04',NULL,N'Дмитрий Волков',N'dmitry@mail.com',N'+7-900-555-55-55',N'Ольга Белова',N'olga@library.com',N'1984',N'Джордж Оруэлл',N'Антиутопия',N'АСТ',2022,N'978-5-17-000005-5',N'Просрочена'),
(2006,'2026-11-25','2026-12-09','2026-12-08',N'Иван Иванов',N'ivan@mail.com',N'+7-900-111-11-11',N'Сергей Орлов',N'sergey@library.com',N'Собачье сердце',N'Михаил Булгаков',N'Повесть',N'АСТ',2020,N'978-5-17-000006-6',N'Возвращена'),
(2007,'2026-12-01','2026-12-15',NULL,N'Мария Смирнова',N'maria@mail.com',N'+7-900-222-22-22',N'Ольга Белова',N'olga@library.com',N'Идиот',N'Фёдор Достоевский',N'Роман',N'Эксмо',2019,N'978-5-04-000007-7',N'Выдана'),
(2008,'2026-12-03','2026-12-17',NULL,N'Елена Кузнецова',N'elena@mail.com',N'+7-900-444-44-44',N'Сергей Орлов',N'sergey@library.com',N'Ревизор',N'Николай Гоголь',N'Драма',N'Азбука',2021,N'978-5-389-00008-8',N'Выдана'),
(2009,'2026-12-05','2026-12-19',NULL,N'Алексей Сидоров',N'alex@mail.com',N'+7-900-333-33-33',N'Ольга Белова',N'olga@library.com',N'Мёртвые души',N'Николай Гоголь',N'Поэма',N'Азбука',2021,N'978-5-389-00009-9',N'Выдана'),
(2010,'2026-12-08','2026-12-22',NULL,N'Дмитрий Волков',N'dmitry@mail.com',N'+7-900-555-55-55',N'Сергей Орлов',N'sergey@library.com',N'Горе от ума',N'Александр Грибоедов',N'Драма',N'Азбука',2020,N'978-5-389-00010-0',N'Выдана');

INSERT INTO Users (FullName, Email, Phone, PasswordHash, RoleID)
SELECT DISTINCT r.ReaderName, r.ReaderEmail, r.ReaderPhone, N'demo_hash', ro.RoleID
FROM @RawLoans r
CROSS JOIN Roles ro
WHERE ro.RoleName = N'Читатель';

INSERT INTO Users (FullName, Email, PasswordHash, RoleID)
SELECT DISTINCT r.LibrarianName, r.LibrarianEmail, N'demo_hash', ro.RoleID
FROM @RawLoans r
CROSS JOIN Roles ro
WHERE ro.RoleName = N'Библиотекарь';

INSERT INTO Genres (GenreName)
SELECT DISTINCT GenreName
FROM @RawLoans;

INSERT INTO Publishers (PublisherName)
SELECT DISTINCT PublisherName
FROM @RawLoans;

INSERT INTO Authors (FullName)
SELECT DISTINCT AuthorName
FROM @RawLoans;

INSERT INTO Books (Title, PublishYear, ISBN, GenreID, PublisherID)
SELECT DISTINCT r.BookTitle, r.PublishYear, r.ISBN, g.GenreID, p.PublisherID
FROM @RawLoans r
JOIN Genres g ON g.GenreName = r.GenreName
JOIN Publishers p ON p.PublisherName = r.PublisherName;

INSERT INTO BookAuthors (BookID, AuthorID)
SELECT DISTINCT b.BookID, a.AuthorID
FROM @RawLoans r
JOIN Books b ON b.ISBN = r.ISBN
JOIN Authors a ON a.FullName = r.AuthorName;

INSERT INTO Loans (BookID, ReaderID, LibrarianID, LoanDate, DueDate, ReturnDate, LoanStatus)
SELECT b.BookID, rd.UserID, lb.UserID, r.LoanDate, r.DueDate, r.ReturnDate, r.LoanStatus
FROM @RawLoans r
JOIN Books b ON b.ISBN = r.ISBN
JOIN Users rd ON rd.Email = r.ReaderEmail
JOIN Users lb ON lb.Email = r.LibrarianEmail;
GO
