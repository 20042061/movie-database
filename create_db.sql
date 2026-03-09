-- Create database with MDF file in App_Data
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'MovieDB')
BEGIN
    CREATE DATABASE MovieDB
    ON PRIMARY (
        NAME = 'MovieDB',
        FILENAME = 'c:\movie database\MovieDatabase\App_Data\MovieDB.mdf',
        SIZE = 8MB,
        FILEGROWTH = 64MB
    )
    LOG ON (
        NAME = 'MovieDB_log',
        FILENAME = 'c:\movie database\MovieDatabase\App_Data\MovieDB_log.ldf',
        SIZE = 8MB,
        FILEGROWTH = 64MB
    );
END
GO

USE MovieDB;
GO

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Users' AND xtype='U')
CREATE TABLE Users (
    UserId INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) UNIQUE NOT NULL,
    Phone NVARCHAR(20),
    Username NVARCHAR(50) UNIQUE NOT NULL,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(20) DEFAULT 'Customer',
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Theaters' AND xtype='U')
CREATE TABLE Theaters (
    TheaterId INT PRIMARY KEY IDENTITY(1,1),
    TheaterName NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Hall NVARCHAR(50) NOT NULL,
    Capacity INT NOT NULL,
    Address NVARCHAR(255),
    ContactPhone NVARCHAR(20)
);
GO
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Movies' AND xtype='U')
CREATE TABLE Movies (
    MovieId INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(150) NOT NULL,
    Genre NVARCHAR(50),
    Duration INT,
    Rating NVARCHAR(10),
    ReleaseDate DATE,
    Description NVARCHAR(500),
    Director NVARCHAR(100),
    Language NVARCHAR(50) DEFAULT 'English'
);
GO
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Showtimes' AND xtype='U')
CREATE TABLE Showtimes (
    ShowtimeId INT PRIMARY KEY IDENTITY(1,1),
    MovieId INT FOREIGN KEY REFERENCES Movies(MovieId) ON DELETE CASCADE,
    TheaterId INT FOREIGN KEY REFERENCES Theaters(TheaterId) ON DELETE CASCADE,
    ShowDate DATE NOT NULL,
    ShowTime TIME NOT NULL,
    AvailableSeats INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
GO
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Tickets' AND xtype='U')
CREATE TABLE Tickets (
    TicketId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT FOREIGN KEY REFERENCES Users(UserId),
    ShowtimeId INT FOREIGN KEY REFERENCES Showtimes(ShowtimeId),
    SeatNumber NVARCHAR(10),
    BookingDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(20) DEFAULT 'Confirmed',
    TotalPrice DECIMAL(10,2)
);
GO
PRINT 'Database and tables created successfully!';
GO
