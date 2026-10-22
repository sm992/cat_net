-- ================================================
--  IndianCarDB – Full Database Setup Script
--  Run once to create DB + Tables + Sample Data
-- ================================================

USE master;
GO

-- Drop and recreate database
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'IndianCarDB')
BEGIN
    ALTER DATABASE IndianCarDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE IndianCarDB;
END
GO

CREATE DATABASE IndianCarDB;
GO

USE IndianCarDB;
GO

-- ================================================
--  Vehicles Table
-- ================================================
CREATE TABLE Vehicles (
    VehicleID          INT            PRIMARY KEY IDENTITY(1,1),
    Brand              NVARCHAR(100)  NOT NULL,
    Model              NVARCHAR(100)  NOT NULL,
    VehicleType        NVARCHAR(50)   NOT NULL,   -- Sedan, SUV, Hatchback, MUV, Scooter, Bike
    RegistrationNumber NVARCHAR(30)   NULL,
    FuelType           NVARCHAR(30)   NOT NULL,   -- Petrol, Diesel, Electric, CNG
    Transmission       NVARCHAR(20)   NOT NULL,   -- Manual, Automatic
    Seats              INT            NOT NULL,
    City               NVARCHAR(100)  NOT NULL,
    PricePerDay        DECIMAL(10,2)  NOT NULL,
    ImagePath          NVARCHAR(500)  NULL,
    Description        NVARCHAR(1000) NULL,
    IsAvailable        BIT            NOT NULL DEFAULT 1,
    CreatedDate        DATETIME       NOT NULL DEFAULT GETDATE()
);
GO

-- ================================================
--  Bookings Table (for future use)
-- ================================================
CREATE TABLE Bookings (
    BookingID    INT           PRIMARY KEY IDENTITY(1,1),
    VehicleID    INT           NOT NULL FOREIGN KEY REFERENCES Vehicles(VehicleID),
    CustomerName NVARCHAR(200) NOT NULL,
    Email        NVARCHAR(200) NOT NULL,
    Phone        NVARCHAR(20)  NULL,
    PickupDate   DATE          NOT NULL,
    ReturnDate   DATE          NOT NULL,
    TotalAmount  DECIMAL(10,2) NOT NULL,
    Status       NVARCHAR(20)  NOT NULL DEFAULT 'Pending', -- Pending, Confirmed, Cancelled
    CreatedDate  DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ================================================
--  Sample Vehicle Data – Diverse Indian Fleet
-- ================================================
INSERT INTO Vehicles (Brand, Model, VehicleType, RegistrationNumber, FuelType, Transmission, Seats, City, PricePerDay, ImagePath, Description, IsAvailable)
VALUES
-- Hatchbacks
('Maruti Suzuki', 'Swift',       'Hatchback', 'MH01AB1234', 'Petrol',  'Manual',    5, 'Mumbai',    1200.00, 'https://images.unsplash.com/photo-1609521263047-f8f205293f24?w=600&q=80&auto=format&fit=crop', 'India''s most popular hatchback. Fuel-efficient and city-friendly.',       1),
('Hyundai',       'i20',         'Hatchback', 'MH02CD5678', 'Petrol',  'Automatic', 5, 'Mumbai',    1500.00, 'https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=600&q=80&auto=format&fit=crop', 'Premium hatchback with sunroof and advanced infotainment.',                1),
('Maruti Suzuki', 'Baleno',      'Hatchback', 'GJ01EF9012', 'Petrol',  'Automatic', 5, 'Ahmedabad', 1300.00, 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=600&q=80&auto=format&fit=crop', 'Sleek premium hatchback with excellent fuel economy.',                    1),
('Renault',       'Kwid',        'Hatchback', 'RJ14GH3456', 'Petrol',  'Manual',    5, 'Jaipur',     900.00, 'https://images.unsplash.com/photo-1502877338535-766e1452684a?w=600&q=80&auto=format&fit=crop', 'Budget-friendly compact hatchback perfect for city commutes.',            1),
-- Sedans
('Honda',         'City',        'Sedan',     'DL01IJ7890', 'Petrol',  'Automatic', 5, 'Delhi',     2000.00, 'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?w=600&q=80&auto=format&fit=crop', 'India''s best-selling sedan with refined interiors.',                     1),
('Maruti Suzuki', 'Ciaz',        'Sedan',     'KA05KL2345', 'Petrol',  'Automatic', 5, 'Bangalore', 1800.00, 'https://images.unsplash.com/photo-1567818735868-e71b99932e29?w=600&q=80&auto=format&fit=crop', 'Spacious and comfortable sedan for long drives.',                         1),
('Hyundai',       'Verna',       'Sedan',     'TN09MN6789', 'Diesel',  'Manual',    5, 'Hyderabad', 1700.00, 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=600&q=80&auto=format&fit=crop', 'Sporty turbocharged sedan with premium features.',                        1),
-- SUVs
('Tata',          'Nexon',       'SUV',       'MH03OP1234', 'Diesel',  'Manual',    5, 'Pune',      1800.00, 'https://images.unsplash.com/photo-1526726538690-5cbf956ae2fd?w=600&q=80&auto=format&fit=crop', '5-star safety rated compact SUV built in India.',                         1),
('Hyundai',       'Creta',       'SUV',       'KA03QR5678', 'Petrol',  'Automatic', 5, 'Bangalore', 2000.00, 'https://images.unsplash.com/photo-1600712242805-5f78671b24da?w=600&q=80&auto=format&fit=crop', 'India''s favourite compact SUV with premium feel.',                       1),
('Kia',           'Seltos',      'SUV',       'GJ06ST9012', 'Petrol',  'Automatic', 5, 'Surat',     2200.00, 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=600&q=80&auto=format&fit=crop', 'Feature-loaded mid-size SUV with large touchscreen.',                     1),
('Mahindra',      'Thar',        'SUV',       'RJ02UV3456', 'Diesel',  'Manual',    4, 'Jaipur',    2500.00, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80&auto=format&fit=crop', 'Iconic off-road 4x4 SUV for adventure trips.',                            1),
('MG',            'Hector',      'SUV',       'DL03WX7890', 'Petrol',  'Automatic', 5, 'Delhi',     3000.00, 'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=600&q=80&auto=format&fit=crop', 'Connected smart SUV with panoramic sunroof and ADAS.',                    1),
-- MUVs / MPVs
('Toyota',        'Innova Crysta','MUV',      'MH04YZ1234', 'Diesel',  'Automatic', 7, 'Mumbai',    2800.00, 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=600&q=80&auto=format&fit=crop', 'Premium 7-seater MPV for family trips and tours.',                        1),
('Maruti Suzuki', 'Ertiga',      'MUV',       'GJ01AB4567', 'Petrol',  'Automatic', 7, 'Vadodara',  1600.00, 'https://images.unsplash.com/photo-1558981852-426c349773b3?w=600&q=80&auto=format&fit=crop', 'Comfortable 7-seater family MPV at an affordable price.',                 1),
-- Scooters
('Honda',         'Activa 6G',   'Scooter',   'MH01PQ2345', 'Petrol',  'Automatic', 2, 'Pune',       500.00, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80&auto=format&fit=crop', 'India''s best-selling scooter – zippy and fuel-efficient.',               1),
('TVS',           'Jupiter',     'Scooter',   'KA01RS6789', 'Petrol',  'Automatic', 2, 'Bangalore',  450.00, 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=600&q=80&auto=format&fit=crop', 'Smooth city scooter with best-in-class comfort.',                         1),
-- Bikes
('Royal Enfield', 'Classic 350', 'Bike',      'RJ06TU0123', 'Petrol',  'Manual',    2, 'Jaipur',     700.00, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80&auto=format&fit=crop', 'Classic retro cruiser motorcycle – iconic on Indian highways.',           1),
('Bajaj',         'Pulsar NS200','Bike',       'MH12VW4567', 'Petrol',  'Manual',    2, 'Pune',       650.00, 'https://images.unsplash.com/photo-1558981852-426c349773b3?w=600&q=80&auto=format&fit=crop', 'Sporty naked streetfighter motorcycle for thrill seekers.',               0),
-- Electric
('Tata',          'Nexon EV',    'SUV',       'MH06XY8901', 'Electric','Automatic', 5, 'Mumbai',    2500.00, 'https://images.unsplash.com/photo-1526726538690-5cbf956ae2fd?w=600&q=80&auto=format&fit=crop', 'India''s best-selling electric SUV with 400 km range.',                  1),
('Ola',           'S1 Pro',      'Scooter',   'KA10ZA2345', 'Electric','Automatic', 2, 'Bangalore',  600.00, 'https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=600&q=80&auto=format&fit=crop', 'India''s premium electric scooter with 181 km range.',                   1);
GO

-- Verify
SELECT COUNT(*) AS TotalVehicles FROM Vehicles;
SELECT COUNT(*) AS AvailableVehicles FROM Vehicles WHERE IsAvailable = 1;
GO
