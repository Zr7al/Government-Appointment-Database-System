CREATE DATABASE appointmentsystem;
use appointmentsystem;
create table users(
UserID int auto_increment primary key,
FirstName varchar(50) not null,
LastName varchar(50) not null,
NationalID varchar(20) not null unique,
birthdate date,
street varchar(100),
city varchar(50) not null,
photo varchar(255),
Email varchar(100) not null unique
);
CREATE TABLE departments(
DepartmentID int AUTO_INCREMENT primary key,
DepartmentName varchar(100) not null,
ContactEmail varchar(100) not null,
ContactNumber varchar(20) not null
);
create table services(
ServiceID int auto_increment primary key,
DepartmentID int,
ServiceName varchar(100) not null,
Fee decimal(10,2) not null,
CONSTRAINT fk_services_department FOREIGN KEY (DepartmentID) REFERENCES departments(DepartmentID)
);
create table staff(
StaffID int auto_increment primary key,
FirstName varchar(100) not null,
LastName varchar(100) not null,
Role enum('Admin','Staff'),
Email varchar(100) unique,
password varchar(255) not null,
DepartmentID int,
CONSTRAINT fk_staff_department FOREIGN KEY (DepartmentID) REFERENCES departments(DepartmentID)
);
CREATE TABLE appointment_status(
StatusID int AUTO_INCREMENT  primary key,
StatusName varchar(30)
);
CREATE TABLE appointments(
AppointmentID int AUTO_INCREMENT  primary key,
UserID int,
ServiceID int,
StatusID int,
StaffID int,
AppointmentDate Date not null,
AppointmentTime time not null,
CreatedAt datetime not null,
CONSTRAINT fk_user FOREIGN KEY (UserID) REFERENCES users(UserID),
CONSTRAINT fk_service FOREIGN KEY (ServiceID) REFERENCES services(ServiceID),
CONSTRAINT fk_status FOREIGN KEY (StatusID) REFERENCES appointment_status(StatusID),
CONSTRAINT fk_staff FOREIGN KEY (StaffID) REFERENCES staff(StaffID)
);
create table user_phone_numbers(
UserID int,
PhoneNumber varchar(20),
PRIMARY KEY (UserID, PhoneNumber),
FOREIGN KEY (UserID) REFERENCES users(UserID)
);
CREATE TABLE service_required_documents (
ServiceID int,
DocumentName varchar(100),
PRIMARY KEY (ServiceID, DocumentName),
FOREIGN KEY (ServiceID) REFERENCES services(ServiceID)
);

select * from users;
select userID, FirstName, LastName, NationalID, Email 
from users
order by userID asc;

update users
set email = 'z.rahhal@gmail.com'
where userID = 9;

delete from users where userID = 3;
select * from users;

INSERT INTO departments (DepartmentName, ContactEmail, ContactNumber)
VALUES
('Health Department','health@org.com','0791111111'),
('Licensing Department','license@org.com','0792222222');
INSERT INTO services (DepartmentID, ServiceName, Fee)
VALUES (2,'Vehicle Registration Renewal',20.00),
(1,'Drivers License Reneweal',10.00);

insert into users(FirstName, LastName, NationalID,city,Email)
values
('Ali','Khader','23009823','Zarqa','alia@gmail.com'),
('Rama', 'Suboh','24110153','Amman','R.Suboh@gmail.com');

INSERT INTO appointment_status (StatusName)
VALUES
('Pending'),
('Approved'),
('Completed'),
('Cancelled');
INSERT INTO staff (FirstName, LastName, Role, Email, password, DepartmentID)
VALUES
('Ahmad','Saleh','Staff','ahmad@org.com','123456',1),
('Sara','Ali','Admin','sara@org.com','123456',2);
INSERT INTO appointments
(UserID, ServiceID, StatusID, StaffID, AppointmentDate, AppointmentTime, CreatedAt)
VALUES
(1,1,1,1,'2026-02-10','10:00:00',NOW()),
(2,2,2,2,'2026-02-11','12:30:00',NOW());




SELECT * FROM appointment_status;

SELECT 
    a.AppointmentID,
    u.FirstName,
    u.LastName,
    a.AppointmentDate,
    a.AppointmentTime
FROM appointments a
JOIN users u
ON a.UserID = u.UserID;

CREATE VIEW vw_appointments_users AS
SELECT 
    a.AppointmentID,
    u.FirstName,
    u.LastName,
    a.AppointmentDate,
    a.AppointmentTime
FROM appointments a
JOIN users u
ON a.UserID = u.UserID;

SELECT * FROM vw_appointments_users;

DELIMITER $$

CREATE PROCEDURE AddAppointment(
    IN p_UserID INT,
    IN p_ServiceID INT,
    IN p_StatusID INT,
    IN p_StaffID INT,
    IN p_Date DATE,
    IN p_Time TIME
)
BEGIN
    INSERT INTO appointments
    (UserID, ServiceID, StatusID, StaffID, AppointmentDate, AppointmentTime, CreatedAt)
    VALUES
    (p_UserID, p_ServiceID, p_StatusID, p_StaffID, p_Date, p_Time, NOW());
END$$

DELIMITER ;

CALL AddAppointment(1,1,1,1,'2026-02-20','11:00:00');

UPDATE services
SET Fee = 30.00
WHERE ServiceID = 1;

DELETE FROM appointments
WHERE AppointmentID = 5;
