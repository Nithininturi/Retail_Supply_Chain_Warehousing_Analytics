-- create a Database
create database NorthPeak_Retail_db;

-- creating tables using ER diagram
-- 1. Suppliers Table
CREATE TABLE suppliers (
    supplier_id VARCHAR(10) PRIMARY KEY,
    supplier_name VARCHAR(100),
    city VARCHAR(50),
    supplier_category VARCHAR(20), -- Truncated in diagram; defaulted to 20
    reliability_rating DECIMAL(3,2),
    contract_since DATE
);

-- 2. Warehouses Table
CREATE TABLE warehouses (
    warehouse_id VARCHAR(10) PRIMARY KEY,
    warehouse_name VARCHAR(100), -- Truncated in diagram; defaulted to 100
    city VARCHAR(50),
    warehouse_type VARCHAR(20),
    storage_capacity_units INT,
    region VARCHAR(20),
    opened_date DATE
);

-- 3. Staff Table
CREATE TABLE staff (
    staff_id VARCHAR(10) PRIMARY KEY,
    staff_name VARCHAR(100),
    hire_date DATE,
    rating DECIMAL(3,2),
    employment_type VARCHAR(20), -- Truncated in diagram; defaulted to 20
    is_active VARCHAR(3)
);

-- 4. Vehicles Table
CREATE TABLE vehicles (
    vehicle_id VARCHAR(10) PRIMARY KEY,
    vehicle_type VARCHAR(20),
    fuel_type VARCHAR(20),
    max_payload_kg DECIMAL(8,2),
    depot_warehouse_id VARCHAR(10), -- Truncated in diagram; matched to warehouses.warehouse_id
    last_service_date DATE,
    is_active VARCHAR(3),
    CONSTRAINT fk_vehicles_warehouse 
        FOREIGN KEY (depot_warehouse_id) REFERENCES warehouses(warehouse_id)
);

-- 5. Purchase Orders Table
CREATE TABLE purchase_orders (
    po_id VARCHAR(20) PRIMARY KEY,
    warehouse_id VARCHAR(10),
    supplier_id VARCHAR(10),
    order_date DATE,
    product_category VARCHAR(30),
    order_priority VARCHAR(10),
    quantity_ordered INT,
    total_cost DECIMAL(12,2),
    CONSTRAINT fk_po_warehouse 
        FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    CONSTRAINT fk_po_supplier 
        FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- 6. Shipments Table
CREATE TABLE shipments (
    shipment_id VARCHAR(20) PRIMARY KEY,
    po_id VARCHAR(20),
    staff_id VARCHAR(10),
    vehicle_id VARCHAR(10),
    dispatch_date DATE,
    arrival_date DATE,
    status VARCHAR(20),
    shipment_attempt SMALLINT, -- Converted from MySQL TINYINT to PostgreSQL SMALLINT
    distance_km DECIMAL(6,2),
    transit_duration_hrs INT,
    CONSTRAINT fk_shipments_po 
        FOREIGN KEY (po_id) REFERENCES purchase_orders(po_id),
    CONSTRAINT fk_shipments_staff 
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
    CONSTRAINT fk_shipments_vehicle 
        FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);
--data import and check
-- sanity check
select * from warehouses;
select * from suppliers;
select * from purchase_orders;
select * from vehicles;
select * from staff;
select * from shipments;

-- Basic Analysis / Data Exploration
-- 1. What is the total number of warehouses?
select count(*) as total_warehouses from warehouses; -- 30

-- 2. What is the total number of purchase orders?
select count(*) as total_purchase_orders from purchase_orders; -- 5000

-- 3. What is the total number of shipments?
select count(*) as total_shipments from shipments; -- 5800

-- 4. What are the different product categories ordered?
select distinct product_category from purchase_orders;
-- "Grocery"
-- "Furniture"
-- "Electronics"
-- "Home & Kitchen"
-- "Apparel"
-- "Stationery"
-- "Personal Care"

-- 5. How many staff members are currently active?
select count(*) from staff where is_active = 'Yes'; -- 105

-- 6. What are the different vehicle types in the fleet?
select distinct vehicle_type from vehicles;
-- "Trailer"
-- "Mini Truck"
-- "Container Truck"
-- "Refrigerated Truck"

-- 7. What is the total cost of all purchase orders?
select sum(total_cost) as total_cost from purchase_orders; --4093689531.08

-- 8. What is the average quantity ordered per purchase order?
select round(avg(quantity_ordered),2) from purchase_orders; -- 1077.91



