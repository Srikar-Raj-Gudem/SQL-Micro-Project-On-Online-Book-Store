# online-Book-Store
# Online Bookstore Database System

## Project Overview
A comprehensive relational database management system designed for an online bookstore, implementing normalized database design principles with SQL/PostgreSQL. This project demonstrates advanced SQL query capabilities for business analytics, inventory management, and customer behavior analysis.

## Database Architecture

### Schema Design
The database consists of three interconnected normalized tables ensuring data integrity through primary and foreign key relationships:

- **Books Table**: Stores book inventory with attributes (Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
- **Customers Table**: Manages customer information (Customer_ID, Name, Email, Phone, City, Country)
- **Orders Table**: Tracks transactions with foreign key relationships to Books and Customers (Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)

## Key Features

### Basic Query Operations
- Genre-based book filtering and retrieval
- Temporal data analysis (publication years, order dates)
- Geographic customer segmentation
- Stock level monitoring and inventory management
- Price analysis and comparison

### Advanced Analytics
- **Revenue Analysis**: Total revenue calculation and customer spending patterns
- **Sales Performance**: Genre-wise book sales tracking and author performance metrics
- **Customer Behavior**: Repeat customer identification and order frequency analysis
- **Inventory Optimization**: Real-time stock calculations after order fulfillment
- **Product Insights**: Most frequently ordered books and top-performing titles by price/genre

## Technical Implementation

### SQL Techniques Demonstrated
- Complex JOIN operations (INNER JOIN, LEFT JOIN) for multi-table data aggregation
- Aggregate functions (SUM, AVG, COUNT) for statistical analysis
- Window functions and subqueries for advanced data extraction
- GROUP BY and HAVING clauses for categorical analysis
- COALESCE function for NULL handling in left join scenarios
- Date range filtering for temporal analysis

### Sample Queries Include
- Top 3 most expensive books by genre
- Customers with spending exceeding specific thresholds
- Stock remaining calculations after order fulfillment
- Most frequently ordered books with customer details
- Average price analysis by genre

## Business Use Cases
- **Inventory Management**: Track stock levels and identify books requiring restocking
- **Customer Analytics**: Identify high-value customers and repeat purchasers
- **Sales Optimization**: Analyze genre performance and author popularity
- **Revenue Tracking**: Monitor total sales and order patterns by date
- **Geographic Insights**: Understand customer distribution across cities and countries

## Technologies Used
- **Database**: PostgreSQL
- **Query Language**: SQL
- **Design Principles**: Database Normalization (3NF), Referential Integrity

## Query Performance Highlights
- 20+ complex SQL queries ranging from basic filtering to multi-table aggregations
- Efficient use of indexes through primary key constraints
- Optimized JOIN operations for minimal computational overhead
- Proper NULL handling in analytical queries

## Future Enhancements
- Implementation of stored procedures for recurring analytical tasks
- Addition of views for frequently accessed query results
- Integration with data visualization tools (Power BI, Tableau)
- Expansion of schema to include ratings, reviews, and wishlist functionality

---

*This project demonstrates proficiency in relational database design, SQL query optimization, and business intelligence through data-driven insights.*
