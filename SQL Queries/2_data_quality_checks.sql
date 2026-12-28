--Total Records
SELECT COUNT(*) FROM raw_uber_bookings;

-- Unique Booking ids
SELECT COUNT(DISTINCT booking_id) AS unique_booking_ids FROM raw_uber_bookings;

-- Duplicate Booking ids
SELECT booking_id, COUNT(*) AS duplicate_count FROM raw_uber_bookings
GROUP BY booking_id
HAVING COUNT(*)>1
ORDER BY duplicate_count DESC;

--Total duplicate count
SELECT COUNT(*) - COUNT(DISTINCT booking_id) AS duplicate_bookings FROM raw_uber_bookings;

-- Check missing values in all columns
SELECT COUNT(*) - COUNT(booking_date) AS m_b_date,
	   COUNT(*) - COUNT(booking_time) AS m_b_time,
	   COUNT(*) - COUNT(booking_id) AS m_b_id,
	   COUNT(*) - COUNT(booking_status) AS m_b_status,
	   COUNT(*) - COUNT(customer_id) AS m_customer_id,
	   COUNT(*) - COUNT(vehicle_type) AS m_vehicle_type,
	   COUNT(*) - COUNT(pickup_location) AS m_p_location,
	   COUNT(*) - COUNT(drop_location) AS m_d_location,
	   COUNT(*) - COUNT(avg_vtat) AS m_avg_vtat,
	   COUNT(*) - COUNT(avg_ctat) AS m_avg_ctat,
	   COUNT(*) - COUNT(cancelled_rides_by_customer) AS m_c_r_by_customer,
	   COUNT(*) - COUNT(customer_cancellation_reason) AS m_c_c_reason,
	   COUNT(*) - COUNT(cancelled_rides_by_driver) AS m_c_r_by_driver,
	   COUNT(*) - COUNT(driver_cancellation_reason) AS m_d_c_reason,
	   COUNT(*) - COUNT(incomplete_rides) AS m_i_rides,
	   COUNT(*) - COUNT(incomplete_rides_reason) AS m_i_r_reason,
	   COUNT(*) - COUNT(booking_value) AS m_b_value,
	   COUNT(*) - COUNT(ride_distance) AS m_ride_dist,
	   COUNT(*) - COUNT(driver_ratings) AS m_d_rate,
	   COUNT(*) - COUNT(customer_ratings) AS m_c_rate,
	   COUNT(*) - COUNT(payment_method) AS m_p_method
FROM raw_uber_bookings;

-- Check vtat and ctat ranges
SELECT MIN(avg_vtat) AS min_vtat, MAX(avg_vtat) AS max_vtat, 
	   MIN(avg_ctat) AS min_ctat, MAX(avg_ctat) AS max_ctat FROM raw_uber_bookings;

-- Booking Value Validation
SELECT MIN(booking_value) AS min_booking_value, MAX(booking_value) AS max_booking_value,
	   COUNT(*) FILTER (WHERE booking_value<=0) AS invalid_value
	   FROM raw_uber_bookings;

-- Ride Distance Validation
SELECT MIN(ride_distance) AS min_dist, MAX(ride_distance) AS max_dist,
	COUNT(*) FILTER (WHERE ride_distance<=0) AS invalid_dist
	FROM raw_uber_bookings;

-- Driver Rating Validation
SELECT MIN(driver_ratings) AS min_rating, MAX(driver_ratings) AS max_rating,
	COUNT(*) FILTER(WHERE driver_ratings < 1 OR driver_ratings > 5) AS invalid_rating
	FROM raw_uber_bookings;

-- Customer Rating Validation
SELECT MIN(customer_ratings) AS min_rating, MAX(customer_ratings) AS max_rating,
	COUNT(*) FILTER(WHERE customer_ratings < 1 OR customer_ratings > 5) AS invalid_rating
	FROM raw_uber_bookings;

-- Date Range
SELECT MIN(booking_date) AS first_booking_date, MAX(booking_date) AS last_booking_date FROM raw_uber_bookings;

-- Bookings by year and month
SELECT EXTRACT(YEAR FROM booking_date) AS booking_year,
	EXTRACT(MONTH FROM booking_date) AS booking_month,
	COUNT(*) AS total_bookings
	FROM raw_uber_bookings
	GROUP BY 1,2

-- Check time range
SELECT MIN(booking_time) AS earliest_booking, MAX(booking_time) AS latest_booking FROM raw_uber_bookings;

-- Check customer cancellation values
SELECT COUNT(*) AS total_records,
	COUNT(*) FILTER(WHERE cancelled_rides_by_customer = 1) AS cust_cancelled,
	COUNT(*) FILTER(WHERE booking_status ='Cancelled by Customer') AS status_cust_can
FROM raw_uber_bookings;

-- Check driver cancellation values
SELECT COUNT(*) AS total_records,
	COUNT(*) FILTER(WHERE cancelled_rides_by_driver = 1) AS driver_can,
	COUNT(*) FILTER(WHERE booking_status='Cancelled by Driver') AS status_driver_can
FROM raw_uber_bookings;

-- Check incomplete values
SELECT COUNT(*) AS total_records, 
	COUNT(*) FILTER(WHERE incomplete_rides = 1) AS incomplete_count,
	COUNT(*) FILTER(WHERE booking_status='Incomplete') AS status_incomplete
FROM raw_uber_bookings;

-- Vehicle Types
SELECT vehicle_type, COUNT(*) AS total_bookings FROM raw_uber_bookings
GROUP BY vehicle_type
ORDER BY total_bookings DESC;

-- Payment Methods
SELECT payment_method, COUNT(*) AS total_bookings FROM raw_uber_bookings
GROUP BY payment_method
ORDER BY total_bookings DESC;

-- Check booking status
SELECT booking_status, COUNT(*) AS total_bookings FROM raw_uber_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;

-- unique locations
SELECT COUNT(DISTINCT(pickup_location)) AS unique_pickup_loca,
	COUNT(DISTINCT(drop_location)) AS unique_drop_loca
FROM raw_uber_bookings;



SELECT * FROM raw_uber_bookings


