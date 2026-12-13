-- 1. Add a column to the doctors table to store each doctor's phone number.
alter table doctors add column phone_number varchar(10);
-- 2. Add a column to the patients table to store each patient's city.
alter table patients add column city varchar(10);
-- 3. Add a column to the appointments table to store the reason for the visit.
alter table appoinments add column Reason varchar(50);
-- 4. Change the phone number column in the doctors table so that it can store up to 15 characters.
alter table doctors modify column phone_number varchar(15);
-- 5. Change the fee column in the appointments table so that it can store amounts with two digits after the decimal point.
alter table appoinments modify column fee decimal(10,2);
-- 6. Change the city column in the patients table so that it can store up to 50 characters.
alter table patients modify column city varchar(50);
-- 7. Rename the specialty column in the doctors table to department.
alter table doctors rename column speciality to Department;
-- 8. Rename the city column in the patients table to hometown.
alter table patients rename column city to home_town;
-- 9. Remove the reason column from the appointments table.
alter table appoinments drop column reason;
-- 10. Rename the appointments table to visits.
rename table appoinments to visits;
-- 11. Rename the visits table back to appointments.
rename table visits to appoinments;
-- 12. Add a column to the appointments table to store the appointment status. Then set the status to "Completed" for
-- appointments on or before 5 November 2026, and to "Scheduled" for all the others. Show the table to check the result.
alter table appoinments add column appoinment_status varchar(50);
update appoinments set appoinment_status = case when appt_date <"2026-11-05" then "completed"else"sceduled"end ;
set sql_safe_updates =0;
select * from appoinments;