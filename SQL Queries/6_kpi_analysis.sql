-- KPIs
CREATE OR REPLACE VIEW vw_overall_kpis AS
SELECT COUNT(*) AS total_bookings,
    COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_rides,
    COUNT(*) FILTER(WHERE booking_status IN('Cancelled by Customer','Cancelled by Driver')) AS cancelled_rides,
    COUNT(*) FILTER(WHERE booking_status='Incomplete') AS incomplete_rides,
    COUNT(*) FILTER(WHERE booking_status='No Driver Found') AS no_driver_found,
    ROUND(COUNT(*) FILTER(WHERE booking_status='Completed') * 100 / NULLIF(COUNT(*),0) ,2) AS completion_rate,
    ROUND(SUM(booking_value) FILTER(WHERE booking_status='Completed'), 2) AS total_revenue,
    ROUND(AVG(booking_value) FILTER(WHERE booking_status='Completed'), 2) AS avg_booking_value,
    ROUND(AVG(ride_distance) FILTER(WHERE booking_status='Completed'), 2) AS avg_ride_distance
FROM cleaned_uber_bookings;
SELECT * FROM vw_overall_kpis;

-- Monthly Performance report
CREATE OR REPLACE VIEW vw_monthly_performance AS
SELECT TO_CHAR(booking_date, 'Mon YYYY') AS month,
    COUNT(*) AS total_bookings,
    COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_rides,
    COUNT(*) FILTER(WHERE booking_status IN('Cancelled by Customer', 'Cancelled by Driver')) AS cancelled_rides,
    ROUND(SUM(booking_value) FILTER(WHERE booking_status='Completed'), 2) AS revenue,
    ROUND(COUNT(*) FILTER(WHERE booking_status='Completed') * 100 / NULLIF(COUNT(*),0) ,2) AS completion_rate
FROM cleaned_uber_bookings
GROUP BY DATE_TRUNC('month', booking_date), month
ORDER BY DATE_TRUNC('month', booking_date);
SELECT * FROM vw_monthly_performance;

-- Vehicle performance report
CREATE OR REPLACE VIEW vw_vehicle_performance AS
SELECT vehicle_type,
	COUNT(*) AS total_bookings,
    COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_rides,
    ROUND(SUM(booking_value) FILTER(WHERE booking_status='Completed'),2) AS revenue,
    ROUND(AVG(ride_distance) FILTER(WHERE booking_status='Completed'),2) AS avg_distance,
    ROUND(AVG(driver_ratings) FILTER(WHERE booking_status='Completed'),2) AS avg_driver_rating
FROM cleaned_uber_bookings
GROUP BY vehicle_type
ORDER BY revenue DESC;
SELECT * FROM vw_vehicle_performance;

-- Customer retention indicator
WITH customer_activity AS (
	SELECT customer_id,
		COUNT(*) AS total_bookings,
        COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_rides,
        MIN(booking_date) AS first_booking,
        MAX(booking_date) AS last_booking
    FROM cleaned_uber_bookings
    GROUP BY customer_id
)
SELECT COUNT(*) AS total_customers,
    COUNT(*) FILTER(WHERE completed_rides = 1) AS one_time_customers,
    COUNT(*) FILTER(WHERE completed_rides > 1) AS repeat_customers,
	ROUND((COUNT(*) FILTER(WHERE completed_rides > 1)) * 100.0 / COUNT(*),2) AS repeat_customer_percentage
FROM customer_activity;

-- Cancellation reason report
SELECT 
	CASE
		WHEN booking_status='Cancelled by Customer' THEN 'customer'
		WHEN booking_status='Cancelled by Driver' THEN 'driver'
	END AS cancelled_by,
	CASE 
		WHEN booking_status='Cancelled by Customer' THEN customer_cancellation_reason
		WHEN booking_status='Cancelled by Driver' THEN driver_cancellation_reason
	END AS cancellation_reason,
	COUNT(*) AS total_cancellations
FROM cleaned_uber_bookings
WHERE booking_status IN('Cancelled by Customer','Cancelled by Driver')
GROUP BY 1,2
ORDER BY 3 DESC

-- REVENUE 
SELECT vehicle_type,
    COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_rides,
    ROUND(SUM(booking_value) FILTER(WHERE booking_status='Completed'),2) AS total_revenue,
    ROUND(AVG(avg_vtat) FILTER(WHERE booking_status='Completed'),2) AS avg_vtat,
    ROUND(AVG(avg_ctat) FILTER(WHERE booking_status='Completed'),2) AS avg_ctat,
    ROUND(AVG(ride_distance) FILTER(WHERE booking_status='Completed'),2) AS avg_distance
FROM cleaned_uber_bookings
GROUP BY vehicle_type
ORDER BY total_revenue DESC;

-- payment performance
CREATE OR REPLACE VIEW vw_payment_performance AS
SELECT payment_method,
    COUNT(*) AS total_bookings,
    COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_rides,
    ROUND(SUM(booking_value) FILTER(WHERE booking_status='Completed'),2) AS revenue
FROM cleaned_uber_bookings
GROUP BY payment_method;
SELECT * FROM vw_payment_performance;


-- Created VIEWs

SELECT * FROM vw_overall_kpis;

SELECT * FROM vw_monthly_performance;

SELECT * FROM vw_vehicle_performance;

SELECT * FROM vw_payment_performance;


