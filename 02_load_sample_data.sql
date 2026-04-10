-- Sample data for date dimension (simplified to a few dates)
INSERT INTO dw.dim_date (date_key, date, day_of_week, day_of_month, month, month_name, quarter, year, is_weekend, is_holiday)
VALUES 
    (20230101, '2023-01-01', 'Sunday', 1, 1, 'January', 1, 2023, TRUE, TRUE),
    (20230102, '2023-01-02', 'Monday', 2, 1, 'January', 1, 2023, FALSE, FALSE),
    (20230103, '2023-01-03', 'Tuesday', 3, 1, 'January', 1, 2023, FALSE, FALSE),
    (20230104, '2023-01-04', 'Wednesday', 4, 1, 'January', 1, 2023, FALSE, FALSE),
    (20230105, '2023-01-05', 'Thursday', 5, 1, 'January', 1, 2023, FALSE, FALSE),
    (20230106, '2023-01-06', 'Friday', 6, 1, 'January', 1, 2023, FALSE, FALSE),
    (20230107, '2023-01-07', 'Saturday', 7, 1, 'January', 1, 2023, TRUE, FALSE),
    (20230108, '2023-01-08', 'Sunday', 8, 1, 'January', 1, 2023, TRUE, FALSE),
    (20230201, '2023-02-01', 'Wednesday', 1, 2, 'February', 1, 2023, FALSE, FALSE),
    (20230202, '2023-02-02', 'Thursday', 2, 2, 'February', 1, 2023, FALSE, FALSE);

-- Sample data for product dimension
INSERT INTO dw.dim_product (product_id, product_name, category, subcategory, brand, unit_price, unit_cost, effective_date, expiration_date, is_current)
VALUES 
    ('P001', 'Deluxe Laptop', 'Electronics', 'Computers', 'TechPro', 1200.00, 900.00, '2022-01-01', NULL, TRUE),
    ('P002', 'Basic Tablet', 'Electronics', 'Tablets', 'TechPro', 400.00, 250.00, '2022-01-01', NULL, TRUE),
    ('P003', 'Wireless Headphones', 'Electronics', 'Audio', 'SoundMaster', 150.00, 80.00, '2022-01-01', NULL, TRUE),
    ('P004', 'Office Chair', 'Furniture', 'Chairs', 'ComfortPlus', 200.00, 120.00, '2022-01-01', NULL, TRUE),
    ('P005', 'Desk Lamp', 'Furniture', 'Lighting', 'LightWorks', 45.00, 22.00, '2022-01-01', NULL, TRUE);

-- Sample data for store dimension
INSERT INTO dw.dim_store (store_id, store_name, city, region, country, store_type, open_date, close_date, is_active)
VALUES 
    ('S001', 'Downtown Flagship', 'New York', 'Northeast', 'USA', 'Flagship', '2020-01-15', NULL, TRUE),
    ('S002', 'Westside Mall', 'Los Angeles', 'West', 'USA', 'Mall', '2020-03-22', NULL, TRUE),
    ('S003', 'Chicago Central', 'Chicago', 'Midwest', 'USA', 'Street', '2020-05-10', NULL, TRUE),
    ('S004', 'Houston Galleria', 'Houston', 'South', 'USA', 'Mall', '2020-08-05', NULL, TRUE),
    ('S005', 'Miami Beach', 'Miami', 'Southeast', 'USA', 'Street', '2021-01-20', NULL, TRUE);

-- Sample data for customer dimension
INSERT INTO dw.dim_customer (customer_id, customer_name, email, city, region, country, segment, effective_date, expiration_date, is_current)
VALUES 
    ('C001', 'John Smith', 'john.smith@email.com', 'New York', 'Northeast', 'USA', 'Regular', '2022-01-01', NULL, TRUE),
    ('C002', 'Lisa Johnson', 'lisa.johnson@email.com', 'Boston', 'Northeast', 'USA', 'Premium', '2022-01-01', NULL, TRUE),
    ('C003', 'Michael Davis', 'michael.davis@email.com', 'Chicago', 'Midwest', 'USA', 'Regular', '2022-01-01', NULL, TRUE),
    ('C004', 'Sarah Wilson', 'sarah.wilson@email.com', 'Los Angeles', 'West', 'USA', 'Premium', '2022-01-01', NULL, TRUE),
    ('C005', 'Robert Brown', 'robert.brown@email.com', 'Miami', 'Southeast', 'USA', 'Regular', '2022-01-01', NULL, TRUE);

-- Sample data for sales fact table
INSERT INTO dw.fact_sales (date_key, product_key, store_key, customer_key, transaction_id, quantity, unit_price, discount_amount, sales_amount, cost_amount, profit_amount)
VALUES 
    (20230101, 1, 1, 2, 'T00101', 1, 1200.00, 0.00, 1200.00, 900.00, 300.00),
    (20230102, 3, 1, 1, 'T00102', 2, 150.00, 0.00, 300.00, 160.00, 140.00),
    (20230102, 5, 2, 4, 'T00103', 3, 45.00, 5.00, 130.00, 66.00, 64.00),
    (20230103, 2, 3, 3, 'T00104', 1, 400.00, 40.00, 360.00, 250.00, 110.00),
    (20230104, 4, 4, 5, 'T00105', 2, 200.00, 20.00, 380.00, 240.00, 140.00),
    (20230105, 1, 5, 2, 'T00106', 1, 1200.00, 100.00, 1100.00, 900.00, 200.00),
    (20230106, 3, 2, 4, 'T00107', 1, 150.00, 0.00, 150.00, 80.00, 70.00),
    (20230107, 5, 3, 1, 'T00108', 4, 45.00, 10.00, 170.00, 88.00, 82.00),
    (20230108, 2, 1, 3, 'T00109', 2, 400.00, 80.00, 720.00, 500.00, 220.00),
    (20230201, 4, 5, 5, 'T00110', 1, 200.00, 0.00, 200.00, 120.00, 80.00),
    (20230202, 1, 4, 2, 'T00111', 1, 1200.00, 200.00, 1000.00, 900.00, 100.00);