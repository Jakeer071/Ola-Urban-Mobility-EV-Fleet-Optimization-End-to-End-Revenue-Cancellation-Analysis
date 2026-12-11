create database OLA;
use OLA;

#1. Retrieve all successful bookings: 
create View Successful_Bookings As 
select *from bookings where Booking_Status = 'Success';
Select * from Successful_Bookings;

#2. Find the average ride distance for each vehicle type:
Create View ride_distance_for_each_vehicle_type As 
select Vehicle_Type, AVG(Ride_Distance) As avg_distance from bookings Group by Vehicle_Type;
Select * from ride_distance_for_each_vehicle_type;

#3. Get the total number of cancelled by customers:
Create view cancelled_rides_by_customers As
select count(*) from bookings Where Booking_Status = 'Cancelled Rides by Customers';
select *from cancelled_rides_by_customers;

#4. List the top 5 customers who booked the highest number of rides:
Create View top_5_customers As
Select Customer_ID, Count(Booking_ID) as total_rides from Bookings group by Customer_ID order by total_rides desc limit 5;
select *from top_5_customers;

#5. Get the numbers of rides canceled by drivers due to personal and car_related issues:
Create View Rides_Canceled_by_Drivers_P_C_Issues As
Select count(*) from Bookings where Canceled_Rides_by_Driver = 'personal & car related issue';
select *from Rides_Canceled_by_Drivers_P_C_Issues;

#6. Find the maximum and minimum driver ratings for Prime Seden Bookings:
Create View Max_Min_by_driver_ratings As 
Select Max(Driver_Ratings) as max_rating, Min(Driver_Ratings) as min_rating from Bookings where Vehicle_Type = 'Prime Sedan';
Select *from Max_Min_by_driver_ratings;

#7. Retrieve all rides where payment was made using UPI:
Create View UPI_Payment As
select *from Bookings where Payment_Method = "UPI";
Select *from UPI_Payment;

#8. Find the Average Customer Rating per vehicle type:
Create View Average_Customer_Rating As 
Select Vehicle_Type, AVG(Customer_Rating) As avg_customer_rating from bookings Group by Vehicle_Type;
Select *from Average_Customer_Rating;

#9. Calculate the total booking value of rides completed successfully:
Create View Total_Successful_Ride_Value As
select sum(Booking_Value) As Total_Successful_Ride_Value from Bookings where Booking_Status = 'Success';
Select *from Total_Successful_Ride_Value;

#10. List all incomplete rides along with the reason:
Create View Incomplete_Rides_Reason as
select Booking_ID, Incomplete_Rides_Reason from Bookings where Incomplete_Rides = "Yes";
Select *from Incomplete_Rides_Reason;

