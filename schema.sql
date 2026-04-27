-- Users Table
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    signup_date DATE
);

-- Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    base_price DECIMAL(10,2)
);

-- Price History Table
CREATE TABLE Price_History (
    id INT PRIMARY KEY,
    product_id INT,
    price DECIMAL(10,2),
    timestamp DATETIME,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- User Events Table
CREATE TABLE User_Events (
    event_id INT PRIMARY KEY,
    user_id INT,
    product_id INT,
    event_type VARCHAR(50),
    event_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
