# Uber-Ride-Booking-Analysis
This project analyzes Uber ride-booking data using PostgreSQL and Power BI.
The purpose of this project is to understand booking performance, revenue trends, vehicle performance, customer behavior, and cancellation patterns.

## Project Objectives
- Analyze total bookings and completed rides.
- Calculate booking completion and cancellation rates.
- Analyze revenue by vehicle type and payment method.
- Identify monthly booking and revenue trends.
- Analyze customer and driver cancellation reasons.
- Understand customer and driver ratings.
- Identify popular pickup and drop locations.

## Dataset
**Dataset:** Uber NCR Ride Bookings (CSV supplied for this project).
- The dataset contains booking details, customer information, vehicle types, booking status, locations, revenue, ratings, cancellation reasons, and payment methods.

## Tools
-   PostgreSQL
-   Power BI Desktop

## Workflow
1.  Inspect and validate the source CSV.
2.  Create and populate `raw_uber_bookings`.
3.  Run data-quality checks.
4.  Create `cleaned_uber_bookings` and standardize selected fields.
5.  Perform exploratory and advanced SQL analysis.
6.  Create KPI queries and reporting views.
7.  Build the Power BI report.

## SQL Analysis
The SQL work covers booking status, completion and cancellation rates, monthly/daily/hourly trends, vehicle performance, revenue by vehicle and payment method, location rankings, cancellation reasons, ratings, customer activity, customer segmentation, rankings, month-over-month analysis, and cumulative revenue.

## Power BI Report
The supplied screenshots show three report pages:
1.  **Booking Analysis** -- headline KPIs, monthly booking trend,
    booking status distribution, bookings by vehicle type, weekday
    bookings, and slicers.
2.  **Revenue Analysis** -- revenue by payment method, revenue by
    vehicle, monthly revenue trend, top 10 pickup locations by revenue,
    and slicers.
3.  **Cancellation Analysis** -- cancellation and operational KPIs,
    pickup/drop location tables, average ratings, driver cancellation
    reasons, customer cancellation reasons, and slicers.

## Key Findings
- Approximately 150K total bookings.
- Approximately 93K completed rides.
- Completion rate of 62%.
- Cancellation rate of approximately 25%.
- Auto generated the highest vehicle revenue.
- UPI contributed 45.02% of revenue.
- March recorded the highest monthly revenue.
- Driver cancellations were higher than customer cancellations.

## Conclusion
This project demonstrates practical data analysis using PostgreSQL and Power BI. It converts raw ride-booking data into useful business information through SQL queries, KPI analysis, and interactive dashboards.
