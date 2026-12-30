# ✈️ Flight Data Analysis (SQL)

## 📌 Project Overview
This project analyzes a relational flight management database using **SQL (T-SQL / SQL Server)**. It answers 10 real-world business and operational questions—ranging from identifying the busiest airports and top-performing airlines to analyzing passenger spending habits and route pricing.

## 🗂️ Database Schema
The database consists of five normalized tables with primary and foreign key relationships:

| Table | Description | Key Columns |
| :--- | :--- | :--- |
| **`Airports`** | Stores airport details and locations. | `AirportID` (PK), `Name`, `Location`, `Country` |
| **`Airlines`** | Stores airline details and origin countries. | `AirlineID` (PK), `Name`, `Country` |
| **`Flights`** | Tracks flight schedules, routes, and operating airlines. | `FlightID` (PK), `Origin` (FK), `Destination` (FK), `DepartureTime`, `ArrivalTime`, `AirlineID` (FK) |
| **`Passengers`** | Contains passenger demographics and loyalty tiers. | `PassengerID` (PK), `Name`, `DOB`, `FrequentFlyerStatus` |
| **`Tickets`** | Records ticket purchases linking passengers to flights. | `TicketID` (PK), `PassengerID` (FK), `FlightID` (FK), `Price` |

## 🛠️ SQL Concepts & Techniques Used
- **Joins:** Inner joins and self-joins (joining `Airports` twice for Origin and Destination).
- **Common Table Expressions (CTEs):** Structuring complex multi-step queries cleanly.
- **Window Functions:** Using `RANK() OVER (PARTITION BY ... ORDER BY ...)` to handle ties and grouped rankings.
- **Aggregations & Grouping:** `COUNT()`, `SUM()`, `MIN()`, `MAX()`, and `GROUP BY`.
- **Conditional Logic & Date Functions:** `CASE` statements and `DATEDIFF()` for categorizing flight durations.

## 📊 Business Questions Answered
1. **Busiest Airport:** Find the busiest airport based on the total number of departing flights.
2. **Ticket Sales per Airline:** Calculate the total number of tickets sold for each airline.
3. **IndiGo Flight Routes:** List all flights operated by *IndiGo*, displaying full departure and arrival airport names.
4. **Top Airline per Airport:** Identify the leading airline by departure volume for each airport.
5. **Flight Duration Categorization:** Calculate flight duration in hours and categorize each flight as *Short (<2H)*, *Medium (2–5H)*, or *Long (>5H)*.
6. **Passenger Flight History:** Retrieve each passenger's first flight date, last flight date, and total number of flights taken.
7. **Highest Ticket Price per Route:** Find the flight and ticket with the highest price sold for every unique Origin–Destination route.
8. **Top Spender by Loyalty Tier:** Identify the highest-spending passenger within each `FrequentFlyerStatus` group (Gold, Silver, Platinum, None).
9. **Airline Revenue Ranking:** Calculate total tickets sold and total revenue per airline, ranked from highest to lowest revenue.
10. **Passenger's Favorite Airline:** Determine each passenger's most frequently used airline (including ties).

## 🚀 How to Run This Project
1. **Prerequisites:** Install [SQL Server Management Studio (SSMS)](https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms) or Azure Data Studio (any T-SQL compatible environment).
2. **Set Up the Database:**
   - Create a new database (e.g., `CREATE DATABASE FlightDataAnalysis;`).
   - Run the schema creation (`CREATE TABLE`) and sample data insertion (`INSERT INTO`) script.
3. **Execute Analysis Queries:**
   - Run the analysis script to view the results for Questions 1 through 10.

## 📁 Suggested Repository Structure
```text
├── schema_and_data.sql      # Table definitions and sample data inserts
├── flight_analysis.sql      # SQL queries answering Q1 - Q10
└── README.md                # Project documentation
```