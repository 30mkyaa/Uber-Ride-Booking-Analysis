-- Create clean table
CREATE TABLE cleaned_uber_bookings AS
SELECT booking_date, booking_time,
	TRIM(BOTH ' "' FROM booking_id) AS booking_id,
	TRIM(booking_status) AS booking_status,
	TRIM(BOTH ' "' FROM customer_id) AS customer_id,
	TRIM(vehicle_type) AS vehicle_type,
	TRIM(pickup_location) AS pickup_location,
	TRIM(drop_location) AS drop_location,
	avg_vtat,
	avg_ctat,
	cancelled_rides_by_customer,
	NULLIF(TRIM(customer_cancellation_reason), '') AS customer_cancellation_reason,
	cancelled_rides_by_driver,
	NULLIF(TRIM(driver_cancellation_reason), '') AS driver_cancellation_reason,
	incomplete_rides,
	NULLIF(TRIM(incomplete_rides_reason), '') AS incomplete_rides_reason,
	booking_value,
	ride_distance,
	driver_ratings,
	customer_ratings,
	TRIM(payment_method) AS payment_method,
	CASE
		WHEN COUNT(*) OVER (PARTITION BY booking_id) > 1
		THEN TRUE
		ELSE FALSE
	END AS is_dupli_booking_id
FROM raw_uber_bookings;

-- Check cleaned data
SELECT * FROM cleaned_uber_bookings;

-- Check some Missing Values after cleaning
SELECT
	COUNT(*) FILTER(WHERE avg_vtat IS NULL) AS miss_vatat,
	COUNT(*) FILTER(WHERE avg_ctat IS NULL) AS miss_ctat,
	COUNT(*) FILTER(WHERE booking_value IS NULL) AS miss_book_value,	
	COUNT(*) FILTER(WHERE customer_ratings IS NULL) AS miss_customer_r,
	COUNT(*) FILTER(WHERE payment_method IS NULL) AS miss_payment_mthd
FROM cleaned_uber_bookings;

-- Check dupli booking_id
SELECT is_dupli_booking_id, COUNT(*) AS total_bookings FROM cleaned_uber_bookings
GROUP BY is_dupli_booking_id

-- Create indexes
CREATE INDEX idx_cleaned_booking_id
ON cleaned_uber_bookings(booking_id);

CREATE INDEX idx_cleaned_customer_id
ON cleaned_uber_bookings(customer_id);

CREATE INDEX idx_cleaned_booking_date
ON cleaned_uber_bookings(booking_date);

CREATE INDEX idx_cleaned_booking_status
ON cleaned_uber_bookings(booking_status);

CREATE INDEX idx_cleaned_vehicle_type
ON cleaned_uber_bookings(vehicle_type);

SELECT COUNT(*) AS total_bookings,
	COUNT(DISTINCT booking_id) AS unique_booking_id,
	COUNT(*) FILTER(WHERE is_dupli_booking_id=TRUE) AS duplicate_id,
	MIN(booking_date) AS first_booking_date,
	MAX(booking_date) AS last_booking_date
FROM cleaned_uber_bookings;



	