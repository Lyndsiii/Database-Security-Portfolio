Use Sick
go
--Count rows in AilmentCount table
Select Count(*) as AilmentCount from Ailment
--Count rows in ProviderCount table
Select Count(*) as ProviderCount from Provider
--Count rows in PatientAilment table
Select PatientAilment=Count(*) from PatientAilment
--Count rows in ProviderType table
Select ProviderType=Count(*) from ProviderType
-- Count of rows in Patient table
Select Count (*) as PatientCount from Patient

-- Show before & after delete operation
Select * from ProviderType
Where ProviderTypeID = 6
go
Delete from ProviderType
Where ProviderTypeID = 6

go 
Select * from ProviderType
Where ProviderTypeID = 6

--Two table join Provider/ProviderType
Select FName, LName, ProviderType
From Provider P, ProviderType PT
Where P.ProviderTypeID = PT.ProviderTypeID
	and PT.ProviderType like 'Physician'

	update ProviderType
	set ProviderType = 'Physician'
	Where ProviderTypeID = 1

--Four table join Patient/Ailment/PatientAilment/Provider
Select P.FName, P.LName, Ailment , StartDate, EndDate, PR.LName
From Patient P, Ailment A, PatientAilment PA, Provider PR
Where P.PatientID = PA.PatientID
and PA.AilmentID = A.AilmentID
and PA.ProviderID = PR.ProviderID

--12 SQL Functions
--This Shows the number of Ailments in the Ailment Table
Select Count(*) as AilmentCount from Ailment
--This shows the average number of PatientIDs in the Patient table
Select AVG(PatientID) as AVGPID from Patient
--This shows the max/largest PatientId in the Patient table
Select Max(PatientID) as MaxPat from Patient
--This shows the min/lowest patient first name in the Patient table
Select Min(FName) as MinFName from Patient
-- This returns the amount of days it took to resolve ailment
SELECT StartDate, EndDate,DATEDIFF(day, StartDate, EndDate) AS DateDiff
From PatientAilment;
--This returns the length of a string
Select LEN('Diabetes')
--This converts a string to upper-case
Select Upper('Diabetes')
--This converts a string to lower-case
Select Lower('DIABETES')
--This returns the current date and time
Select GETDATE();
--This returns the day of month for a date
Select DAY('2017/08/25') as DayOfMonth;
--This returns the name of the current user in SQL
Select Current_User;
--This tests whether an expression is numeric
Select IsNumeric(210);


-- Returns 4 rows on table with > 4 rows
Set rowcount 0
select * from Ailment

--Insert Values into Ailment table
Insert into Ailment --insert
	(Ailment, AilDesc)
Values
	('Broken Leg', 'Broken bones')
	go
Select * from Ailment
go 
--Update middle name
Update Patient -- update table
	set MName = 'Samuel'
Where PatientID = 3
go

Select * from Patient Where PatientID = 3

-- truncate and populate a new table with at least 10 rows
Select * from Person;
Truncate table Person -- deletes data in person
go
Insert into Person (Person.FName, Person.LName)
Values
	('Jim', 'Jones'),
	('Steve', 'Harris'),
	('Sara', 'Johnson'),
	('Kim', 'Slate'),
	('Jonah', 'Crater'),
	('Gavin', 'Foreman'),
	('Rylee', 'Anderson'),
	('Daniel', 'Coronado'),
	('Bailey', 'Cosgrove'),
	('Taylor', 'Hopps')
go

Select * from Person

--SQL statement iserts 2 Ailments for Patient and 3 Ailments for another Patient
Insert into PatientAilment
	(PatientID, AilmentID)
Values
	(10, 13),
	(10, 25),
	(11, 12),
	(11, 22),
	(11, 25)
Select * from PatientAilment

-- Group by
Select FName, LName, Count(AilmentID) as AilmentCount
From Patient P, PatientAilment PA
Where P.PatientID = Pa.PatientID
Group By FName, LName
Order By AilmentCount Desc

--Statement using substring
Select Substring(LName, 1, 4) -- Field name, start, end
From Patient

--Use of distinct, ascending, descending
Select Distinct LName from Patient
Order by LName Desc

--@@ version
Select @@Version

--Ailments in ailment table
Select Count(*) from Ailment

--Provider member with longest LName
Select LName, Len(LName) as LNameLen
From Provider
Order by LNameLen Desc

--Script that creates data to have patient with 1+ ailment
--and display that patient with their ailments
Insert into PatientAilment 
	(PatientId, AilmentID, ProviderID)
Values
	(5, 8, 203),
	(5, 6, 203)
go

Select P.FName, P.LName, Ailment, StartDate, PR.LName
From Patient P, Ailment A, PatientAilment PA, Provider PR
Where P.PatientID = PA.PatientID
	and A.AilmentID = PA.AilmentID
	and P.PatientID = 5
	and PR.ProviderID = PA.ProviderID