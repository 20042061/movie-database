-- Movie Database Setup Script
-- Run this in SQL Server Management Studio (SSMS) if not using LocalDB auto-creation
-- ============================================================

-- Create Database (skip if using LocalDB with AttachDbFilename)
-- CREATE DATABASE MovieDB;
-- GO
-- USE MovieDB;
-- GO

-- ── USERS ──────────────────────────────────────────────────
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Users' AND xtype='U')
CREATE TABLE Users (
    UserId     INT PRIMARY KEY IDENTITY(1,1),
    FullName   NVARCHAR(100)  NOT NULL,
    Email      NVARCHAR(150)  UNIQUE NOT NULL,
    Phone      NVARCHAR(20),
    Username   NVARCHAR(50)   UNIQUE NOT NULL,
    Password   NVARCHAR(255)  NOT NULL,
    Role       NVARCHAR(20)   DEFAULT 'Customer',
    CreatedAt  DATETIME       DEFAULT GETDATE()
);
GO

-- ── THEATERS ──────────────────────────────────────────────
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Theaters' AND xtype='U')
CREATE TABLE Theaters (
    TheaterId    INT PRIMARY KEY IDENTITY(1,1),
    TheaterName  NVARCHAR(100) NOT NULL,
    City         NVARCHAR(100) NOT NULL,
    Hall         NVARCHAR(50)  NOT NULL,
    Capacity     INT           NOT NULL,
    Address      NVARCHAR(255),
    ContactPhone NVARCHAR(20)
);
GO

-- ── MOVIES ────────────────────────────────────────────────
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Movies' AND xtype='U')
CREATE TABLE Movies (
    MovieId      INT PRIMARY KEY IDENTITY(1,1),
    Title        NVARCHAR(150) NOT NULL,
    Genre        NVARCHAR(50),
    Duration     INT,
    Rating       NVARCHAR(10),
    ReleaseDate  DATE,
    Description  NVARCHAR(500),
    Director     NVARCHAR(100),
    Language     NVARCHAR(50)  DEFAULT 'English'
);
GO

-- ── SHOWTIMES ─────────────────────────────────────────────
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Showtimes' AND xtype='U')
CREATE TABLE Showtimes (
    ShowtimeId     INT PRIMARY KEY IDENTITY(1,1),
    MovieId        INT  FOREIGN KEY REFERENCES Movies(MovieId)   ON DELETE CASCADE,
    TheaterId      INT  FOREIGN KEY REFERENCES Theaters(TheaterId) ON DELETE CASCADE,
    ShowDate       DATE NOT NULL,
    ShowTime       TIME NOT NULL,
    AvailableSeats INT  NOT NULL,
    Price          DECIMAL(10,2) NOT NULL
);
GO

-- ── TICKETS ───────────────────────────────────────────────
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Tickets' AND xtype='U')
CREATE TABLE Tickets (
    TicketId    INT PRIMARY KEY IDENTITY(1,1),
    UserId      INT FOREIGN KEY REFERENCES Users(UserId),
    ShowtimeId  INT FOREIGN KEY REFERENCES Showtimes(ShowtimeId),
    SeatNumber  NVARCHAR(10),
    BookingDate DATETIME       DEFAULT GETDATE(),
    Status      NVARCHAR(20)   DEFAULT 'Confirmed',
    TotalPrice  DECIMAL(10,2)
);
GO

-- ── SAMPLE DATA ───────────────────────────────────────────
INSERT INTO Users (FullName, Email, Phone, Username, Password, Role) VALUES
    ('Admin User',  'admin@moviedb.com',  '+1 555 000 0000', 'admin',  'Admin@123',  'Admin'),
    ('Jane Smith',  'jane@example.com',   '+1 555 111 2222', 'jsmith', 'Pass@123',   'Customer'),
    ('Bob Johnson', 'bob@example.com',    '+1 555 333 4444', 'bjohn',  'Pass@123',   'Customer');

INSERT INTO Theaters (TheaterName, City, Hall, Capacity, Address, ContactPhone) VALUES
    ('Grand Cineplex',  'New York',    'Hall A', 250, '100 Broadway, New York, NY',    '+1 212 555 1000'),
    ('Starlight Cinema','Los Angeles', 'Hall B', 180, '500 Sunset Blvd, Los Angeles',  '+1 310 555 2000'),
    ('IMAX City Hall',  'Chicago',     'IMAX',   300, '200 Michigan Ave, Chicago, IL', '+1 312 555 3000');

INSERT INTO Movies (Title, Genre, Director, Duration, Rating, ReleaseDate, Language, Description) VALUES
    ('Inception',        'Sci-Fi',  'Christopher Nolan', 148, 'PG-13', '2010-07-16', 'English', 'A thief who steals corporate secrets through dream-sharing technology.'),
    ('The Dark Knight',  'Action',  'Christopher Nolan', 152, 'PG-13', '2008-07-18', 'English', 'Batman faces the Joker in Gotham City.'),
    ('Interstellar',     'Sci-Fi',  'Christopher Nolan', 169, 'PG-13', '2014-11-07', 'English', 'A team of explorers travel through a wormhole in space.');

INSERT INTO Showtimes (MovieId, TheaterId, ShowDate, ShowTime, AvailableSeats, Price) VALUES
    (1, 1, DATEADD(DAY, 1, CAST(GETDATE() AS DATE)), '14:00', 100, 15.00),
    (2, 2, DATEADD(DAY, 1, CAST(GETDATE() AS DATE)), '18:30', 80,  12.50),
    (3, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '20:00', 200, 18.00);

INSERT INTO Tickets (UserId, ShowtimeId, SeatNumber, TotalPrice, Status) VALUES
    (2, 1, 'A5',  15.00, 'Confirmed'),
    (3, 2, 'B12', 12.50, 'Confirmed');
GO

PRINT 'MovieDB setup complete!';
