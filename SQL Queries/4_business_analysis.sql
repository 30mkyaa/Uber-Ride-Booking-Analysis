-- Booking performance
SELECT COUNT(*) FROM cleaned_uber_bookings;

SELECT booking_status, COUNT(*) AS total_bookings,
	ROUND((COUNT(*) * 100) / (SELECT COUNT(*) FROM cleaned_uber_bookings),1) AS booking_percentage
/*   Alternate option to calculate percent
     ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(),2) AS booking_percent   */                                
FROM cleaned_uber_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;

-- Overall Booking completion / success rate
SELECT COUNT(*) AS total_bookings,
	COUNT(*) FILTER(WHERE booking_status='Completed') As complete_bookings,
	ROUND(COUNT(*) FILTER(WHERE booking_status='Completed') * 100 / NULLIF(COUNT(*),0) ,2) AS success_rate_percent
FROM cleaned_uber_bookings;

-- Overall Booking Cancellation rate
SELECT COUNT(*) AS total_bookings,
	COUNT(*) FILTER(WHERE booking_status IN('Cancelled by Driver','Cancelled by Customer')) AS total_cancelled,
	ROUND(COUNT(*) FILTER(WHERE booking_status IN('Cancelled by Driver','Cancelled by Customer')) * 100 / NULLIF(COUNT(*),0) ,2) AS cancellation_rate
FROM cleaned_uber_bookings

-- Driver vs Customer cancellation
SELECT Booking_status, COUNT(*) AS total_cancellations,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER() ,2) AS percentage
FROM cleaned_uber_bookings
WHERE booking_status IN('Cancelled by Driver', 'Cancelled by Customer')
GROUP BY booking_status
ORDER BY percentage DESC

-- CALCULATE REVENUE
SELECT COUNT(*) AS completed_ride,
	SUM(booking_value) AS total_revenue,
	ROUND(AVG(booking_value),2) AS avg_booking_value,
	MIN(booking_value) AS min_booking_value,
	MAX(booking_value) AS max_booking_value
FROM cleaned_uber_bookings
WHERE booking_status='Completed';

-- Revenue BY VEHICLE TYPE
SELECT vehicle_type, COUNT(*) AS completed_ride,
	SUM(booking_value) AS total_revenue,
	ROUND(avg(booking_value),2) AS avg_booking_value,
	ROUND(avg(ride_distance),2) AS avg_ride_distance
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type
ORDER BY total_revenue DESC;

-- Monthly booking trends
SELECT TO_CHAR(booking_date, 'YYYY-MM') AS booking_month,
	COUNT(*) AS total_bookings,
	COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_booking,
	SUM(booking_value) FILTER(WHERE booking_status='Completed') AS monthly_revenue
FROM cleaned_uber_bookings
GROUP BY booking_month;

-- Daily Booking Trends
SELECT TO_CHAR(booking_date,'Day') AS day,
	EXTRACT(ISODOW FROM booking_date) AS day_num,
	COUNT(*) AS total_bookings
FROM cleaned_uber_bookings
GROUP BY day, day_num
ORDER BY day_num

-- Hourly booking trends
SELECT EXTRACT(HOUR FROM booking_time) AS booking_hour,
	COUNT(*) AS total_bookings,
	COUNT(*) FILTER(WHERE booking_status='Completed') AS completed_bookings
FROM cleaned_uber_bookings
GROUP BY booking_hour
ORDER BY booking_hour

-- Top 10 pickup location
SELECT pickup_location,
	COUNT(*) AS total_bookings
FROM cleaned_uber_bookings
WHERE pickup_location IS NOT NULL
GROUP BY pickup_location
ORDER BY total_bookings DESC
LIMIT 10;

-- Top 10 Drop location
SELECT drop_location,
	COUNT(*) AS total_bookings
FROM cleaned_uber_bookings
WHERE drop_location IS NOT NULL
GROUP BY drop_location
ORDER BY total_bookings DESC
LIMIT 10;

-- Payment method analysis
SELECT payment_method,
	COUNT(*) AS total_bookings,
	ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM cleaned_uber_bookings) ,2) AS booking_percentage,
	SUM(booking_value) FILTER(WHERE booking_status='Completed') AS total_revenue
FROM cleaned_uber_bookings
GROUP BY payment_method
ORDER BY total_bookings DESC;

-- Driver rating analysis
SELECT vehicle_type, COUNT(*) AS rated_ride,
	ROUND(AVG(driver_ratings),2) AS avg_driver_rating,
	MIN(driver_ratings) AS lowest_rating,
	MAX(driver_ratings) AS highest_rating
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type

-- Customer rating analysis
SELECT vehicle_type, COUNT(*) AS rated_ride,
	ROUND(AVG(customer_ratings),2) AS avg_customer_rating,
	MIN(customer_ratings) AS lowest_rating,
	MAX(customer_ratings) AS highest_rating
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type

-- Ride distance analysis
SELECT vehicle_type, COUNT(*) AS completed_rides,
	ROUND(AVG(ride_distance),2) AS avg_distance,
	ROUND(MIN(ride_distance),2) AS minimum_distance,
	ROUND(MAX(ride_distance),2) AS maximum_distance,
	ROUND(SUM(ride_distance),2) AS total_distance
FROM cleaned_uber_bookings
WHERE booking_status='Completed'
GROUP BY vehicle_type
ORDER BY total_distance DESC

-- vtat & ctat analysis
SELECT vehicle_type, 
	ROUND(AVG(avg_vtat),2) AS average_vtat,
	ROUND(AVG(avg_ctat),2) AS average_vtat,
	COUNT(*) AS vtat,
	COUNT(*) As ctat
FROM cleaned_uber_bookings
GROUP BY vehicle_type

-- customer cancellation reason
SELECT customer_cancellation_reason, COUNT(*) AS total_cancellation
FROM cleaned_uber_bookings
WHERE booking_status='Cancelled by Customer'
GROUP BY customer_cancellation_reason
ORDER BY total_cancellation DESC

-- driver cancellation reason
SELECT driver_cancellation_reason, COUNT(*) AS total_cancellation
FROM cleaned_uber_bookings
WHERE booking_status='Cancelled by Driver'
GROUP BY driver_cancellation_reason
ORDER BY total_cancellation





