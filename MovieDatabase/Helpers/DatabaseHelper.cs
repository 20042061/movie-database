using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace MovieDatabase
{
    public static class DatabaseHelper
    {
        private static readonly string connStr = ConfigurationManager.ConnectionStrings["MovieDBConnection"].ConnectionString;

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connStr);
        }

        public static DataTable ExecuteQuery(string sql, SqlParameter[] parameters = null)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                        cmd.Parameters.AddRange(parameters);
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);
                }
            }
            return dt;
        }

        public static int ExecuteNonQuery(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                        cmd.Parameters.AddRange(parameters);
                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public static object ExecuteScalar(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                        cmd.Parameters.AddRange(parameters);
                    conn.Open();
                    return cmd.ExecuteScalar();
                }
            }
        }

        public static void InitializeDatabase()
        {
            string createUsersTable = @"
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
                )";

            string createTheatersTable = @"
                IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Theaters' AND xtype='U')
                CREATE TABLE Theaters (
                    TheaterId INT PRIMARY KEY IDENTITY(1,1),
                    TheaterName NVARCHAR(100) NOT NULL,
                    City NVARCHAR(100) NOT NULL,
                    Hall NVARCHAR(50) NOT NULL,
                    Capacity INT NOT NULL,
                    Address NVARCHAR(255),
                    ContactPhone NVARCHAR(20)
                )";

            string createMoviesTable = @"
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
                )";

            string createShowtimesTable = @"
                IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Showtimes' AND xtype='U')
                CREATE TABLE Showtimes (
                    ShowtimeId INT PRIMARY KEY IDENTITY(1,1),
                    MovieId INT FOREIGN KEY REFERENCES Movies(MovieId) ON DELETE CASCADE,
                    TheaterId INT FOREIGN KEY REFERENCES Theaters(TheaterId) ON DELETE CASCADE,
                    ShowDate DATE NOT NULL,
                    ShowTime TIME NOT NULL,
                    AvailableSeats INT NOT NULL,
                    Price DECIMAL(10,2) NOT NULL
                )";

            string createTicketsTable = @"
                IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Tickets' AND xtype='U')
                CREATE TABLE Tickets (
                    TicketId INT PRIMARY KEY IDENTITY(1,1),
                    UserId INT FOREIGN KEY REFERENCES Users(UserId),
                    ShowtimeId INT FOREIGN KEY REFERENCES Showtimes(ShowtimeId),
                    SeatNumber NVARCHAR(10),
                    BookingDate DATETIME DEFAULT GETDATE(),
                    Status NVARCHAR(20) DEFAULT 'Confirmed',
                    TotalPrice DECIMAL(10,2)
                )";

            ExecuteNonQuery(createUsersTable);
            ExecuteNonQuery(createTheatersTable);
            ExecuteNonQuery(createMoviesTable);
            ExecuteNonQuery(createShowtimesTable);
            ExecuteNonQuery(createTicketsTable);
        }
    }
}
