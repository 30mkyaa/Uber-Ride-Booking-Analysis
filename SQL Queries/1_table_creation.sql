-- DROP DATABASE IF EXISTS uber_ride_analysis
-- CREATE DATABASE uber_ride_analysis;

CREATE TABLE raw_uber_bookings(
	booking_date DATE,
	booking_time TIME,
	booking_id VARCHAR(30),
	booking_status VARCHAR(50),
	customer_id VARCHAR(30),
	vehicle_type VARCHAR(50),
	pickup_location VARCHAR(100),
	drop_location VARCHAR(100),
	avg_vtat NUMERIC(6,2),
	avg_ctat NUMERIC(6,2),
	cancelled_rides_by_customer SMALLINT,
	customer_cancellation_reason VARCHAR(150),
	cancelled_rides_by_driver SMALLINT,
	driver_cancellation_reason VARCHAR(150),
	incomplete_rides SMALLINT,
	incomplete_rides_reason VARCHAR(50),
	booking_value NUMERIC(10,2),
	ride_distance NUMERIC(6,2),
	driver_ratings NUMERIC(2,1),
	customer_ratings NUMERIC(2,1),
	payment_method VARCHAR(50)
);

-- Total records
SELECT COUNT(*) FROM raw_uber_bookings;

-- Show Table
SELECT * FROM raw_uber_bookings LIMIT 10;

-- Check booking status & Vehicle types
SELECT booking_status, COUNT(*) AS total_bookings FROM raw_uber_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;

SELECT vehicle_type, COUNT(*) AS total_bookings FROM raw_uber_bookings
GROUP BY vehicle_type
ORDER BY total_bookings DESC;

-- Date Range
SELECT MIN(booking_date) AS first_booking, MAX(booking_date) AS last_booking FROM raw_uber_bookings

-- Payment methods
SELECT payment_method, COUNT(*) AS total_bookings FROM raw_uber_bookings
GROUP BY payment_method
ORDER BY total_bookings DESC


