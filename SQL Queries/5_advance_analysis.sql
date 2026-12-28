-- Top 10 customers by no. of bookings
SELECT customer_id, COUNT(*) As total_bookings
FROM cleaned_uber_bookings
GROUP BY customer_id
ORDER BY total_bookings DESC
LIMIT 10;

-- Top 10 customers by total spending
SELECT customer_id, COUNT(*) As total_bookings,
	ROUND(SUM(booking_value),2) As total_spend
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY customer_id
ORDER BY total_bookings DESC
LIMIT 10;

-- Revenue contri by vehicle type
SELECT vehicle_type, ROUND(SUM(booking_value),2) As total_revenue,
	ROUND(SUM(booking_value) * 100 / SUM(SUM(booking_value)) OVER(),2) AS revenue_percent
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type
ORDER BY total_revenue DESC

-- Rank vehicle type by revenue
SELECT vehicle_type,
    ROUND(SUM(booking_value),2) AS total_revenue,
    RANK() OVER(ORDER BY SUM(booking_value) DESC) AS revenue_rank
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type;

-- Month over month revenue growth
WITH monthly_revenue As (
	SELECT DATE_TRUNC('month', booking_date) AS month,
	SUM(booking_value) AS revenue
	FROM cleaned_uber_bookings
	WHERE booking_status='Completed'
	GROUP BY month
),
revenue_compare AS (
	SELECT month, revenue,
		LAG(revenue) OVER(ORDER BY month) As previous_month_revenue
	FROM monthly_revenue
)
SELECT TO_CHAR(month, 'Mon YYYY') As month,
	ROUND(revenue,2) AS current_revenue,
	ROUND(previous_month_revenue,2) As previous_revenue,
	ROUND((revenue - previous_month_revenue) * 100 / NULLIF(previous_month_revenue,0) , 2) AS growth_percent
FROM revenue_compare
ORDER BY revenue_compare.month;

-- Peak booking hours
SELECT EXTRACT(HOUR FROM booking_time) AS booking_hour,
    COUNT(*) AS total_bookings
FROM cleaned_uber_bookings
GROUP BY booking_hour
ORDER BY total_bookings DESC;

-- Cancellation rate by vehicle type 
SELECT vehicle_type, COUNT(*) AS total_bookings,
	COUNT(*) FILTER(WHERE booking_status IN('Cancelled by Customer', 'Cancelled by Driver')) As cancelled_bookings,
    ROUND(COUNT(*) FILTER(WHERE booking_status IN('Cancelled by Customer', 'Cancelled by Driver')) * 100
	/ NULLIF(COUNT(*), 0),2) AS cancellation_percentage
FROM cleaned_uber_bookings
GROUP BY vehicle_type
ORDER BY cancellation_percentage DESC;

-- Running monthly revenue
WITH monthly_revenue AS (
    SELECT DATE_TRUNC('month', booking_date) AS month,
        SUM(booking_value) AS revenue
    FROM cleaned_uber_bookings
    WHERE booking_status = 'Completed'
    GROUP BY month
)
SELECT TO_CHAR(month, 'Mon YYYY') AS month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(SUM(revenue) OVER (ORDER BY month), 2) AS cumulative_revenue
FROM monthly_revenue
ORDER BY monthly_revenue.month;

-- Top 10 pickup to drop routes
SELECT pickup_location, drop_location, 
	COUNT(*) AS total_rides,
	ROUND(SUM(booking_value),2) As total_revenue,
	ROUND(AVG(ride_distance),2) As avg_distance
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY pickup_location, drop_location
ORDER BY total_rides DESC
LIMIT 10;

-- Best & worst performing day
SELECT TO_CHAR(booking_date, 'Day') AS day_name,
	COUNT(*) AS total_bookings,
    COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_ride,
    ROUND(AVG(booking_value) FILTER(WHERE booking_status='Completed'),2) AS avg_booking_value
FROM cleaned_uber_bookings
GROUP BY day_name
ORDER BY completed_ride DESC;

-- Booking completion rate by hour
SELECT EXTRACT(HOUR FROM booking_time) AS booking_hour,
    COUNT(*) AS total_bookings,
	COUNT(*) FILTER(WHERE booking_status='Completed') As completed_bookings,
    ROUND(COUNT(*) FILTER(WHERE booking_status='Completed') * 100 / NULLIF(COUNT(*),0),2) As completion_percentage
FROM cleaned_uber_bookings
GROUP BY booking_hour
ORDER BY booking_hour;

-- Revenue by pickup location
SELECT pickup_location,
    COUNT(*) AS completed_rides,
    ROUND(SUM(booking_value),2) As total_revenue
FROM cleaned_uber_bookings
WHERE booking_status = 'Completed'
GROUP BY pickup_location
ORDER BY total_revenue DESC
LIMIT 10;

--END
