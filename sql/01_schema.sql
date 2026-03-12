-- FILE: sql/01_schema.sql

-- RETAIL DATA WAREHOUSE - SCHEMA DEFINITION

-- Author: Tiago Simões | Version: 1.0

CREATE SCHEMA IF NOT EXISTS retail;

-- DIMENSION: Customers

CREATE TABLE retail.dim_customers (
customer_id VARCHAR(50) PRIMARY KEY,
customer_unique_id VARCHAR(50) NOT NULL,
zip_code VARCHAR(10),
city VARCHAR(100),
state CHAR(2),
created_at TIMESTAMP DEFAULT NOW()
);

-- DIMENSION: Products

CREATE TABLE retail.dim_products (
product_id VARCHAR(50) PRIMARY KEY,
category_name VARCHAR(100),
weight_g NUMERIC(10,2),
length_cm NUMERIC(8,2),
height_cm NUMERIC(8,2),
width_cm NUMERIC(8,2)
);

-- FACT: Orders

CREATE TABLE retail.fact_orders (
order_id VARCHAR(50) PRIMARY KEY,
customer_id VARCHAR(50) REFERENCES retail.dim_customers(customer_id),
order_status VARCHAR(20) NOT NULL,
purchase_timestamp TIMESTAMP,
approved_at TIMESTAMP,
delivered_at TIMESTAMP,
estimated_delivery DATE,
CONSTRAINT chk_status CHECK (order_status IN (
'delivered','shipped','canceled','unavailable',
'processing','invoiced','created','approved'))
);

-- FACT: Order Items

CREATE TABLE retail.fact_order_items (
)