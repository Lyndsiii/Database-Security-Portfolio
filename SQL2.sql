Select Count(*) as PTCnt from ProviderType --Checking record count
go
Delete from ProviderType --Delete specified record
Where ProviderTypeID = 5 or ProviderTypeID = 6
go
Select * from ProviderType 
Where ProviderTypeID = 5 or ProviderTypeID = 6 

--Two table join that creates a view
Create view vw_GetProviderAndType as --create view, name it, as
Select ProviderID, FName, LName, ProviderType
From Provider P, ProviderType PT
Where P.ProviderTypeID = PT.ProviderTypeID
go
Select * from vw_GetProviderAndType --Display view

--Three table join 
Select LName, ProviderType, Ailment
From vw_GetProviderAndType V, PatientAilment PA, Ailment A
Where V.ProviderID = PA.ProviderID
and A.AilmentID = PA.AilmentID
and LName like '%A%'

-- Five SQL functions
Select sum(PatientID) as TotalPatients
From Patient  --Total number of patients

Select max(StartDate) as MostRecentDiagnosis
From PatientAilment --Most recent diagnosis date

Select min(StartDate) as EarliestDiagnosis
From PatientAilment --Earliest diagnosis date

Select PatientID
	FName, LName,
	Datediff(Year, DOB, GetDate()) as age
	From Patient --Calculates patient ages

Select PatientID,
	Upper(FName) as FirstNameUpper,
	Upper(LName) as LastNameUpper
From Patient --Returns patient first and last names in all uppercase

-- SQLstored procedure to insert values
Create Proc spu_InsertProviderType
@ProviderType nvarchar(50), @ProvDesc nvarchar(Max) 
as
Insert into ProviderType
	(ProviderType, ProvDesc)
Values
	(@ProviderType, @ProvDesc)

Exec spu_InsertProviderType 'Xray Tech', 'Takes Pictures' --Insert specified values 

--Write the SQL to create a table, key, and index
CREATE TABLE Appointment
(
    AppointmentID int NOT NULL,
    PatientID int NOT NULL,
    ProviderID int NOT NULL,
    AppointmentDate date NOT NULL,
    Notes nvarchar(255) NULL,

    CONSTRAINT PK_Appointment PRIMARY KEY CLUSTERED
    (AppointmentID ASC)
    ON [PRIMARY]) -- key
ON [PRIMARY] -- index

--Create a query that uses Group By
Select A.Ailment,
       COUNT(PA.PatientID) as NumberOfPatients
From PatientAilment PA
Inner Join Ailment A
    On PA.AilmentID = A.AilmentID
Group By A.Ailment -- Count number of patients per ailment

--Demonstrate the use of distinct, ascending, descending in a query
-- Display distinct provider types sorted ascending
Select DISTINCT ProviderType
From ProviderType
Order By ProviderType ASC
-- Display patients sorted by last name descending
Select PatientID,
       FName,
       LName
From Patient
Order By LName DESC;

--Create a query that demonstrates an inner join
Select P.ProviderID,
       P.FName,
       P.LName,
       PT.ProviderType
From Provider P
Inner Join ProviderType PT
    On P.ProviderTypeID = PT.ProviderTypeID;

    -- Demonstrates left outer join
Select P.PatientID,
       P.FName,
       P.LName,
       A.Ailment
From Patient P
Left Outer Join PatientAilment PA
    On P.PatientID = PA.PatientID
Left Outer Join Ailment A
    On PA.AilmentID = A.AilmentID;

    -- Demonstrates right outer join
Select PT.ProviderType,
       P.ProviderID
From Provider P
Right Outer Join ProviderType PT
    On P.ProviderTypeID = PT.ProviderTypeID;
