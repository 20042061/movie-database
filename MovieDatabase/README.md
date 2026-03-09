# 🎬 Movie Database – ASP.NET Web Forms Application
> **Full CRUD Management System** for Movies, Theaters, Showtimes, Users, and Tickets

---

## 📁 Project Structure

```
MovieDatabase/
├── App_Code/
│   └── DatabaseHelper.cs    ← ADO.NET data access helper
├── App_Data/
│   ├── MovieDB.mdf          ← SQL Server LocalDB file (auto-created)
│   └── MovieDB_Setup.sql    ← Optional manual SQL script
├── Properties/
│   └── AssemblyInfo.cs
├── Styles/
│   └── site.css             ← Premium dark theme CSS
├── Default.aspx / .cs       ← Dashboard
├── Users.aspx / .cs         ← User Details CRUD
├── Theaters.aspx / .cs      ← Theater/City Hall Details CRUD
├── Movies.aspx / .cs        ← Movie Details CRUD
├── Showtimes.aspx / .cs     ← Showtimes Details CRUD
├── Tickets.aspx / .cs       ← Ticket Details CRUD
├── Site.master / .cs        ← Master layout page
├── Global.asax              ← DB initialization on startup
├── Web.config               ← Connection string config
└── MovieDatabase.csproj     ← Project file
```

---

## 🚀 How to Open & Run

### Prerequisites
- **Visual Studio 2019 or 2022** (Community edition is free)
- **.NET Framework 4.8** (installed with Visual Studio)
- **SQL Server LocalDB** (installed with Visual Studio → "Data storage and processing" workload)

### Steps
1. Open **Visual Studio**
2. **File → Open → Project/Solution**
3. Navigate to `c:\movie database\MovieDatabase\`
4. Open `MovieDatabase.csproj`
5. Press **F5** or click **▶ IIS Express** to run

> The application will **automatically create the database** and all 5 tables on first launch via `Global.asax` → `DatabaseHelper.InitializeDatabase()`.

---

## 🌐 Web Pages

| Page | URL | Description |
|------|-----|-------------|
| Dashboard | `/Default.aspx` | Overview stats and recent bookings |
| Users | `/Users.aspx` | Add, edit, delete users |
| Theaters | `/Theaters.aspx` | Manage theaters/city halls |
| Movies | `/Movies.aspx` | Manage movie catalog |
| Showtimes | `/Showtimes.aspx` | Schedule movie showtimes |
| Tickets | `/Tickets.aspx` | Book and manage tickets |

---

## 🗄️ Database Tables

| Table | Purpose |
|-------|---------|
| `Users` | System users (Admin, Staff, Customer) |
| `Theaters` | Theater / City Hall locations with halls |
| `Movies` | Movie catalog with genre, rating, director |
| `Showtimes` | Scheduled screenings (Movie + Theater FK) |
| `Tickets` | Ticket bookings (User + Showtime FK) |

---

## ✨ Features

- **Full CRUD** on all 5 entities
- **Modal dialogs** for Add/Edit (no page reload)
- **Live search** filtering on all grids
- **Foreign key guards** (can't delete a Theater with active Showtimes, etc.)
- **Auto seat decrement** when a ticket is booked
- **Auto price fill** from selected Showtime when booking
- **Status badges** (Confirmed / Pending / Cancelled) on Tickets
- **Role badges** (Admin / Staff / Customer) on Users
- **Dashboard stat cards** showing live counts
- **Premium dark theme** with sidebar navigation

---

## 🔗 Connection String

Located in `Web.config`:
```xml
<add name="MovieDBConnection"
     connectionString="Data Source=(LocalDB)\MSSQLLocalDB;
                       AttachDbFilename=|DataDirectory|\MovieDB.mdf;
                       Integrated Security=True"
     providerName="System.Data.SqlClient" />
```
The `|DataDirectory|` is automatically resolved to the `App_Data\` folder.

---

## 🛠️ Manual SQL Setup (Alternative)

If you prefer SQL Server Express or SSMS instead of LocalDB:
1. Create a database called `MovieDB` in SSMS
2. Run `App_Data/MovieDB_Setup.sql`
3. Update the connection string in `Web.config` to point to your server
