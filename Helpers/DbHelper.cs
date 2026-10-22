// =========================================================================
// WHAT THIS FILE DOES: ONE class with ALL database work (connection + 25+ methods). Every page uses DbHelper - single place for all SQL.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Central ADO.NET helper for IndianCarDB SQL Server access.
/// All database interactions go through this class.
/// </summary>
public static class DbHelper
{
    // -------------------------------------------------------
    // Connection string from Web.config
    // -------------------------------------------------------
    public static string ConnectionString
    {
        get { return ConfigurationManager.ConnectionStrings["IndianCarDB"].ConnectionString; }
    }

    /// <summary>Open and return a new SqlConnection (caller must dispose).</summary>
    public static SqlConnection GetConnection()
    {
        return new SqlConnection(ConnectionString);
    }

    // -------------------------------------------------------
    // Execute a non-query (INSERT/UPDATE/DELETE)
    // -------------------------------------------------------
    public static int ExecuteNonQuery(string sql, SqlParameter[] parameters = null)
    {
        using (var conn = GetConnection())
        using (var cmd  = new SqlCommand(sql, conn))
        {
            cmd.CommandType = CommandType.Text;
            if (parameters != null)
                cmd.Parameters.AddRange(parameters);
            conn.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    // -------------------------------------------------------
    // Execute scalar (returns single value)
    // -------------------------------------------------------
    public static object ExecuteScalar(string sql, SqlParameter[] parameters = null)
    {
        using (var conn = GetConnection())
        using (var cmd  = new SqlCommand(sql, conn))
        {
            cmd.CommandType = CommandType.Text;
            if (parameters != null)
                cmd.Parameters.AddRange(parameters);
            conn.Open();
            return cmd.ExecuteScalar();
        }
    }

    // -------------------------------------------------------
    // Fill DataTable (SELECT queries)
    // -------------------------------------------------------
    public static DataTable GetDataTable(string sql, SqlParameter[] parameters = null)
    {
        var dt = new DataTable();
        using (var conn     = GetConnection())
        using (var cmd      = new SqlCommand(sql, conn))
        using (var adapter  = new SqlDataAdapter(cmd))
        {
            cmd.CommandType = CommandType.Text;
            if (parameters != null)
                cmd.Parameters.AddRange(parameters);
            conn.Open();
            adapter.Fill(dt);
        }
        return dt;
    }

    // -------------------------------------------------------
    // Get list of distinct cities from Vehicles table
    // -------------------------------------------------------
    public static DataTable GetCities()
    {
        return GetDataTable(@"
            SELECT DISTINCT City
            FROM   Vehicles
            WHERE  IsAvailable = 1
            ORDER  BY City");
    }

    // -------------------------------------------------------
    // Get available vehicles with optional filters + sort
    // -------------------------------------------------------
    public static DataTable GetVehicles(
        string vehicleType  = null,
        string fuelType     = null,
        string transmission = null,
        string city         = null,
        decimal minPrice    = 0,
        decimal maxPrice    = 9999999,
        string sortBy       = "recommended")
    {
        var parms = new List<SqlParameter>();
        var where = new List<string> { "IsAvailable = 1" };

        if (!string.IsNullOrWhiteSpace(vehicleType))
        {
            where.Add("VehicleType = @VehicleType");
            parms.Add(new SqlParameter("@VehicleType", vehicleType.Trim()));
        }
        if (!string.IsNullOrWhiteSpace(fuelType))
        {
            where.Add("FuelType = @FuelType");
            parms.Add(new SqlParameter("@FuelType", fuelType.Trim()));
        }
        if (!string.IsNullOrWhiteSpace(transmission))
        {
            where.Add("Transmission = @Transmission");
            parms.Add(new SqlParameter("@Transmission", transmission.Trim()));
        }
        if (!string.IsNullOrWhiteSpace(city))
        {
            where.Add("City = @City");
            parms.Add(new SqlParameter("@City", city.Trim()));
        }
        if (maxPrice < 9999999)
        {
            where.Add("PricePerDay BETWEEN @MinPrice AND @MaxPrice");
            parms.Add(new SqlParameter("@MinPrice", minPrice));
            parms.Add(new SqlParameter("@MaxPrice", maxPrice));
        }

        string orderBy;
        switch ((sortBy ?? "recommended").ToLower())
        {
            case "price_asc":  orderBy = "PricePerDay ASC";             break;
            case "price_desc": orderBy = "PricePerDay DESC";            break;
            case "name_asc":   orderBy = "Brand ASC, Model ASC";        break;
            default:           orderBy = "VehicleID DESC";              break; // recommended = latest
        }

        string sql = string.Format(@"
            SELECT VehicleID, Brand, Model, VehicleType, RegistrationNumber,
                   FuelType, Transmission, Seats, City,
                   PricePerDay, ImagePath, Description, IsAvailable, CreatedDate
            FROM   Vehicles
            WHERE  {0}
            ORDER  BY {1}", string.Join(" AND ", where), orderBy);

        return GetDataTable(sql, parms.Count > 0 ? parms.ToArray() : null);
    }

    // -------------------------------------------------------
    // Get single vehicle by ID
    // -------------------------------------------------------
    public static DataRow GetVehicleByID(int vehicleID)
    {
        string sql = @"SELECT * FROM Vehicles WHERE VehicleID = @VehicleID";
        var dt = GetDataTable(sql, new[] { new SqlParameter("@VehicleID", vehicleID) });
        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    // -------------------------------------------------------
    // Insert new vehicle (Admin)
    // -------------------------------------------------------
    public static int InsertVehicle(string brand, string model, string vehicleType,
        string regNo, string fuelType, string transmission, int seats,
        string city, decimal pricePerDay, string imagePath, string description)
    {
        string sql = @"
            INSERT INTO Vehicles
                   (Brand, Model, VehicleType, RegistrationNumber, FuelType,
                    Transmission, Seats, City, PricePerDay, ImagePath, Description, IsAvailable)
            VALUES (@Brand, @Model, @VehicleType, @RegNo, @FuelType,
                    @Transmission, @Seats, @City, @PricePerDay, @ImagePath, @Description, 1);
            SELECT SCOPE_IDENTITY();";

        var parms = new[]
        {
            new SqlParameter("@Brand",        brand),
            new SqlParameter("@Model",        model),
            new SqlParameter("@VehicleType",  vehicleType),
            new SqlParameter("@RegNo",        (object)regNo ?? DBNull.Value),
            new SqlParameter("@FuelType",     fuelType),
            new SqlParameter("@Transmission", transmission),
            new SqlParameter("@Seats",        seats),
            new SqlParameter("@City",         city),
            new SqlParameter("@PricePerDay",  pricePerDay),
            new SqlParameter("@ImagePath",    (object)imagePath ?? DBNull.Value),
            new SqlParameter("@Description",  (object)description ?? DBNull.Value)
        };

        object result = ExecuteScalar(sql, parms);
        return result != null ? Convert.ToInt32(result) : -1;
    }

    // -------------------------------------------------------
    // Toggle availability
    // -------------------------------------------------------
    public static void SetAvailability(int vehicleID, bool isAvailable)
    {
        ExecuteNonQuery(
            "UPDATE Vehicles SET IsAvailable = @IsAvailable WHERE VehicleID = @ID",
            new[]
            {
                new SqlParameter("@IsAvailable", isAvailable ? 1 : 0),
                new SqlParameter("@ID", vehicleID)
            });
    }

    // -------------------------------------------------------
    // Delete vehicle
    // -------------------------------------------------------
    public static void DeleteVehicle(int vehicleID)
    {
        ExecuteNonQuery(
            "DELETE FROM Vehicles WHERE VehicleID = @ID",
            new[] { new SqlParameter("@ID", vehicleID) });
    }

    // =======================================================
    // AUTHENTICATION & USERS
    // =======================================================

    public static int RegisterUser(string fullName, string email, string phone, string password)
    {
        string sql = @"
            INSERT INTO Users (FullName, Email, Phone, PasswordHash)
            VALUES (@FullName, @Email, @Phone, @PasswordHash);
            SELECT SCOPE_IDENTITY();";
            
        var parms = new[]
        {
            new SqlParameter("@FullName", fullName.Trim()),
            new SqlParameter("@Email", email.Trim().ToLower()),
            new SqlParameter("@Phone", string.IsNullOrWhiteSpace(phone) ? (object)DBNull.Value : phone.Trim()),
            new SqlParameter("@PasswordHash", password)
        };
        
        object result = ExecuteScalar(sql, parms);
        return result != null ? Convert.ToInt32(result) : 0;
    }

    public static int ValidateUser(string email, string password)
    {
        string sql = "SELECT UserID FROM Users WHERE Email = @Email AND PasswordHash = @PasswordHash";
        var parms = new[]
        {
            new SqlParameter("@Email", email.Trim().ToLower()),
            new SqlParameter("@PasswordHash", password)
        };
        
        object result = ExecuteScalar(sql, parms);
        return result != null ? Convert.ToInt32(result) : 0;
    }

    public static DataRow GetUserByID(int userID)
    {
        string sql = "SELECT * FROM Users WHERE UserID = @UserID";
        var dt = GetDataTable(sql, new[] { new SqlParameter("@UserID", userID) });
        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    // Get all bookings for a user (joined with Vehicles)
    public static DataTable GetUserBookings(int userID)
    {
        string sql = @"
            SELECT b.BookingID, b.PickupDate, b.DropDate, b.PickupLocation,
                   b.TotalDays, b.GrandTotal, b.Status,
                   v.Brand, v.Model, v.VehicleType, v.ImagePath, v.City
            FROM   Bookings2 b
            INNER JOIN Vehicles v ON b.VehicleID = v.VehicleID
            WHERE  b.UserID = @UserID
            ORDER  BY b.CreatedDate DESC";
        return GetDataTable(sql, new[] { new SqlParameter("@UserID", userID) });
    }

    // Save contact form message
    public static void SaveContactMessage(string fullName, string email, string subject, string message)
    {
        string sql = @"INSERT INTO ContactMessages (FullName, Email, Subject, Message)
                       VALUES (@FullName, @Email, @Subject, @Message)";
        ExecuteNonQuery(sql, new[]
        {
            new SqlParameter("@FullName", fullName),
            new SqlParameter("@Email",    email),
            new SqlParameter("@Subject",  subject),
            new SqlParameter("@Message",  message)
        });
    }

    // =======================================================
    // ADMIN METHODS
    // =======================================================

    /// <summary>Validate login for admin users (IsAdmin = 1).</summary>
    public static int ValidateAdminUser(string email, string password)
    {
        string sql = "SELECT UserID FROM Users WHERE Email=@Email AND PasswordHash=@Pass AND IsAdmin=1";
        object result = ExecuteScalar(sql, new[]
        {
            new SqlParameter("@Email", email.Trim().ToLower()),
            new SqlParameter("@Pass",  password)
        });
        return result != null ? Convert.ToInt32(result) : 0;
    }

    /// <summary>Dashboard stats: total cars, bookings, active users, revenue.</summary>
    public static DataRow GetAdminStats()
    {
        string sql = @"
            SELECT
                (SELECT COUNT(*) FROM Vehicles)                   AS TotalCars,
                (SELECT COUNT(*) FROM Bookings2)                  AS TotalBookings,
                (SELECT COUNT(*) FROM Users WHERE IsAdmin=0)      AS TotalUsers,
                (SELECT ISNULL(SUM(GrandTotal),0) FROM Bookings2) AS TotalRevenue";
        var dt = GetDataTable(sql);
        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    /// <summary>Recent bookings for dashboard table.</summary>
    public static DataTable GetRecentBookings(int top)
    {
        string sql = @"
            SELECT TOP (@Top)
                b.BookingID, b.GrandTotal, b.Status,
                b.PickupDate, b.DropDate, b.CreatedDate,
                u.FullName AS CustomerName,
                v.Brand + ' ' + v.Model AS CarModel
            FROM  Bookings2 b
            INNER JOIN Users    u ON b.UserID    = u.UserID
            INNER JOIN Vehicles v ON b.VehicleID = v.VehicleID
            ORDER BY b.CreatedDate DESC";
        return GetDataTable(sql, new[] { new SqlParameter("@Top", top) });
    }

    /// <summary>All vehicles for admin fleet table with optional filters.</summary>
    public static DataTable GetAllVehiclesAdmin(string fuelType, string status)
    {
        string sql = @"
            SELECT VehicleID, Brand, Model, VehicleType, FuelType,
                   Seats, PricePerDay, IsAvailable, ImagePath
            FROM   Vehicles
            WHERE  (@FuelType = '' OR FuelType = @FuelType)
              AND  (@Status   = '' OR
                    (@Status  = 'Active'   AND IsAvailable = 1) OR
                    (@Status  = 'Inactive' AND IsAvailable = 0))
            ORDER  BY VehicleID DESC";
        return GetDataTable(sql, new[]
        {
            new SqlParameter("@FuelType", string.IsNullOrWhiteSpace(fuelType) ? "" : fuelType),
            new SqlParameter("@Status",   string.IsNullOrWhiteSpace(status)   ? "" : status)
        });
    }

    /// <summary>All bookings for admin manage-bookings table.</summary>
    public static DataTable GetAllBookingsAdmin(string statusFilter)
    {
        string sql = @"
            SELECT b.BookingID, b.GrandTotal, b.Status,
                   b.PickupDate, b.DropDate, b.CreatedDate,
                   b.PickupLocation,
                   u.FullName AS CustomerName,
                   v.Brand + ' ' + v.Model AS CarModel
            FROM  Bookings2 b
            INNER JOIN Users    u ON b.UserID    = u.UserID
            INNER JOIN Vehicles v ON b.VehicleID = v.VehicleID
            WHERE (@Status = '' OR b.Status = @Status)
            ORDER BY b.CreatedDate DESC";
        return GetDataTable(sql, new[]
        {
            new SqlParameter("@Status", string.IsNullOrWhiteSpace(statusFilter) ? "" : statusFilter)
        });
    }

    /// <summary>Update a booking's status.</summary>
    public static void UpdateBookingStatus(int bookingID, string status)
    {
        ExecuteNonQuery(
            "UPDATE Bookings2 SET Status=@Status WHERE BookingID=@ID",
            new[]
            {
                new SqlParameter("@Status", status),
                new SqlParameter("@ID",     bookingID)
            });
    }

    /// <summary>All users for admin manage-users table (with booking count).</summary>
    public static DataTable GetAllUsersAdmin()
    {
        string sql = @"
            SELECT u.UserID, u.FullName, u.Email, u.Phone,
                   (SELECT COUNT(*) FROM Bookings2 WHERE UserID=u.UserID) AS TotalTrips,
                   u.IsAdmin
            FROM  Users u
            WHERE u.IsAdmin = 0
            ORDER BY u.UserID DESC";
        return GetDataTable(sql);
    }

    /// <summary>Soft-delete (or hard-delete) a user account.</summary>
    public static void DeleteUser(int userID)
    {
        ExecuteNonQuery(
            "DELETE FROM Users WHERE UserID=@ID AND IsAdmin=0",
            new[] { new SqlParameter("@ID", userID) });
    }

    /// <summary>Update an existing vehicle record.</summary>
    public static void UpdateVehicle(int vehicleID, string brand, string model,
        string vehicleType, string fuelType, string transmission,
        int seats, decimal pricePerDay, string imagePath, string description)
    {
        string sql = @"
            UPDATE Vehicles SET
                Brand=@Brand, Model=@Model, VehicleType=@VehicleType,
                FuelType=@FuelType, Transmission=@Transmission, Seats=@Seats,
                PricePerDay=@Price, Description=@Desc,
                ImagePath=CASE WHEN @Image='' THEN ImagePath ELSE @Image END
            WHERE VehicleID=@ID";
        ExecuteNonQuery(sql, new[]
        {
            new SqlParameter("@Brand",       brand),
            new SqlParameter("@Model",       model),
            new SqlParameter("@VehicleType", vehicleType),
            new SqlParameter("@FuelType",    fuelType),
            new SqlParameter("@Transmission",transmission),
            new SqlParameter("@Seats",       seats),
            new SqlParameter("@Price",       pricePerDay),
            new SqlParameter("@Desc",        (object)description ?? DBNull.Value),
            new SqlParameter("@Image",       string.IsNullOrWhiteSpace(imagePath) ? "" : imagePath),
            new SqlParameter("@ID",          vehicleID)
        });
    }

    // -----------------------------------------------------------
    // ENQUIRIES
    // -----------------------------------------------------------
    public static DataTable GetAllEnquiries()
    {
        return GetDataTable(@"
            SELECT MessageID, FullName, Email, Subject, Message, CreatedDate, IsRead
            FROM   ContactMessages
            ORDER  BY CreatedDate DESC");
    }

    public static void MarkEnquiryRead(int messageID)
    {
        ExecuteNonQuery("UPDATE ContactMessages SET IsRead=1 WHERE MessageID=@ID",
            new[] { new SqlParameter("@ID", messageID) });
    }

    public static void DeleteEnquiry(int messageID)
    {
        ExecuteNonQuery("DELETE FROM ContactMessages WHERE MessageID=@ID",
            new[] { new SqlParameter("@ID", messageID) });
    }

    // -----------------------------------------------------------
    // REPORTS
    // -----------------------------------------------------------
    public static DataRow GetReportStats()
    {
        string sql = @"
            SELECT
                COUNT(*)                                                    AS TotalBookings,
                ISNULL(SUM(GrandTotal), 0)                                  AS GrossRevenue,
                SUM(CASE WHEN Status='Completed' THEN 1 ELSE 0 END)         AS CompletedTrips,
                SUM(CASE WHEN Status='Cancelled' THEN 1 ELSE 0 END)         AS CancelledTrips
            FROM Bookings2";
        var dt = GetDataTable(sql);
        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    public static DataTable GetMonthlyReport()
    {
        string sql = @"
            SELECT
                DATENAME(month, PickupDate) + ' ' + CAST(YEAR(PickupDate) AS VARCHAR)  AS MonthLabel,
                COUNT(*)                                                                 AS TotalBookings,
                SUM(CASE WHEN Status='Completed' THEN 1 ELSE 0 END)                     AS Completed,
                SUM(CASE WHEN Status='Cancelled' THEN 1 ELSE 0 END)                     AS Cancelled,
                ISNULL(SUM(GrandTotal), 0)                                               AS Revenue
            FROM  Bookings2
            GROUP BY YEAR(PickupDate), MONTH(PickupDate), DATENAME(month, PickupDate)
            ORDER BY YEAR(PickupDate), MONTH(PickupDate)";
        return GetDataTable(sql);
    }

    // -----------------------------------------------------------
    // ADMIN PROFILE
    // -----------------------------------------------------------
    public static DataRow GetAdminProfile(int adminID)
    {
        var dt = GetDataTable("SELECT * FROM Users WHERE UserID=@ID AND IsAdmin=1",
            new[] { new SqlParameter("@ID", adminID) });
        return dt.Rows.Count > 0 ? dt.Rows[0] : null;
    }

    public static void UpdateAdminProfile(int adminID, string fullName, string email, string phone, string address)
    {
        ExecuteNonQuery(@"
            UPDATE Users SET FullName=@Name, Email=@Email, Phone=@Phone, Address=@Addr
            WHERE UserID=@ID AND IsAdmin=1",
            new[]
            {
                new SqlParameter("@Name",  fullName),
                new SqlParameter("@Email", email),
                new SqlParameter("@Phone", phone ?? ""),
                new SqlParameter("@Addr",  address ?? ""),
                new SqlParameter("@ID",    adminID)
            });
    }

    public static bool ChangeAdminPassword(int adminID, string currentPass, string newPass)
    {
        object result = ExecuteScalar(
            "SELECT UserID FROM Users WHERE UserID=@ID AND PasswordHash=@Pass AND IsAdmin=1",
            new[] { new SqlParameter("@ID", adminID), new SqlParameter("@Pass", currentPass) });
        if (result == null) return false;

        ExecuteNonQuery("UPDATE Users SET PasswordHash=@New WHERE UserID=@ID",
            new[] { new SqlParameter("@New", newPass), new SqlParameter("@ID", adminID) });
        return true;
    }
}
