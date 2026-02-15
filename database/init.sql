CREATE DATABASE IF NOT EXISTS BusinessFlowDb;
USE BusinessFlowDb;

CREATE TABLE IF NOT EXISTS Users (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Role VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS WorkItems (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    Description TEXT,
    Status VARCHAR(50) DEFAULT 'Pending',
    AssignedUserId INT,
    FOREIGN KEY (AssignedUserId) REFERENCES Users(Id)
);

-- Seed some initial data
INSERT INTO Users (Name, Email, Role) VALUES 
('Admin User', 'admin@example.com', 'Admin'),
('Regular User', 'user@example.com', 'User');

INSERT INTO WorkItems (Title, Description, Status, AssignedUserId) VALUES 
('Setup Database', 'Create the initial database schema', 'Completed', 1),
('Create API', 'Implement the .NET Core API', 'Pending', 1);
