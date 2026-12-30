-- Flight Data Analysis
-- Answer the following questions, regarding Flight Data 
-- Q1: Find the busiest airport by the number of flights taking off
SELECT TOP 1
	a.Name, 
	COUNT(*) AS NoOfDepartures
FROM Flights f
	JOIN Airports a 
		ON f.Origin = a.AirportID
GROUP BY a.Name
ORDER BY NoOfDepartures DESC

-- Q2: Total number of tickets sold per airline
SELECT
	a.Name,
	COUNT(t.TicketID) AS NoOfTickets
FROM Flights f
	JOIN Tickets t
		ON f.FlightID = t.FlightID
	JOIN Airlines a 
		ON f.AirlineID = a.AirlineID
GROUP BY a.Name
ORDER BY NoOfTickets DESC

-- Q3: List all flights operated by 'IndiGo' with airport names (Origin and Destination)
SELECT 
	f.FlightID,
	origin.Name AS DepartureAirport,
	destination.Name AS ArrivalAirport
FROM Flights f
	JOIN Airports origin
		ON f.Origin = origin.AirportID
	JOIN Airports destination
		ON f.Destination = destination.AirportID
WHERE f.AirlineID = 5

-- Q4: For each airport, show the top airline by number of flights departing from there
WITH Rank_CTE AS (
	SELECT
		*,
		RANK () OVER (PARTITION BY Origin ORDER BY NoOfFlights DESC) as rn
	FROM (
		SELECT
			f.Origin,
			f.AirlineID,
			COUNT(*) AS NoOfFlights
		FROM Flights f
		GROUP BY f.AirlineID, f.Origin
	) t
)

SELECT
	a.Name,
	al.Name,
	r.NoOfFlights
FROM Rank_CTE r
	JOIN Airports a
		ON r.Origin = a.AirportID
	JOIN Airlines al
		ON r.AirlineID = al.AirlineID
WHERE rn = 1

-- Q5: For each flight, show time taken in hours and categorize it as Short (<2H), Medium (2-5H), Long (>5H)
SELECT 
	FlightID,
	DATEDIFF(HOUR, DepartureTime, ArrivalTime) AS FlightDuration, 
	CASE 
		WHEN DATEDIFF(HOUR, DepartureTime, ArrivalTime) <= 2 THEN 'Short Flight'
		WHEN DATEDIFF(HOUR, DepartureTime, ArrivalTime) > 2 AND DATEDIFF(HOUR, DepartureTime, ArrivalTime) < 5 THEN 'Medium Flight'
		WHEN DATEDIFF(HOUR, DepartureTime, ArrivalTime) > 5 THEN 'Long Flight'
	END AS FlightCategory
FROM Flights

-- Q6: Show each passenger's first and last flight dates and number of flights
SELECT
	t.PassengerID,
	p.Name,
	MIN(f.DepartureTime) AS FirstFlight,
	MAX(f.DepartureTime) AS LastFlight,
	COUNT(f.FlightID) AS NoOfFlights
FROM Tickets t
	JOIN Flights f
		ON t.FlightID = f.FlightID
	JOIN Passengers p
		ON t.PassengerID = p.PassengerID
GROUP BY t.PassengerID, p.Name;

-- Q7: Find flights with the highest price ticket sold for each route (Origin + Destination)
WITH Route_CTE AS (
	SELECT
		f.FlightID,
		f.Origin,
		f.Destination,
		t.TicketID,
		t.Price,
		RANK () OVER (PARTITION BY f.Origin, f.Destination ORDER BY t.Price DESC) AS rnk
	FROM Tickets t
		JOIN Flights f
			ON t.FlightID = f.FlightID 
)

SELECT 
	a1.Name AS Origin,
	a2.Name AS Destination,
	r.Price,
	r.TicketID
FROM Route_CTE r
	JOIN Airports a1
		ON r.Origin = a1.AirportID
	JOIN Airports a2
		ON r.Destination = a2.AirportID
WHERE rnk = 1;

-- Q8: Find the highest spending passenger in each Frequent Flyer Status Group
WITH PassengerRank_CTE AS (
	SELECT
		p.FrequentFlyerStatus,
		p.PassengerID,
		p.Name,
		SUM(t.Price) AS TotalSpend,
		RANK () OVER(PARTITION BY p.FrequentFlyerStatus ORDER BY SUM(t.Price) DESC) AS rank
	FROM Passengers p
		JOIN Tickets t
			ON p.PassengerID = t.PassengerID
		JOIN Flights f
			ON f.FlightID = t.FlightID
	GROUP BY p.FrequentFlyerStatus, p.PassengerID, p.Name
)

SELECT 
	*
FROM PassengerRank_CTE
WHERE rank = 1

-- Q9: Find the total revenue and number of tickets sold for each airline, and rank the airlines based on total revenue
SELECT
	a.Name,
	COUNT(*) AS NoOfTicketsSold,
	SUM(t.Price) AS AirlineRevenue
FROM Tickets t
	JOIN Flights f
		ON t.FlightID = f.FlightID
	JOIN Airlines a
		ON f.AirlineID = a.AirlineID
GROUP BY a.Name 
ORDER BY AirlineRevenue DESC

-- Q10: For each passenger, identify their most frequently used airline. If a passenger has used multiple airlines with the highest usage, show all airlines
SELECT 
	t.PassengerID,
	PassengerName,
	AirlineName,
	TimesUsed
FROM (
	SELECT
		t.PassengerID,
		p.Name AS PassengerName,
		a.Name AS AirlineName,
		f.AirlineID,
		COUNT(*) AS TimesUsed,
		RANK () OVER (PARTITION BY t.PassengerID ORDER BY COUNT(*) DESC ) AS rnk
	FROM Tickets t
		JOIN Flights f
			ON t.FlightID = f.FlightID
		JOIN Airlines a
			ON f.AirlineID = a.AirlineID
		JOIN Passengers p
			ON p.PassengerID = t.PassengerID
	GROUP BY t.PassengerID, f.AirlineID, a.Name, p.Name
	) t
WHERE rnk = 1
