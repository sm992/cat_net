# IndianCar - Car Rental System
## PROJECT GUIDE (read this before your viva / demo)

---

## 1. What is this project?

A **complete car rental website** built with:
- **ASP.NET Web Forms** (front-end + back-end C#)
- **SQL Server LocalDB** (database)
- **IIS Express** (web server - runs the project)

**Demo login accounts (already created):**

| Role  | Email                 | Password |
|-------|-----------------------|----------|
| User  | rahul@example.com     | demo123  |
| User  | priya@example.com     | demo123  |
| User  | amit@example.com      | demo123  |
| Admin | admin@indiancar.com   | admin123 |

---

## 2. The 3-Tier Architecture (very common viva question)

Say it like this: *"My project follows 3-tier architecture:"*

| Tier | What it is | In my project |
|------|-----------|---------------|
| **Presentation** | What user sees | `.aspx` pages (Home, Cars, Checkout, Admin pages) |
| **Business Logic** | Rules + code | `.aspx.cs` code-behind files + `Helpers/DbHelper.cs` |
| **Database** | Data storage | SQL Server LocalDB - tables: Users, Vehicles, Bookings2, ContactMessages |

---

## 3. Main modules (pages)

**Public website (customer):**
- `Default.aspx` - Home page with search + featured cars
- `Cars.aspx` - All cars with filters (city, price, fuel, transmission)
- `CarDetails.aspx` - Full details of one car + Book Now
- `Booking.aspx` - Select dates, time, pickup/drop location
- `Checkout.aspx` - Final bill (price x days) + Confirm booking
- `BookingSuccess.aspx` - Booking ID + email confirmation status
- `Login.aspx` / `Register.aspx` - User account pages
- `MyBookings.aspx` - Customer sees their bookings + status
- `Contact.aspx` - Message goes to admin's Enquiries

**Admin panel (`Admin/` folder):**
- `Dashboard.aspx` - 4 stat cards + recent bookings
- `ManageCars.aspx` / `AddCar.aspx` - Add, edit, delete cars (with image upload)
- `ManageBookings.aspx` - Change booking status (Confirm / Complete / Cancel)
- `ManageUsers.aspx` - See and delete users
- `Enquiries.aspx` - Read messages from Contact page
- `Reports.aspx` - Total bookings, revenue, month-wise table
- `Settings.aspx` - Admin profile + change password

---

## 4. How a booking works (step by step - say this in demo)

1. Customer searches car on **Cars.aspx** → clicks a car
2. **CarDetails.aspx** shows full info → clicks **Book Now**
   - Car ID saved in `Session["BookingVehicleID"]` (Session = memory of one user on the server)
3. **Booking.aspx** - selects pickup/drop date, time, locations → saved in Session
4. **Checkout.aspx** - shows bill:
   ```
   Total = PricePerDay x Number of Days
   ```
   → user fills name/email/phone/address → clicks **Confirm Booking**
5. Booking row inserted into **Bookings2** table (using SQL **parameters** - no SQL injection)
6. **Confirmation email** sent with booking details (uses SMTP settings from Web.config)
7. **BookingSuccess.aspx** shows the new Booking ID

---

## 5. New feature: Email confirmation (how it works - simple!)

*"After a booking is saved, the system sends a confirmation email to the customer:"*

1. `Checkout.aspx.cs` calls `SendBookingConfirmationEmail(...)` right after the INSERT
2. Standard C# classes `MailMessage` + `SmtpClient` send the mail
3. SMTP settings (server, port) live in **Web.config** `mailSettings`
4. The whole email code is inside `try-catch` - if email fails, the **booking is never lost**

The success page shows the Booking ID and whether the email was sent.

---

## 6. New feature: Email confirmation (how it works)

In `Checkout.aspx.cs` after the booking is saved:

```csharp
MailMessage mail = new MailMessage();   // to, subject, body
new SmtpClient().Send(mail);            // SmtpClient reads SMTP settings from Web.config
```

- SMTP settings are in **Web.config** (`<system.net><mailSettings>`)
- The `try/catch` guarantees: **even if email fails, the booking is never lost**
- To send real emails: put your Gmail + App Password in Web.config (see comments there)

---

## 7. Security points (impress the examiner)

- **SQL Injection - prevented**: every query uses `SqlParameter` (`@UserID` etc.), never string join
- **Admin panel protection**: `Admin/Admin.Master.cs` checks `Session["AdminID"]` on every page load - if not admin, redirects to AdminLogin
- **Passwords**: stored/checked in Users table via `DbHelper.ValidateUser`
- **Session-based login**: `Session["UserID"] == null` means "not logged in" - checked on Booking, Checkout, MyBookings

---

## 8. Common viva questions + answers

**Q: What is a Master Page?**
A: A common layout template. `Site.Master` = public site (navbar + footer), `Admin.Admin.Master` = admin panel layout. Pages fill the `ContentPlaceHolder` area.

**Q: What is the difference between CodeBehind and CodeFile?**
A: `CodeBehind` = code is already compiled into `bin/IndianCar.dll` (Web Application project - what I use). `CodeFile` = code compiled at runtime (Web Site project).

**Q: What is ViewState?**
A: ASP.NET keeps form values across page reloads by saving them in a hidden field `__VIEWSTATE`.

**Q: What is Session?**
A: Server-side memory for one user (identified by a cookie). I use it for login (`UserID`) and the booking flow (`BookingVehicleID`, dates...).

**Q: Why did you put all SQL in DbHelper?**
A: Single point for database work - one connection string, one place to fix errors (called "Helper class" pattern).

**Q: Which design pattern / architecture?**
A: 3-tier (Presentation - Business Logic - Database) with a helper class for data access.

**Q: What is SCOPE_IDENTITY()?**
A: Returns the ID just created by INSERT - used to get the new BookingID after saving a booking.

**Q: How does the email confirmation work?**
A: C# `MailMessage` + `SmtpClient` send the mail using settings from Web.config. The code is wrapped in try-catch, so even if email fails the booking is saved safely.

**Q: How do you prevent SQL injection?**
A: Parameterized queries (`SqlParameter`) everywhere - user input is never joined into SQL text.

**Q: What server does the project run on?**
A: IIS Express (configured in Visual Studio) at http://localhost:52100/

---

## 9. Project structure (folder tree)

```
C:\cat_net\
|-- Default.aspx / Cars.aspx / Booking.aspx / Checkout.aspx ...   (public pages)
|-- Site.Master                                                   (public layout)
|-- Helpers\DbHelper.cs                                           (ALL database code)
|-- Admin\                                                        (admin panel)
|   |-- Admin.Master / Dashboard / ManageCars / ManageBookings ...
|-- css\                                                          (stylesheets)
|-- bin\IndianCar.dll                                             (compiled project)
|-- Web.config                                                    (settings: DB + SMTP)
```

---

## 10. 60-second demo script (what to click in front of examiner)

1. **Home** → *"This is the home page with search and featured cars from the database"*
2. **Cars** → apply a filter → *"Filters work with SQL queries in DbHelper"*
3. Click a car → **Book Now** → *"Selection stored in Session"*
4. Pick dates → **Continue** → *show the bill: rate x days*
5. **Login/Register** if asked → *"Session UserID is created on login"*
6. **Confirm Booking** → *show Booking Success page + email message*
7. Login as **admin@indiancar.com / admin123** → **Dashboard** →
   *"Four stats from SQL aggregate queries - COUNT and SUM"*
8. **Reports** → *"Month-wise report from one GROUP BY query"*
