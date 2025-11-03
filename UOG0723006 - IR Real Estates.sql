CREATE DATABASE IR_Real_Estates;
USE IR_Real_Estates;

CREATE TABLE Buyer (
    BuyerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15),
    Preferences TEXT
);

CREATE TABLE Seller (
    SellerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15),
    Agency VARCHAR(100)
);

CREATE TABLE Administrator (
    AdministratorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15),
    Department VARCHAR(100)
);

CREATE TABLE Property (
    PropertyID INT AUTO_INCREMENT PRIMARY KEY,
    Address VARCHAR(255) NOT NULL,
    Price DECIMAL(15, 2) NOT NULL,
    Type ENUM('Residential', 'Commercial') NOT NULL,
    Status ENUM('Available', 'Sold', 'Rented') NOT NULL,
    Description TEXT,
    ListingDate DATE,
    SellerID INT,
    FOREIGN KEY (SellerID) REFERENCES Seller(SellerID)
);

CREATE TABLE ResidentialProperty (
    PropertyID INT PRIMARY KEY,
    Bedrooms INT,
    Bathrooms INT,
    SquareFootage INT,
    FOREIGN KEY (PropertyID) REFERENCES Property(PropertyID)
);

CREATE TABLE CommercialProperty (
    PropertyID INT PRIMARY KEY,
    BusinessType VARCHAR(100),
    FOREIGN KEY (PropertyID) REFERENCES Property(PropertyID)
);

CREATE TABLE Transaction (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    PropertyID INT UNIQUE,
    BuyerID INT,
    SellerID INT,
    TransactionDate DATE NOT NULL,
    Amount DECIMAL(15, 2) NOT NULL,
    Status ENUM('Pending', 'Completed', 'Cancelled') NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Property(PropertyID),
    FOREIGN KEY (BuyerID) REFERENCES Buyer(BuyerID),
    FOREIGN KEY (SellerID) REFERENCES Seller(SellerID)
);

CREATE TABLE Appointment (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PropertyID INT,
    BuyerID INT,
    SellerID INT,
    Date DATE NOT NULL,
    Time TIME NOT NULL,
    Status ENUM('Scheduled', 'Completed', 'Cancelled') NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Property(PropertyID),
    FOREIGN KEY (BuyerID) REFERENCES Buyer(BuyerID),
    FOREIGN KEY (SellerID) REFERENCES Seller(SellerID)
);
