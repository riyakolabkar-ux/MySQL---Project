CREATE DATABASE SwiggyDB;
USE SwiggyDB;
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender ENUM('Male','Female','Other') NOT NULL,
    Age INT CHECK (Age >= 18),
    Phone VARCHAR(15) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Area VARCHAR(100) NOT NULL,
    City VARCHAR(50) DEFAULT 'Mumbai',
    Pincode VARCHAR(6),
    RegistrationDate DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Restaurants (
    RestaurantID INT AUTO_INCREMENT PRIMARY KEY,
    RestaurantName VARCHAR(100) NOT NULL,
    CategoryID INT,
    OwnerName VARCHAR(100),
    Phone VARCHAR(15) UNIQUE,
    Area VARCHAR(100),
    City VARCHAR(50) DEFAULT 'Mumbai',
    Rating DECIMAL(2,1),
    OpeningTime TIME,
    ClosingTime TIME,
    FOREIGN KEY (CategoryID)
    REFERENCES Categories(CategoryID)
);

CREATE TABLE DeliveryPartners (
    PartnerID INT AUTO_INCREMENT PRIMARY KEY,
    PartnerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) UNIQUE NOT NULL,
    VehicleNumber VARCHAR(20) UNIQUE,
    VehicleType ENUM('Bike','Scooter','Cycle'),
    JoiningDate DATE,
    Rating DECIMAL(2,1),
    Status ENUM('Available','Busy','Offline')
);

CREATE TABLE Coupons (
    CouponID INT AUTO_INCREMENT PRIMARY KEY,
    CouponCode VARCHAR(30) UNIQUE,
    DiscountPercent INT,
    MinimumOrder DECIMAL(10,2),
    ExpiryDate DATE,
    Status ENUM('Active','Expired')
);

CREATE TABLE MenuItems (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    RestaurantID INT,
    FoodName VARCHAR(100),
    FoodType ENUM('Veg','Non-Veg'),
    Price DECIMAL(10,2),
    Availability ENUM('Yes','No'),
    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    PartnerID INT,
    CouponID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(10,2),
    OrderStatus ENUM(
        'Pending',
        'Accepted',
        'Preparing',
        'Out for Delivery',
        'Delivered',
        'Cancelled'
    ),
    DeliveryAddress VARCHAR(255),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID),

    FOREIGN KEY (PartnerID)
    REFERENCES DeliveryPartners(PartnerID),

    FOREIGN KEY (CouponID)
    REFERENCES Coupons(CouponID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    MenuID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),
    FOREIGN KEY (MenuID)
    REFERENCES MenuItems(MenuID)
);

CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT UNIQUE,
    PaymentMode ENUM(
        'UPI',
        'Cash',
        'Credit Card',
        'Debit Card',
        'Wallet',
        'Net Banking'),
    PaymentStatus ENUM('Success','Pending','Failed'),
    TransactionID VARCHAR(50),
    Amount DECIMAL(10,2),
    PaymentDate DATETIME,
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
);

CREATE TABLE Reviews (
    ReviewID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    Rating INT CHECK(Rating BETWEEN 1 AND 5),
    ReviewText VARCHAR(255),
    ReviewDate DATE,
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),
    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);

INSERT INTO Customers
(FirstName, LastName, Gender, Age, Phone, Email, Area, City, Pincode, RegistrationDate)
VALUES
('Aarav','Sharma','Male',25,'9876500001','aarav.sharma@gmail.com','Andheri','Mumbai','400053','2025-01-05'),
('Vivaan','Patel','Male',28,'9876500002','vivaan.patel@gmail.com','Bandra','Mumbai','400050','2025-01-06'),
('Aditya','Mehta','Male',30,'9876500003','aditya.mehta@gmail.com','Borivali','Mumbai','400092','2025-01-08'),
('Ananya','Joshi','Female',24,'9876500004','ananya.joshi@gmail.com','Dadar','Mumbai','400014','2025-01-09'),
('Diya','Kulkarni','Female',27,'9876500005','diya.kulkarni@gmail.com','Chembur','Mumbai','400071','2025-01-10'),
('Ishaan','Deshmukh','Male',32,'9876500006','ishaan.deshmukh@gmail.com','Powai','Mumbai','400076','2025-01-11'),
('Saanvi','Naik','Female',23,'9876500007','saanvi.naik@gmail.com','Ghatkopar','Mumbai','400086','2025-01-12'),
('Krishna','Jadhav','Male',35,'9876500008','krishna.jadhav@gmail.com','Mulund','Mumbai','400080','2025-01-13'),
('Aditi','Patil','Female',26,'9876500009','aditi.patil@gmail.com','Kurla','Mumbai','400070','2025-01-14'),
('Arjun','Pawar','Male',29,'9876500010','arjun.pawar@gmail.com','Malad','Mumbai','400064','2025-01-15'),
('Meera','Sawant','Female',31,'9876500011','meera.sawant@gmail.com','Santacruz','Mumbai','400054','2025-01-16'),
('Rohan','Shinde','Male',27,'9876500012','rohan.shinde@gmail.com','Vile Parle','Mumbai','400057','2025-01-17'),
('Sneha','Kadam','Female',22,'9876500013','sneha.kadam@gmail.com','Worli','Mumbai','400018','2025-01-18'),
('Rahul','More','Male',33,'9876500014','rahul.more@gmail.com','Lower Parel','Mumbai','400013','2025-01-19'),
('Priya','Chavan','Female',29,'9876500015','priya.chavan@gmail.com','Marine Lines','Mumbai','400020','2025-01-20'),
('Om','Bhosale','Male',26,'9876500016','om.bhosale@gmail.com','Churchgate','Mumbai','400020','2025-01-21'),
('Pooja','Salunkhe','Female',28,'9876500017','pooja.salunkhe@gmail.com','Kandivali','Mumbai','400067','2025-01-22'),
('Yash','Thakur','Male',24,'9876500018','yash.thakur@gmail.com','Jogeshwari','Mumbai','400060','2025-01-23'),
('Neha','Mhatre','Female',30,'9876500019','neha.mhatre@gmail.com','Andheri','Mumbai','400058','2025-01-24'),
('Kunal','Patankar','Male',34,'9876500020','kunal.patankar@gmail.com','Bhandup','Mumbai','400078','2025-01-25'),
('Riya','Patil','Female',25,'9876500021','riya.patil@gmail.com','Colaba','Mumbai','400005','2025-01-26'),
('Akash','Shah','Male',31,'9876500022','akash.shah@gmail.com','Sion','Mumbai','400022','2025-01-27'),
('Tanvi','Joshi','Female',27,'9876500023','tanvi.joshi@gmail.com','Matunga','Mumbai','400019','2025-01-28'),
('Harsh','Kulkarni','Male',29,'9876500024','harsh.kulkarni@gmail.com','Goregaon','Mumbai','400104','2025-01-29'),
('Simran','Mehta','Female',26,'9876500025','simran.mehta@gmail.com','Khar','Mumbai','400052','2025-01-30'),
('Nikhil','Patel','Male',34,'9876500026','nikhil.patel@gmail.com','Mahim','Mumbai','400016','2025-01-31'),
('Kavya','Desai','Female',24,'9876500027','kavya.desai@gmail.com','Wadala','Mumbai','400031','2025-02-01'),
('Siddharth','Naik','Male',30,'9876500028','siddharth.naik@gmail.com','Parel','Mumbai','400012','2025-02-02'),
('Anjali','Pawar','Female',28,'9876500029','anjali.pawar@gmail.com','Byculla','Mumbai','400027','2025-02-03'),
('Ritesh','More','Male',33,'9876500030','ritesh.more@gmail.com','Navi Mumbai','Mumbai','400706','2025-02-04'),
('Shruti','Chavan','Female',23,'9876500031','shruti.chavan@gmail.com','Andheri East','Mumbai','400069','2025-02-05'),
('Aman','Shinde','Male',32,'9876500032','aman.shinde@gmail.com','Andheri West','Mumbai','400058','2025-02-06'),
('Pallavi','Kadam','Female',27,'9876500033','pallavi.kadam@gmail.com','Bandra East','Mumbai','400051','2025-02-07'),
('Vikas','Jadhav','Male',35,'9876500034','vikas.jadhav@gmail.com','Bandra West','Mumbai','400050','2025-02-08'),
('Sakshi','Sawant','Female',29,'9876500035','sakshi.sawant@gmail.com','Chembur','Mumbai','400071','2025-02-09'),
('Abhishek','Bhosale','Male',26,'9876500036','abhishek.bhosale@gmail.com','Powai','Mumbai','400076','2025-02-10'),
('Monika','Salunkhe','Female',31,'9876500037','monika.salunkhe@gmail.com','Mulund West','Mumbai','400080','2025-02-11'),
('Rohit','Mhatre','Male',28,'9876500038','rohit.mhatre@gmail.com','Mulund East','Mumbai','400081','2025-02-12'),
('Priti','Thakur','Female',24,'9876500039','priti.thakur@gmail.com','Kurla West','Mumbai','400070','2025-02-13'),
('Deepak','Patankar','Male',36,'9876500040','deepak.patankar@gmail.com','Kurla East','Mumbai','400024','2025-02-14'),
('Aisha','Kapoor','Female',24,'9876500041','aisha.kapoor@gmail.com','Malad East','Mumbai','400097','2025-02-15'),
('Raj','Verma','Male',30,'9876500042','raj.verma@gmail.com','Malad West','Mumbai','400064','2025-02-16'),
('Pooja','Nair','Female',27,'9876500043','pooja.nair@gmail.com','Kandivali East','Mumbai','400101','2025-02-17'),
('Manish','Yadav','Male',35,'9876500044','manish.yadav@gmail.com','Kandivali West','Mumbai','400067','2025-02-18'),
('Neha','Gupta','Female',29,'9876500045','neha.gupta@gmail.com','Borivali East','Mumbai','400066','2025-02-19'),
('Sagar','Patil','Male',32,'9876500046','sagar.patil@gmail.com','Borivali West','Mumbai','400092','2025-02-20'),
('Komal','Sharma','Female',23,'9876500047','komal.sharma@gmail.com','Dahisar East','Mumbai','400068','2025-02-21'),
('Rakesh','Mishra','Male',36,'9876500048','rakesh.mishra@gmail.com','Dahisar West','Mumbai','400068','2025-02-22'),
('Nisha','Pandey','Female',25,'9876500049','nisha.pandey@gmail.com','Mira Road','Mumbai','401107','2025-02-23'),
('Vivek','Singh','Male',31,'9876500050','vivek.singh@gmail.com','Bhayandar','Mumbai','401105','2025-02-24'),
('Snehal','Patil','Female',28,'9876500051','snehal.patil@gmail.com','Thane West','Mumbai','400601','2025-02-25'),
('Karan','Naik','Male',26,'9876500052','karan.naik@gmail.com','Thane East','Mumbai','400603','2025-02-26'),
('Prachi','Joshi','Female',30,'9876500053','prachi.joshi@gmail.com','Airoli','Mumbai','400708','2025-02-27'),
('Mohit','Deshmukh','Male',33,'9876500054','mohit.deshmukh@gmail.com','Ghansoli','Mumbai','400701','2025-02-28'),
('Shweta','Kulkarni','Female',27,'9876500055','shweta.kulkarni@gmail.com','Kopar Khairane','Mumbai','400709','2025-03-01'),
('Amit','Pawar','Male',34,'9876500056','amit.pawar@gmail.com','Vashi','Mumbai','400703','2025-03-02'),
('Ritu','Shinde','Female',24,'9876500057','ritu.shinde@gmail.com','Sanpada','Mumbai','400705','2025-03-03'),
('Gaurav','Chavan','Male',29,'9876500058','gaurav.chavan@gmail.com','Nerul','Mumbai','400706','2025-03-04'),
('Bhavna','Kale','Female',31,'9876500059','bhavna.kale@gmail.com','Belapur','Mumbai','400614','2025-03-05'),
('Soham','More','Male',28,'9876500060','soham.more@gmail.com','Seawoods','Mumbai','400706','2025-03-06'),
('Aniket','Patil','Male',27,'9876500061','aniket.patil@gmail.com','Panvel','Mumbai','410206','2025-03-07'),
('Vaishnavi','Joshi','Female',25,'9876500062','vaishnavi.joshi@gmail.com','Kharghar','Mumbai','410210','2025-03-08'),
('Nitin','Kulkarni','Male',33,'9876500063','nitin.kulkarni@gmail.com','Kamothe','Mumbai','410209','2025-03-09'),
('Rashmi','Naik','Female',29,'9876500064','rashmi.naik@gmail.com','Kalamboli','Mumbai','410218','2025-03-10'),
('Pratik','Shah','Male',31,'9876500065','pratik.shah@gmail.com','Ulwe','Mumbai','410206','2025-03-11'),
('Sonal','Mehta','Female',26,'9876500066','sonal.mehta@gmail.com','Taloja','Mumbai','410208','2025-03-12'),
('Ajay','More','Male',35,'9876500067','ajay.more@gmail.com','Dombivli East','Mumbai','421201','2025-03-13'),
('Reshma','Sawant','Female',28,'9876500068','reshma.sawant@gmail.com','Dombivli West','Mumbai','421202','2025-03-14'),
('Akshay','Shinde','Male',30,'9876500069','akshay.shinde@gmail.com','Kalyan East','Mumbai','421306','2025-03-15'),
('Nikita','Pawar','Female',24,'9876500070','nikita.pawar@gmail.com','Kalyan West','Mumbai','421301','2025-03-16'),
('Rahul','Deshmukh','Male',34,'9876500071','rahul.deshmukh71@gmail.com','Ambernath','Mumbai','421501','2025-03-17'),
('Pallavi','Jadhav','Female',27,'9876500072','pallavi.jadhav@gmail.com','Badlapur','Mumbai','421503','2025-03-18'),
('Sameer','Kadam','Male',32,'9876500073','sameer.kadam@gmail.com','Vikhroli','Mumbai','400079','2025-03-19'),
('Ruchi','Patankar','Female',25,'9876500074','ruchi.patankar@gmail.com','Bhandup West','Mumbai','400078','2025-03-20'),
('Tejas','Mhatre','Male',29,'9876500075','tejas.mhatre@gmail.com','Bhandup East','Mumbai','400042','2025-03-21'),
('Snehal','Chavan','Female',31,'9876500076','snehal.chavan76@gmail.com','Govandi','Mumbai','400043','2025-03-22'),
('Yogesh','Salunkhe','Male',36,'9876500077','yogesh.salunkhe@gmail.com','Mankhurd','Mumbai','400088','2025-03-23'),
('Isha','Bhosale','Female',23,'9876500078','isha.bhosale@gmail.com','CST','Mumbai','400001','2025-03-24'),
('Rohan','Kale','Male',28,'9876500079','rohan.kale79@gmail.com','Fort','Mumbai','400001','2025-03-25'),
('Mansi','Thakur','Female',26,'9876500080','mansi.thakur@gmail.com','Nariman Point','Mumbai','400021','2025-03-26'),
('Anjali','Patel','Female',25,'9876500081','anjali.patel81@gmail.com','Mazgaon','Mumbai','400010','2025-03-27'),
('Sumit','Sharma','Male',29,'9876500082','sumit.sharma82@gmail.com','Dongri','Mumbai','400009','2025-03-28'),
('Nehal','Joshi','Female',24,'9876500083','nehal.joshi83@gmail.com','Charni Road','Mumbai','400004','2025-03-29'),
('Aakash','Verma','Male',31,'9876500084','aakash.verma84@gmail.com','Grant Road','Mumbai','400007','2025-03-30'),
('Pooja','Desai','Female',28,'9876500085','pooja.desai85@gmail.com','Opera House','Mumbai','400004','2025-03-31'),
('Rohit','Kulkarni','Male',34,'9876500086','rohit.kulkarni86@gmail.com','Girgaon','Mumbai','400004','2025-04-01'),
('Komal','Patil','Female',27,'9876500087','komal.patil87@gmail.com','Cuffe Parade','Mumbai','400005','2025-04-02'),
('Harsh','Naik','Male',30,'9876500088','harsh.naik88@gmail.com','Tardeo','Mumbai','400034','2025-04-03'),
('Sneha','Pawar','Female',26,'9876500089','sneha.pawar89@gmail.com','Breach Candy','Mumbai','400026','2025-04-04'),
('Aditya','Sawant','Male',32,'9876500090','aditya.sawant90@gmail.com','Peddar Road','Mumbai','400026','2025-04-05'),
('Ritika','Shinde','Female',23,'9876500091','ritika.shinde91@gmail.com','Prabhadevi','Mumbai','400025','2025-04-06'),
('Karan','Jadhav','Male',35,'9876500092','karan.jadhav92@gmail.com','Shivaji Park','Mumbai','400028','2025-04-07'),
('Priyanka','More','Female',29,'9876500093','priyanka.more93@gmail.com','King Circle','Mumbai','400019','2025-04-08'),
('Vishal','Chavan','Male',28,'9876500094','vishal.chavan94@gmail.com','Antop Hill','Mumbai','400037','2025-04-09'),
('Sakshi','Kadam','Female',24,'9876500095','sakshi.kadam95@gmail.com','Cotton Green','Mumbai','400033','2025-04-10'),
('Nilesh','Bhosale','Male',33,'9876500096','nilesh.bhosale96@gmail.com','Reay Road','Mumbai','400010','2025-04-11'),
('Megha','Mhatre','Female',27,'9876500097','megha.mhatre97@gmail.com','Dockyard Road','Mumbai','400010','2025-04-12'),
('Yash','Patankar','Male',31,'9876500098','yash.patankar98@gmail.com','Sewri','Mumbai','400015','2025-04-13'),
('Rucha','Salunkhe','Female',26,'9876500099','rucha.salunkhe99@gmail.com','Chinchpokli','Mumbai','400011','2025-04-14'),
('Omkar','Thakur','Male',30,'9876500100','omkar.thakur100@gmail.com','Lalbaug','Mumbai','400012','2025-04-15');


INSERT INTO Categories (CategoryName)
VALUES
('North Indian'),
('South Indian'),
('Chinese'),
('Pizza'),
('Burger'),
('Biryani'),
('Fast Food'),
('Cafe'),
('Desserts'),
('Ice Cream'),
('Bakery'),
('Seafood'),
('Mughlai'),
('Street Food'),
('Healthy Food'),
('Juices'),
('Rolls'),
('Sandwich'),
('Momos'),
('Beverages');

USE SwiggyDB;

INSERT INTO Restaurants
(RestaurantName, CategoryID, OwnerName, Phone, Area, City, Rating, OpeningTime, ClosingTime)
VALUES
('Dominos Pizza Andheri',4,'Rahul Sharma','9823000001','Andheri','Mumbai',4.5,'10:00:00','11:00:00'),
('Pizza Hut Bandra',4,'Amit Mehta','9823000002','Bandra','Mumbai',4.4,'10:00:00','11:00:00'),
('Burger King Dadar',5,'Karan Patel','9823000003','Dadar','Mumbai',4.3,'09:00:00','11:00:00'),
('McDonalds Powai',7,'Nikhil Shah','9823000004','Powai','Mumbai',4.6,'09:00:00','11:30:00'),
('KFC Ghatkopar',7,'Rohit Verma','9823000005','Ghatkopar','Mumbai',4.5,'10:00:00','11:00:00'),
('Subway Chembur',15,'Sneha Joshi','9823000006','Chembur','Mumbai',4.2,'09:00:00','10:30:00'),
('Chinese Wok Borivali',3,'Anil Desai','9823000007','Borivali','Mumbai',4.4,'11:00:00','11:30:00'),
('Behrouz Biryani Kurla',6,'Pooja Kulkarni','9823000008','Kurla','Mumbai',4.7,'11:00:00','11:59:00'),
('Faasos Malad',17,'Vikas Naik','9823000009','Malad','Mumbai',4.3,'10:00:00','11:00:00'),
('Wow Momo Mulund',19,'Akash Patil','9823000010','Mulund','Mumbai',4.5,'10:00:00','10:30:00'),
('Naturals Ice Cream Juhu',10,'Ramesh Sawant','9823000011','Juhu','Mumbai',4.8,'11:00:00','12:00:00'),
('Cafe Coffee Day Fort',8,'Sunil Pawar','9823000012','Fort','Mumbai',4.1,'08:00:00','10:00:00'),
('Starbucks Lower Parel',8,'Deepak More','9823000013','Lower Parel','Mumbai',4.9,'08:00:00','11:00:00'),
('Haldirams Thane',1,'Suresh Gupta','9823000014','Thane','Mumbai',4.4,'09:00:00','11:00:00'),
('Sagar Ratna Vashi',2,'Manoj Rao','9823000015','Vashi','Mumbai',4.3,'08:00:00','10:30:00'),
('Barbeque Nation Worli',1,'Ajay Singh','9823000016','Worli','Mumbai',4.8,'12:00:00','11:30:00'),
('Mainland China Andheri',3,'Harish Kapoor','9823000017','Andheri','Mumbai',4.6,'12:00:00','11:00:00'),
('The Belgian Waffle Powai',9,'Neha Bansal','9823000018','Powai','Mumbai',4.5,'10:00:00','11:00:00'),
('Mad Over Donuts Bandra',11,'Priya Nair','9823000019','Bandra','Mumbai',4.4,'09:00:00','10:00:00'),
('Naturals Ice Cream Dadar',10,'Kishore Patil','9823000020','Dadar','Mumbai',4.7,'11:00:00','11:00:00');

USE SwiggyDB;

INSERT INTO Restaurants
(RestaurantName, CategoryID, OwnerName, Phone, Area, City, Rating, OpeningTime, ClosingTime)
VALUES
('Pizza Hut Andheri West',4,'Amit Sharma','9823000021','Andheri West','Mumbai',4.6,'10:00:00','11:00:00'),
('Dominos Bandra West',4,'Rajesh Patel','9823000022','Bandra West','Mumbai',4.5,'10:00:00','11:00:00'),
('Burger King Powai',5,'Nitin Shah','9823000023','Powai','Mumbai',4.3,'09:00:00','11:00:00'),
('McDonalds Malad West',7,'Rohit Mehta','9823000024','Malad West','Mumbai',4.4,'09:00:00','11:30:00'),
('KFC Borivali West',7,'Vikas Desai','9823000025','Borivali West','Mumbai',4.5,'10:00:00','11:00:00'),
('Subway Ghatkopar',15,'Sanjay Joshi','9823000026','Ghatkopar','Mumbai',4.2,'09:00:00','10:30:00'),
('Chinese Wok Dadar',3,'Ramesh Patil','9823000027','Dadar','Mumbai',4.6,'11:00:00','11:30:00'),
('Behrouz Biryani Chembur',6,'Pankaj Naik','9823000028','Chembur','Mumbai',4.8,'11:00:00','11:59:00'),
('Faasos Andheri East',17,'Ankit Kulkarni','9823000029','Andheri East','Mumbai',4.3,'10:00:00','11:00:00'),
('Wow Momo Kandivali',19,'Aakash Sawant','9823000030','Kandivali','Mumbai',4.4,'10:00:00','10:30:00'),
('Naturals Ice Cream Powai',10,'Vijay Pawar','9823000031','Powai','Mumbai',4.8,'11:00:00','12:00:00'),
('Cafe Coffee Day Bandra',8,'Suresh More','9823000032','Bandra','Mumbai',4.2,'08:00:00','10:00:00'),
('Starbucks BKC',8,'Karan Gupta','9823000033','BKC','Mumbai',4.9,'08:00:00','11:00:00'),
('Haldirams Navi Mumbai',1,'Mukesh Agarwal','9823000034','Navi Mumbai','Mumbai',4.4,'09:00:00','11:00:00'),
('Sagar Ratna Chembur',2,'Ajit Rao','9823000035','Chembur','Mumbai',4.3,'08:00:00','10:30:00'),
('Barbeque Nation Andheri',1,'Sanjay Singh','9823000036','Andheri','Mumbai',4.9,'12:00:00','11:30:00'),
('Mainland China Powai',3,'Deepak Kapoor','9823000037','Powai','Mumbai',4.7,'12:00:00','11:00:00'),
('The Belgian Waffle Borivali',9,'Mehul Shah','9823000038','Borivali','Mumbai',4.5,'10:00:00','11:00:00'),
('Mad Over Donuts Andheri',11,'Anjali Nair','9823000039','Andheri','Mumbai',4.4,'09:00:00','10:00:00'),
('Baskin Robbins Juhu',10,'Rohit Verma','9823000040','Juhu','Mumbai',4.8,'11:00:00','11:00:00');

USE SwiggyDB;

INSERT INTO MenuItems
(RestaurantID, FoodName, FoodType, Price, Availability)
VALUES
(1,'Margherita Pizza','Veg',249,'Yes'),
(1,'Farmhouse Pizza','Veg',399,'Yes'),
(1,'Veg Loaded Pizza','Veg',449,'Yes'),
(2,'Pepperoni Pizza','Non-Veg',499,'Yes'),
(2,'Cheese Burst Pizza','Veg',549,'Yes'),
(2,'Chicken Supreme Pizza','Non-Veg',599,'Yes'),
(3,'Veg Whopper','Veg',199,'Yes'),
(3,'Chicken Whopper','Non-Veg',249,'Yes'),
(3,'French Fries','Veg',129,'Yes'),
(4,'McAloo Tikki','Veg',69,'Yes'),
(4,'McVeggie Burger','Veg',179,'Yes'),
(4,'McChicken Burger','Non-Veg',199,'Yes'),
(5,'Chicken Bucket','Non-Veg',699,'Yes'),
(5,'Zinger Burger','Non-Veg',249,'Yes'),
(5,'Chicken Popcorn','Non-Veg',199,'Yes'),
(6,'Veg Delight Sandwich','Veg',179,'Yes'),
(6,'Paneer Tikka Sandwich','Veg',219,'Yes'),
(6,'Chicken Teriyaki Sandwich','Non-Veg',269,'Yes'),
(7,'Veg Hakka Noodles','Veg',229,'Yes'),
(7,'Chicken Fried Rice','Non-Veg',269,'Yes'),
(7,'Veg Manchurian','Veg',199,'Yes'),
(8,'Chicken Dum Biryani','Non-Veg',349,'Yes'),
(8,'Veg Biryani','Veg',279,'Yes'),
(8,'Mutton Biryani','Non-Veg',449,'Yes'),
(9,'Chicken Roll','Non-Veg',199,'Yes'),
(9,'Paneer Roll','Veg',179,'Yes'),
(9,'Double Chicken Roll','Non-Veg',249,'Yes'),
(10,'Veg Momos','Veg',149,'Yes'),
(10,'Chicken Momos','Non-Veg',179,'Yes'),
(10,'Fried Momos','Veg',199,'Yes'),
(11,'Tender Coconut','Veg',90,'Yes'),
(11,'Mango Ice Cream','Veg',120,'Yes'),
(11,'Chocolate Ice Cream','Veg',130,'Yes'),
(12,'Cold Coffee','Veg',180,'Yes'),
(12,'Cappuccino','Veg',160,'Yes'),
(13,'Cafe Latte','Veg',220,'Yes'),
(13,'Mocha','Veg',240,'Yes'),
(14,'Rajma Chawal','Veg',220,'Yes'),
(14,'Chole Bhature','Veg',250,'Yes'),
(15,'Masala Dosa','Veg',180,'Yes'),
(15,'Idli Sambar','Veg',150,'Yes'),
(16,'Paneer Tikka','Veg',399,'Yes'),
(16,'Chicken Tandoori','Non-Veg',599,'Yes'),
(17,'Chicken Schezwan','Non-Veg',320,'Yes'),
(17,'Veg Spring Roll','Veg',220,'Yes'),
(18,'Belgian Chocolate Waffle','Veg',220,'Yes'),
(18,'Nutella Waffle','Veg',260,'Yes'),
(19,'Chocolate Donut','Veg',120,'Yes'),
(19,'Blueberry Donut','Veg',130,'Yes'),
(20,'Strawberry Ice Cream','Veg',140,'Yes'),
(20,'Black Currant Ice Cream','Veg',150,'Yes'),
(21,'Veg Supreme Pizza','Veg',429,'Yes'),
(21,'Paneer Pizza','Veg',379,'Yes'),
(21,'Garlic Bread','Veg',149,'Yes'),
(22,'Chicken Dominator','Non-Veg',599,'Yes'),
(22,'Mexican Green Wave','Veg',449,'Yes'),
(22,'Choco Lava Cake','Veg',129,'Yes'),
(23,'Veg Burger','Veg',169,'Yes'),
(23,'Chicken Burger','Non-Veg',229,'Yes'),
(23,'French Fries','Veg',119,'Yes'),
(24,'McSpicy Paneer','Veg',229,'Yes'),
(24,'McSpicy Chicken','Non-Veg',259,'Yes'),
(24,'McFlurry Oreo','Veg',149,'Yes'),
(25,'Hot Wings','Non-Veg',299,'Yes'),
(25,'Chicken Strips','Non-Veg',279,'Yes'),
(25,'Pepsi','Veg',99,'Yes'),
(26,'Veggie Delight','Veg',189,'Yes'),
(26,'Chicken Tikka Sandwich','Non-Veg',249,'Yes'),
(26,'Cookies','Veg',79,'Yes'),
(27,'Veg Fried Rice','Veg',239,'Yes'),
(27,'Chicken Noodles','Non-Veg',279,'Yes'),
(27,'Honey Chilli Potato','Veg',199,'Yes'),
(28,'Chicken Hyderabadi Biryani','Non-Veg',399,'Yes'),
(28,'Veg Hyderabadi Biryani','Veg',299,'Yes'),
(28,'Raita','Veg',49,'Yes'),
(29,'Paneer Wrap','Veg',189,'Yes'),
(29,'Chicken Wrap','Non-Veg',229,'Yes'),
(29,'French Fries','Veg',129,'Yes'),
(30,'Steamed Veg Momos','Veg',149,'Yes'),
(30,'Steamed Chicken Momos','Non-Veg',179,'Yes'),
(30,'Momo Sauce','Veg',30,'Yes'),
(31,'Vanilla Ice Cream','Veg',110,'Yes'),
(31,'Butterscotch Ice Cream','Veg',130,'Yes'),
(32,'Espresso','Veg',150,'Yes'),
(32,'Chocolate Brownie','Veg',180,'Yes'),
(33,'Caramel Macchiato','Veg',260,'Yes'),
(33,'Java Chip Frappuccino','Veg',320,'Yes'),
(34,'Paneer Butter Masala','Veg',320,'Yes'),
(34,'Dal Makhani','Veg',260,'Yes'),
(35,'Plain Dosa','Veg',140,'Yes'),
(35,'Medu Vada','Veg',130,'Yes'),
(36,'Chicken Seekh Kebab','Non-Veg',420,'Yes'),
(36,'Veg Platter','Veg',450,'Yes'),
(37,'Schezwan Noodles','Veg',240,'Yes'),
(37,'Chicken Manchurian','Non-Veg',320,'Yes'),
(38,'Red Velvet Waffle','Veg',240,'Yes'),
(38,'Oreo Waffle','Veg',230,'Yes'),
(39,'Classic Donut','Veg',110,'Yes'),
(39,'Choco Sprinkle Donut','Veg',130,'Yes'),
(40,'Mango Sundae','Veg',180,'Yes'),
(40,'Kulfi Ice Cream','Veg',140,'Yes');

USE SwiggyDB;

INSERT INTO DeliveryPartners
(PartnerName, Phone, VehicleNumber, VehicleType, JoiningDate, Rating, Status)
VALUES
('Rahul Patil','9899000001','MH01AB1001','Bike','2024-01-10',4.8,'Available'),
('Amit Sharma','9899000002','MH02CD1002','Bike','2024-01-12',4.5,'Busy'),
('Rohit Mehta','9899000003','MH03EF1003','Scooter','2024-01-15',4.6,'Available'),
('Suresh Naik','9899000004','MH01GH1004','Bike','2024-01-18',4.3,'Offline'),
('Karan Shah','9899000005','MH04JK1005','Bike','2024-01-20',4.7,'Busy'),
('Nikhil Joshi','9899000006','MH02LM1006','Scooter','2024-01-22',4.4,'Available'),
('Vikas Pawar','9899000007','MH03NP1007','Bike','2024-01-25',4.2,'Available'),
('Ajay Kulkarni','9899000008','MH01QR1008','Bike','2024-01-28',4.9,'Busy'),
('Deepak More','9899000009','MH04ST1009','Scooter','2024-02-01',4.5,'Available'),
('Sunil Chavan','9899000010','MH02UV1010','Bike','2024-02-03',4.6,'Offline'),
('Akash Patil','9899000011','MH03WX1011','Bike','2024-02-05',4.4,'Available'),
('Manoj Jadhav','9899000012','MH01YZ1012','Scooter','2024-02-07',4.7,'Busy'),
('Pratik Desai','9899000013','MH04AA1013','Bike','2024-02-10',4.3,'Available'),
('Harsh Verma','9899000014','MH02BB1014','Bike','2024-02-12',4.5,'Available'),
('Yash Sawant','9899000015','MH03CC1015','Scooter','2024-02-15',4.8,'Busy'),
('Omkar Shinde','9899000016','MH01DD1016','Bike','2024-02-18',4.6,'Available'),
('Sameer Patankar','9899000017','MH04EE1017','Bike','2024-02-20',4.5,'Offline'),
('Aniket Bhosale','9899000018','MH02FF1018','Scooter','2024-02-22',4.7,'Available'),
('Tejas Mhatre','9899000019','MH03GG1019','Bike','2024-02-25',4.4,'Busy'),
('Sanket Salunkhe','9899000020','MH01HH1020','Bike','2024-02-28',4.6,'Available'),
('Vishal Patil','9899000021','MH01JK1021','Bike','2024-03-01',4.7,'Available'),
('Rahul More','9899000022','MH02KL1022','Scooter','2024-03-03',4.6,'Busy'),
('Nilesh Sharma','9899000023','MH03MN1023','Bike','2024-03-05',4.5,'Available'),
('Sagar Deshmukh','9899000024','MH04PQ1024','Bike','2024-03-08',4.8,'Available'),
('Rohit Naik','9899000025','MH01RS1025','Scooter','2024-03-10',4.4,'Offline'),
('Akshay Kulkarni','9899000026','MH02TU1026','Bike','2024-03-12',4.9,'Busy'),
('Abhishek Shah','9899000027','MH03VW1027','Bike','2024-03-14',4.6,'Available'),
('Manish Patel','9899000028','MH04XY1028','Scooter','2024-03-16',4.3,'Available'),
('Kishore Pawar','9899000029','MH01ZA1029','Bike','2024-03-18',4.7,'Busy'),
('Aakash Jadhav','9899000030','MH02BC1030','Bike','2024-03-20',4.5,'Available'),

('Prashant More','9899000031','MH03DE1031','Scooter','2024-03-22',4.4,'Offline'),
('Ketan Patil','9899000032','MH04FG1032','Bike','2024-03-24',4.8,'Available'),
('Ramesh Chavan','9899000033','MH01HI1033','Bike','2024-03-26',4.6,'Busy'),
('Vivek Salunkhe','9899000034','MH02JK1034','Scooter','2024-03-28',4.5,'Available'),
('Harshal Bhosale','9899000035','MH03LM1035','Bike','2024-03-30',4.7,'Available'),
('Amol Patankar','9899000036','MH04NO1036','Bike','2024-04-01',4.2,'Offline'),
('Ganesh Kale','9899000037','MH01PQ1037','Scooter','2024-04-03',4.6,'Busy'),
('Swapnil Sawant','9899000038','MH02RS1038','Bike','2024-04-05',4.8,'Available'),
('Mahesh Shinde','9899000039','MH03TU1039','Bike','2024-04-07',4.5,'Busy'),
('Chetan Mhatre','9899000040','MH04VW1040','Scooter','2024-04-09',4.4,'Available'),
('Aditya Patil','9899000041','MH01AB1041','Bike','2024-04-10',4.7,'Available'),
('Nikhil More','9899000042','MH02CD1042','Scooter','2024-04-11',4.5,'Busy'),
('Rohit Patankar','9899000043','MH03EF1043','Bike','2024-04-12',4.8,'Available'),
('Sandeep Jadhav','9899000044','MH04GH1044','Bike','2024-04-13',4.4,'Offline'),
('Ajinkya Shinde','9899000045','MH01IJ1045','Scooter','2024-04-14',4.6,'Available'),
('Vinay Chavan','9899000046','MH02KL1046','Bike','2024-04-15',4.5,'Busy'),
('Pravin Sawant','9899000047','MH03MN1047','Bike','2024-04-16',4.9,'Available'),
('Sachin Bhosale','9899000048','MH04OP1048','Scooter','2024-04-17',4.3,'Available'),
('Mangesh Kale','9899000049','MH01QR1049','Bike','2024-04-18',4.6,'Busy'),
('Anil Deshmukh','9899000050','MH02ST1050','Bike','2024-04-19',4.7,'Available'),
('Ravi Patil','9899000051','MH03UV1051','Scooter','2024-04-20',4.4,'Offline'),
('Kunal Sharma','9899000052','MH04WX1052','Bike','2024-04-21',4.8,'Available'),
('Tushar Naik','9899000053','MH01YZ1053','Bike','2024-04-22',4.5,'Busy'),
('Harish Pawar','9899000054','MH02AA1054','Scooter','2024-04-23',4.6,'Available'),
('Vivek Patil','9899000055','MH03BB1055','Bike','2024-04-24',4.7,'Available'),
('Anand Kulkarni','9899000056','MH04CC1056','Bike','2024-04-25',4.4,'Busy'),
('Suhas More','9899000057','MH01DD1057','Scooter','2024-04-26',4.5,'Available'),
('Mihir Shah','9899000058','MH02EE1058','Bike','2024-04-27',4.8,'Available'),
('Hemant Patankar','9899000059','MH03FF1059','Bike','2024-04-28',4.6,'Offline'),
('Ruturaj Salunkhe','9899000060','MH04GG1060','Scooter','2024-04-29',4.7,'Busy'),
('Sagar Patil','9899000061','MH01HH1061','Bike','2024-05-01',4.8,'Available'),
('Akshay More','9899000062','MH02JJ1062','Scooter','2024-05-02',4.6,'Busy'),
('Nilesh Chavan','9899000063','MH03KK1063','Bike','2024-05-03',4.5,'Available'),
('Prashant Patankar','9899000064','MH04LL1064','Bike','2024-05-04',4.7,'Offline'),
('Ketan Sawant','9899000065','MH01MM1065','Scooter','2024-05-05',4.4,'Available'),
('Yogesh Deshmukh','9899000066','MH02NN1066','Bike','2024-05-06',4.9,'Busy'),
('Ganesh Jadhav','9899000067','MH03PP1067','Bike','2024-05-07',4.7,'Available'),
('Mahesh Pawar','9899000068','MH04QQ1068','Scooter','2024-05-08',4.5,'Available'),
('Rakesh Naik','9899000069','MH01RR1069','Bike','2024-05-09',4.6,'Busy'),
('Chetan Sharma','9899000070','MH02SS1070','Bike','2024-05-10',4.8,'Available'),
('Siddhesh Patil','9899000071','MH03TT1071','Scooter','2024-05-11',4.4,'Offline'),
('Omkar Chavan','9899000072','MH04UU1072','Bike','2024-05-12',4.6,'Available'),
('Harshal More','9899000073','MH01VV1073','Bike','2024-05-13',4.7,'Busy'),
('Amit Salunkhe','9899000074','MH02WW1074','Scooter','2024-05-14',4.5,'Available'),
('Shubham Kale','9899000075','MH03XX1075','Bike','2024-05-15',4.8,'Available'),
('Rohan Patankar','9899000076','MH04YY1076','Bike','2024-05-16',4.3,'Offline'),
('Tejas Shinde','9899000077','MH01ZZ1077','Scooter','2024-05-17',4.7,'Busy'),
('Aniket More','9899000078','MH02AB1078','Bike','2024-05-18',4.6,'Available'),
('Swapnil Kulkarni','9899000079','MH03CD1079','Bike','2024-05-19',4.5,'Busy'),
('Kishore Patil','9899000080','MH04EF1080','Scooter','2024-05-20',4.8,'Available'),
('Rahul Kulkarni','9899000081','MH01GH1081','Bike','2024-05-21',4.7,'Available'),
('Pratik Patil','9899000082','MH02HJ1082','Scooter','2024-05-22',4.6,'Busy'),
('Nitin Chavan','9899000083','MH03JK1083','Bike','2024-05-23',4.5,'Available'),
('Aakash More','9899000084','MH04KL1084','Bike','2024-05-24',4.8,'Available'),
('Harsh Jadhav','9899000085','MH01MN1085','Scooter','2024-05-25',4.4,'Offline'),
('Omkar Sawant','9899000086','MH02PQ1086','Bike','2024-05-26',4.9,'Busy'),
('Abhishek Patankar','9899000087','MH03RS1087','Bike','2024-05-27',4.6,'Available'),
('Yash Deshmukh','9899000088','MH04TU1088','Scooter','2024-05-28',4.3,'Available'),
('Deepak Kale','9899000089','MH01VW1089','Bike','2024-05-29',4.7,'Busy'),
('Vikas Salunkhe','9899000090','MH02XY1090','Bike','2024-05-30',4.5,'Available'),
('Sanket Pawar','9899000091','MH03ZA1091','Scooter','2024-05-31',4.4,'Offline'),
('Rohit Sharma','9899000092','MH04BC1092','Bike','2024-06-01',4.8,'Available'),
('Ajay Patil','9899000093','MH01DE1093','Bike','2024-06-02',4.6,'Busy'),
('Kunal Naik','9899000094','MH02FG1094','Scooter','2024-06-03',4.5,'Available'),
('Sachin Chavan','9899000095','MH03HI1095','Bike','2024-06-04',4.7,'Available'),
('Vinay More','9899000096','MH04JK1096','Bike','2024-06-05',4.2,'Offline'),
('Manoj Patankar','9899000097','MH01LM1097','Scooter','2024-06-06',4.6,'Busy'),
('Akshay Shah','9899000098','MH02NO1098','Bike','2024-06-07',4.8,'Available'),
('Ganesh Kulkarni','9899000099','MH03PQ1099','Bike','2024-06-08',4.5,'Busy'),
('Tejas Bhosale','9899000100','MH04RS1100','Scooter','2024-06-09',4.7,'Available');

USE SwiggyDB;

INSERT INTO Coupons
(CouponCode, DiscountPercent, MinimumOrder, ExpiryDate, Status)
VALUES
('WELCOME50',50,299,'2026-12-31','Active'),
('FIRST100',20,399,'2026-12-31','Active'),
('SAVE30',30,499,'2026-12-31','Active'),
('BIG60',60,699,'2026-12-31','Active'),
('SWIGGY20',20,199,'2026-12-31','Active'),
('FREEDEL',15,249,'2026-12-31','Active'),
('PIZZA50',25,399,'2026-12-31','Active'),
('BURGER25',25,299,'2026-12-31','Active'),
('BIRYANI40',40,499,'2026-12-31','Active'),
('CAFE15',15,199,'2026-12-31','Active'),
('WELCOME10',10,149,'2026-12-31','Active'),
('NEWUSER30',30,299,'2026-12-31','Active'),
('SUPER50',50,599,'2026-12-31','Active'),
('HOTDEAL20',20,249,'2026-12-31','Active'),
('SAVE100',35,799,'2026-12-31','Active'),
('MONDAY20',20,199,'2026-12-31','Active'),
('TUESDAY25',25,349,'2026-12-31','Active'),
('WEDNESDAY30',30,399,'2026-12-31','Active'),
('THURSDAY35',35,449,'2026-12-31','Active'),
('FRIDAY40',40,499,'2026-12-31','Active'),
('SATURDAY45',45,599,'2026-12-31','Active'),
('SUNDAY50',50,699,'2026-12-31','Active'),
('MEAL20',20,299,'2026-12-31','Active'),
('LUNCH25',25,349,'2026-12-31','Active'),
('DINNER30',30,499,'2026-12-31','Active'),
('BREAKFAST15',15,199,'2026-12-31','Active'),
('COMBO40',40,599,'2026-12-31','Active'),
('PARTY50',50,999,'2026-12-31','Active'),
('FESTIVE35',35,499,'2026-12-31','Active'),
('HAPPY20',20,299,'2026-12-31','Active'),
('FOODIE25',25,349,'2026-12-31','Active'),
('CHEF30',30,399,'2026-12-31','Active'),
('SPICY35',35,449,'2026-12-31','Active'),
('TASTY40',40,499,'2026-12-31','Active'),
('YUMMY45',45,599,'2026-12-31','Active'),
('CRISPY20',20,249,'2026-12-31','Active'),
('HEALTH15',15,199,'2026-12-31','Active'),
('FRESH25',25,299,'2026-12-31','Active'),
('VEGGIE30',30,399,'2026-12-31','Active'),
('NONVEG35',35,499,'2026-12-31','Active'),
('ICE20',20,199,'2026-12-31','Active'),
('COFFEE15',15,149,'2026-12-31','Active'),
('SHAKE25',25,249,'2026-12-31','Active'),
('DESSERT30',30,299,'2026-12-31','Active'),
('MOMO20',20,199,'2026-12-31','Active'),
('ROLL25',25,249,'2026-12-31','Active'),
('PASTA30',30,349,'2026-12-31','Active'),
('SNACK15',15,149,'2026-12-31','Active'),
('FAST20',20,249,'2026-12-31','Active'),
('MEGA50',50,999,'2026-12-31','Active'),
('SAVE15',15,199,'2027-12-31','Active'),
('SAVE20PLUS',20,299,'2027-12-31','Active'),
('SAVE25PLUS',25,399,'2027-12-31','Active'),
('SAVE35PLUS',35,499,'2027-12-31','Active'),
('SAVE45PLUS',45,699,'2027-12-31','Active'),
('FOOD50',50,999,'2027-12-31','Active'),
('MEAL25',25,299,'2027-12-31','Active'),
('DINING30',30,399,'2027-12-31','Active'),
('LUNCH50',50,699,'2027-12-31','Active'),
('DINNER40',40,499,'2027-12-31','Active'),
('WEEKEND20',20,299,'2027-12-31','Active'),
('WEEKEND30',30,399,'2027-12-31','Active'),
('WEEKEND40',40,499,'2027-12-31','Active'),
('WEEKEND50',50,699,'2027-12-31','Active'),
('MIDNIGHT25',25,349,'2027-12-31','Active'),
('BREAKFAST20',20,199,'2027-12-31','Active'),
('BRUNCH30',30,299,'2027-12-31','Active'),
('EVENING15',15,199,'2027-12-31','Active'),
('NIGHTOWL40',40,499,'2027-12-31','Active'),
('SUPERDEAL50',50,899,'2027-12-31','Active'),
('CHEESE25',25,299,'2027-12-31','Active'),
('PIZZA30',30,399,'2027-12-31','Active'),
('BURGER35',35,349,'2027-12-31','Active'),
('BIRYANI50',50,799,'2027-12-31','Active'),
('ROLL30',30,249,'2027-12-31','Active'),
('SHAWARMA25',25,299,'2027-12-31','Active'),
('NOODLES20',20,249,'2027-12-31','Active'),
('FRIEDRICE30',30,349,'2027-12-31','Active'),
('PASTA40',40,449,'2027-12-31','Active'),
('CAKE25',25,299,'2027-12-31','Active'),
('ICECREAM20',20,199,'2027-12-31','Active'),
('COFFEE30',30,249,'2027-12-31','Active'),
('SHAKE35',35,299,'2027-12-31','Active'),
('DESSERT40',40,399,'2027-12-31','Active'),
('FAMILY50',50,999,'2027-12-31','Active'),
('PARTY60',60,1499,'2027-12-31','Active'),
('COMBO25',25,349,'2027-12-31','Active'),
('VALUE30',30,399,'2027-12-31','Active'),
('MEGASAVE40',40,599,'2027-12-31','Active'),
('FLASH15',15,199,'2027-12-31','Active'),
('FLASH25',25,299,'2027-12-31','Active'),
('FLASH35',35,399,'2027-12-31','Active'),
('FLASH45',45,499,'2027-12-31','Active'),
('FLASH50',50,699,'2027-12-31','Active'),
('APPONLY20',20,249,'2027-12-31','Active'),
('ONLINE25',25,299,'2027-12-31','Active'),
('PAYONLINE30',30,399,'2027-12-31','Active'),
('UPISAVE40',40,499,'2027-12-31','Active'),
('BIGBITE50',50,999,'2027-12-31','Active');


INSERT INTO Orders
(CustomerID, RestaurantID, PartnerID, CouponID, OrderDate, TotalAmount, OrderStatus, DeliveryAddress)
VALUES
(1,1,1,1,'2025-02-01 12:30:00',647.00,'Delivered','Andheri West, Mumbai'),
(1,1,2,2,'2025-02-03 07:45:00',577.00,'Delivered','Andheri West, Mumbai'),
(1,3,3,8,'2025-02-05 01:15:00',497.00,'Delivered','Andheri West, Mumbai'),
(2,2,2,2,'2025-02-02 13:15:00',607.00,'Delivered','Bandra, Mumbai'),
(3,3,3,3,'2025-02-03 19:10:00',597.00,'Delivered','Borivali, Mumbai'),
(4,4,4,4,'2025-02-04 18:20:00',846.00,'Delivered','Dadar, Mumbai'),
(5,5,5,5,'2025-02-05 20:00:00',597.00,'Delivered','Chembur, Mumbai'),
(6,6,6,6,'2025-02-06 12:45:00',457.00,'Pending','Powai, Mumbai'),
(7,7,7,7,'2025-02-07 13:30:00',827.00,'Delivered','Ghatkopar, Mumbai'),
(8,8,8,8,'2025-02-08 19:45:00',537.00,'Cancelled','Kurla, Mumbai'),
(9,9,9,9,'2025-02-09 18:30:00',647.00,'Delivered','Malad, Mumbai'),
(10,10,10,10,'2025-02-10 20:15:00',557.00,'Delivered','Mulund, Mumbai'),
(11,11,11,11,'2025-02-11 21:10:00',796.00,'Delivered','Juhu, Mumbai'),
(12,12,12,12,'2025-02-12 09:20:00',736.00,'Delivered','Fort, Mumbai'),
(13,13,13,13,'2025-02-13 17:10:00',756.00,'Delivered','Lower Parel, Mumbai'),
(14,14,14,14,'2025-02-14 13:25:00',946.00,'Delivered','Thane, Mumbai'),
(15,15,15,15,'2025-02-15 08:40:00',507.00,'Delivered','Vashi, Mumbai'),
(16,16,16,16,'2025-02-16 19:00:00',596.00,'Delivered','Worli, Mumbai'),
(17,17,17,17,'2025-02-17 20:15:00',857.00,'Delivered','Andheri, Mumbai'),
(18,18,18,18,'2025-02-18 15:10:00',477.00,'Delivered','Powai, Mumbai'),
(19,19,19,19,'2025-02-19 11:30:00',847.00,'Delivered','Bandra, Mumbai'),
(20,20,20,20,'2025-02-20 21:20:00',747.00,'Pending','Dadar, Mumbai'),
(21,21,21,21,'2025-02-21 12:15:00',626.00,'Delivered','Andheri West, Mumbai'),
(22,22,22,22,'2025-02-22 18:45:00',456.00,'Delivered','Bandra West, Mumbai'),
(23,23,23,23,'2025-02-23 13:10:00',816.00,'Cancelled','Powai, Mumbai'),
(24,24,24,24,'2025-02-24 19:40:00',896.00,'Delivered','Malad West, Mumbai'),
(25,25,25,25,'2025-02-25 20:30:00',896.00,'Delivered','Borivali West, Mumbai'),
(26,26,26,26,'2025-02-26 11:45:00',377.00,'Delivered','Ghatkopar, Mumbai'),
(27,27,27,27,'2025-02-27 18:10:00',1176.00,'Delivered','Dadar, Mumbai'),
(28,28,28,28,'2025-02-28 20:50:00',756.00,'Delivered','Chembur, Mumbai'),
(29,29,29,29,'2025-03-01 14:15:00',786.00,'Delivered','Andheri East, Mumbai'),
(30,30,30,30,'2025-03-02 19:25:00',397.00,'Delivered','Kandivali, Mumbai'),
(31,31,31,31,'2025-03-03 21:00:00',647.00,'Delivered','Powai, Mumbai'),
(32,32,32,32,'2025-03-04 10:15:00',1026.00,'Delivered','Bandra, Mumbai'),
(33,33,33,33,'2025-03-05 18:20:00',816.00,'Delivered','BKC, Mumbai'),
(34,34,34,34,'2025-03-06 13:30:00',617.00,'Delivered','Navi Mumbai'),
(35,35,35,35,'2025-03-07 09:40:00',448.00,'Delivered','Chembur, Mumbai'),
(36,36,36,36,'2025-03-08 20:20:00',655.00,'Delivered','Andheri, Mumbai'),
(37,37,37,37,'2025-03-09 19:30:00',956.00,'Delivered','Powai, Mumbai'),
(38,38,38,38,'2025-03-10 15:50:00',696.00,'Cancelled','Borivali, Mumbai'),
(39,39,39,39,'2025-03-11 12:45:00',1095.00,'Delivered','Andheri, Mumbai'),
(40,40,40,40,'2025-03-12 18:35:00',747.00,'Delivered','Juhu, Mumbai'),
(41,1,41,41,'2025-03-13 13:20:00',457.00,'Delivered','Malad East, Mumbai'),
(42,2,42,42,'2025-03-14 19:40:00',607.00,'Delivered','Malad West, Mumbai'),
(43,3,43,43,'2025-03-15 12:25:00',756.00,'Delivered','Kandivali East, Mumbai'),
(44,4,44,44,'2025-03-16 20:10:00',946.00,'Delivered','Kandivali West, Mumbai'),
(45,5,45,45,'2025-03-17 18:30:00',656.00,'Delivered','Borivali East, Mumbai'),
(46,6,46,46,'2025-03-18 11:20:00',497.00,'Delivered','Borivali West, Mumbai'),
(47,7,47,47,'2025-03-19 19:15:00',1085.00,'Delivered','Dahisar East, Mumbai'),
(48,8,48,48,'2025-03-20 21:00:00',597.00,'Delivered','Dahisar West, Mumbai'),
(49,9,49,49,'2025-03-21 13:10:00',796.00,'Delivered','Mira Road, Mumbai'),
(50,10,50,50,'2025-03-22 20:25:00',697.00,'Delivered','Bhayandar, Mumbai'),
(51,11,51,51,'2025-03-23 12:10:00',886.00,'Delivered','Thane West, Mumbai'),
(52,12,52,52,'2025-03-23 18:20:00',756.00,'Delivered','Thane East, Mumbai'),
(53,13,53,53,'2025-03-24 09:45:00',587.00,'Pending','Airoli, Mumbai'),
(54,14,54,54,'2025-03-24 20:15:00',615.00,'Delivered','Ghansoli, Mumbai'),
(55,15,55,55,'2025-03-25 08:30:00',557.00,'Delivered','Kopar Khairane, Mumbai'),
(56,16,56,56,'2025-03-25 19:45:00',727.00,'Delivered','Vashi, Mumbai'),
(57,17,57,57,'2025-03-26 18:10:00',917.00,'Delivered','Sanpada, Mumbai'),
(58,18,58,58,'2025-03-26 15:30:00',945.00,'Delivered','Nerul, Mumbai'),
(59,19,59,59,'2025-03-27 11:50:00',457.00,'Delivered','Belapur, Mumbai'),
(60,20,60,60,'2025-03-27 20:40:00',747.00,'Delivered','Seawoods, Mumbai'),
(63,23,63,63,'2025-03-28 12:15:00',836.00,'Delivered','Panvel, Mumbai'),
(64,24,64,64,'2025-03-28 19:30:00',1096.00,'Delivered','Kharghar, Mumbai'),
(65,25,65,65,'2025-03-29 13:10:00',705.00,'Delivered','Kamothe, Mumbai'),
(66,26,66,66,'2025-03-29 20:05:00',417.00,'Delivered','Kalamboli, Mumbai'),
(67,27,67,67,'2025-03-30 11:40:00',776.00,'Delivered','Ulwe, Mumbai'),
(68,28,68,68,'2025-03-30 18:55:00',787.00,'Cancelled','Taloja, Mumbai'),
(69,29,69,69,'2025-03-31 09:20:00',795.00,'Delivered','Dombivli East, Mumbai'),
(70,30,70,70,'2025-03-31 20:15:00',427.00,'Delivered','Dombivli West, Mumbai'),
(71,31,71,71,'2025-04-01 12:30:00',776.00,'Delivered','Kalyan East, Mumbai'),
(72,32,72,72,'2025-04-01 19:45:00',617.00,'Delivered','Kalyan West, Mumbai'),
(73,33,73,73,'2025-04-02 13:00:00',1056.00,'Pending','Ambernath, Mumbai'),
(74,34,74,74,'2025-04-02 20:20:00',547.00,'Delivered','Badlapur, Mumbai'),
(75,35,75,75,'2025-04-03 11:10:00',1095.00,'Delivered','Vikhroli, Mumbai'),
(76,36,76,76,'2025-04-03 18:40:00',417.00,'Delivered','Bhandup West, Mumbai');

INSERT INTO OrderDetails
(OrderID, MenuID, Quantity, Price, SubTotal)
VALUES
(1,1,2,249.00,498.00),
(1,3,1,149.00,149.00),
(2,2,2,199.00,398.00),
(2,5,1,179.00,179.00),
(3,4,1,299.00,299.00),
(3,6,2,99.00,198.00),
(4,7,1,349.00,349.00),
(4,8,2,129.00,258.00),
(5,9,1,159.00,159.00),
(5,10,2,219.00,438.00),
(6,1,1,249.00,249.00),
(6,2,3,199.00,597.00),
(7,3,2,149.00,298.00),
(7,4,1,299.00,299.00),
(8,5,2,179.00,358.00),
(8,6,1,99.00,99.00),
(9,7,2,349.00,698.00),
(9,8,1,129.00,129.00),
(10,9,2,159.00,318.00),
(10,10,1,219.00,219.00),
(11,1,2,249.00,498.00),
(11,3,1,149.00,149.00),
(12,2,1,199.00,199.00),
(12,5,2,179.00,358.00),
(13,4,2,299.00,598.00),
(13,6,2,99.00,198.00),
(14,7,1,349.00,349.00),
(14,8,3,129.00,387.00),
(15,9,2,159.00,318.00),
(15,10,2,219.00,438.00),
(16,1,3,249.00,747.00),
(16,2,1,199.00,199.00),
(17,3,1,149.00,149.00),
(17,5,2,179.00,358.00),
(18,4,1,299.00,299.00),
(18,6,3,99.00,297.00),
(19,7,2,349.00,698.00),
(19,9,1,159.00,159.00),
(20,8,2,129.00,258.00),
(20,10,1,219.00,219.00),
(21,1,1,249.00,249.00),
(21,4,2,299.00,598.00),
(22,2,2,199.00,398.00),
(22,7,1,349.00,349.00),
(23,3,3,149.00,447.00),
(23,5,1,179.00,179.00),
(24,6,2,99.00,198.00),
(24,8,2,129.00,258.00),
(25,9,1,159.00,159.00),
(25,10,3,219.00,657.00),
(26,1,2,249.00,498.00),
(26,2,2,199.00,398.00),
(27,3,2,149.00,298.00),
(27,4,2,299.00,598.00),
(28,5,1,179.00,179.00),
(28,6,2,99.00,198.00),
(29,7,3,349.00,1047.00),
(29,8,1,129.00,129.00),
(30,9,2,159.00,318.00),
(30,10,2,219.00,438.00),
(31,1,1,249.00,249.00),
(31,5,3,179.00,537.00),
(32,2,1,199.00,199.00),
(32,6,2,99.00,198.00),
(33,3,2,149.00,298.00),
(33,7,1,349.00,349.00),
(34,4,3,299.00,897.00),
(34,8,1,129.00,129.00),
(35,9,2,159.00,318.00),
(35,1,2,249.00,498.00),
(36,10,1,219.00,219.00),
(36,2,2,199.00,398.00),
(37,3,1,149.00,149.00),
(37,4,1,299.00,299.00),
(38,5,2,179.00,358.00),
(38,6,3,99.00,297.00),
(39,7,2,349.00,698.00),
(39,8,2,129.00,258.00),
(40,9,3,159.00,477.00),
(40,10,1,219.00,219.00),
(41,1,2,249.00,498.00),
(41,2,3,199.00,597.00),
(42,3,1,149.00,149.00),
(42,4,2,299.00,598.00),
(43,5,2,179.00,358.00),
(43,6,1,99.00,99.00),
(44,7,1,349.00,349.00),
(44,8,2,129.00,258.00),
(45,9,2,159.00,318.00),
(45,10,2,219.00,438.00),
(46,1,3,249.00,747.00),
(46,2,1,199.00,199.00),
(47,3,2,149.00,298.00),
(47,5,2,179.00,358.00),
(48,4,1,299.00,299.00),
(48,6,2,99.00,198.00),
(49,7,2,349.00,698.00),
(49,8,3,129.00,387.00),
(50,9,1,159.00,159.00),
(50,10,2,219.00,438.00),
(51,1,2,249.00,498.00),
(51,3,2,149.00,298.00),
(52,2,2,199.00,398.00),
(52,4,1,299.00,299.00),
(53,5,3,179.00,537.00),
(53,7,1,349.00,349.00),
(54,1,2,249.00,498.00),
(54,8,2,129.00,258.00),
(55,3,1,149.00,149.00),
(55,10,2,219.00,438.00),
(56,6,3,99.00,297.00),
(56,9,2,159.00,318.00),
(57,2,1,199.00,199.00),
(57,5,2,179.00,358.00),
(58,4,2,299.00,598.00),
(58,8,1,129.00,129.00),
(59,7,2,349.00,698.00),
(59,10,1,219.00,219.00),
(60,1,3,249.00,747.00),
(60,6,2,99.00,198.00),
(61,3,2,149.00,298.00),
(61,9,1,159.00,159.00),
(62,2,2,199.00,398.00),
(62,7,1,349.00,349.00),
(63,5,1,179.00,179.00),
(63,10,3,219.00,657.00),
(64,1,2,249.00,498.00),
(64,4,2,299.00,598.00),
(65,3,3,149.00,447.00),
(65,8,2,129.00,258.00),
(66,6,1,99.00,99.00),
(66,9,2,159.00,318.00),
(67,2,3,199.00,597.00),
(67,5,1,179.00,179.00),
(68,7,1,349.00,349.00),
(68,10,2,219.00,438.00),
(69,1,2,249.00,498.00),
(69,6,3,99.00,297.00),
(70,3,2,149.00,298.00),
(70,8,1,129.00,129.00),
(71,4,1,299.00,299.00),
(71,9,3,159.00,477.00),
(72,2,2,199.00,398.00),
(72,10,1,219.00,219.00),
(73,5,2,179.00,358.00),
(73,7,2,349.00,698.00),
(74,1,1,249.00,249.00),
(74,3,2,149.00,298.00),
(75,4,3,299.00,897.00),
(75,6,2,99.00,198.00),
(76,8,2,129.00,258.00),
(76,9,1,159.00,159.00);


INSERT INTO Payments
(OrderID, PaymentMode, PaymentStatus, TransactionID, Amount, PaymentDate)
VALUES
(1,'UPI','Success','TXN00001',647.00,'2025-02-01 12:33:00'),
(2,'Cash','Success','CASH00002',577.00,'2025-02-03 07:48:00'),
(3,'Credit Card','Success','TXN00003',497.00,'2025-02-05 01:18:00'),
(4,'Debit Card','Success','TXN00004',607.00,'2025-02-02 13:18:00'),
(5,'Wallet','Success','TXN00005',597.00,'2025-02-03 19:13:00'),
(6,'Net Banking','Success','TXN00006',846.00,'2025-02-04 18:23:00'),
(7,'UPI','Success','TXN00007',597.00,'2025-02-05 20:03:00'),
(8,'Cash','Pending','CASH00008',457.00,'2025-02-06 12:48:00'),
(9,'Credit Card','Success','TXN00009',827.00,'2025-02-07 13:33:00'),
(10,'Debit Card','Failed','TXN00010',537.00,'2025-02-08 19:48:00'),
(11,'Wallet','Success','TXN00011',647.00,'2025-02-09 18:33:00'),
(12,'Net Banking','Success','TXN00012',557.00,'2025-02-10 20:18:00'),
(13,'UPI','Success','TXN00013',796.00,'2025-02-11 21:13:00'),
(14,'Cash','Success','CASH00014',736.00,'2025-02-12 09:23:00'),
(15,'Credit Card','Success','TXN00015',756.00,'2025-02-13 17:13:00'),
(16,'Debit Card','Success','TXN00016',946.00,'2025-02-14 13:28:00'),
(17,'Wallet','Success','TXN00017',507.00,'2025-02-15 08:43:00'),
(18,'Net Banking','Success','TXN00018',596.00,'2025-02-16 19:03:00'),
(19,'UPI','Success','TXN00019',857.00,'2025-02-17 20:18:00'),
(20,'Cash','Success','CASH00020',477.00,'2025-02-18 15:13:00'),
(21,'Credit Card','Success','TXN00021',847.00,'2025-02-19 11:33:00'),
(22,'Debit Card','Pending','TXN00022',747.00,'2025-02-20 21:23:00'),
(23,'Wallet','Success','TXN00023',626.00,'2025-02-21 12:18:00'),
(24,'Net Banking','Success','TXN00024',456.00,'2025-02-22 18:48:00'),
(25,'UPI','Failed','TXN00025',816.00,'2025-02-23 13:13:00'),
(26,'Cash','Success','CASH00026',896.00,'2025-02-24 19:43:00'),
(27,'Credit Card','Success','TXN00027',896.00,'2025-02-25 20:33:00'),
(28,'Debit Card','Success','TXN00028',377.00,'2025-02-26 11:48:00'),
(29,'Wallet','Success','TXN00029',1176.00,'2025-02-27 18:13:00'),
(30,'Net Banking','Success','TXN00030',756.00,'2025-02-28 20:53:00'),
(31,'UPI','Success','TXN00031',786.00,'2025-03-01 14:18:00'),
(32,'Cash','Success','CASH00032',397.00,'2025-03-02 19:28:00'),
(33,'Credit Card','Success','TXN00033',647.00,'2025-03-03 21:03:00'),
(34,'Debit Card','Success','TXN00034',1026.00,'2025-03-04 10:18:00'),
(35,'Wallet','Success','TXN00035',816.00,'2025-03-05 18:23:00'),
(36,'Net Banking','Success','TXN00036',617.00,'2025-03-06 13:33:00'),
(37,'UPI','Success','TXN00037',448.00,'2025-03-07 09:43:00'),
(38,'Cash','Success','CASH00038',655.00,'2025-03-08 20:23:00'),
(39,'Credit Card','Success','TXN00039',956.00,'2025-03-09 19:33:00'),
(40,'Debit Card','Failed','TXN00040',696.00,'2025-03-10 15:53:00'),
(41,'Wallet','Success','TXN00041',1095.00,'2025-03-11 12:48:00'),
(42,'Net Banking','Success','TXN00042',747.00,'2025-03-12 18:38:00'),
(43,'UPI','Success','TXN00043',457.00,'2025-03-13 13:23:00'),
(44,'Cash','Success','CASH00044',607.00,'2025-03-14 19:43:00'),
(45,'Credit Card','Success','TXN00045',756.00,'2025-03-15 12:28:00'),
(46,'Debit Card','Success','TXN00046',946.00,'2025-03-16 20:13:00'),
(47,'Wallet','Success','TXN00047',656.00,'2025-03-17 18:33:00'),
(48,'Net Banking','Success','TXN00048',497.00,'2025-03-18 11:23:00'),
(49,'UPI','Success','TXN00049',1085.00,'2025-03-19 19:18:00'),
(50,'Cash','Success','CASH00050',597.00,'2025-03-20 21:03:00'),
(51,'Credit Card','Success','TXN00051',796.00,'2025-03-21 13:13:00'),
(52,'Debit Card','Success','TXN00052',697.00,'2025-03-22 20:28:00'),
(53,'Wallet','Success','TXN00053',886.00,'2025-03-23 12:13:00'),
(54,'Net Banking','Success','TXN00054',756.00,'2025-03-23 18:23:00'),
(55,'UPI','Pending','TXN00055',587.00,'2025-03-24 09:48:00'),
(56,'Cash','Success','CASH00056',615.00,'2025-03-24 20:18:00'),
(57,'Credit Card','Success','TXN00057',557.00,'2025-03-25 08:33:00'),
(58,'Debit Card','Success','TXN00058',727.00,'2025-03-25 19:48:00'),
(59,'Wallet','Success','TXN00059',917.00,'2025-03-26 18:13:00'),
(60,'Net Banking','Success','TXN00060',945.00,'2025-03-26 15:33:00'),
(61,'UPI','Success','TXN00061',457.00,'2025-03-27 11:53:00'),
(62,'Cash','Success','CASH00062',747.00,'2025-03-27 20:43:00'),
(63,'Credit Card','Success','TXN00063',836.00,'2025-03-28 12:18:00'),
(64,'Debit Card','Success','TXN00064',1096.00,'2025-03-28 19:33:00'),
(65,'Wallet','Success','TXN00065',705.00,'2025-03-29 13:13:00'),
(66,'Net Banking','Success','TXN00066',417.00,'2025-03-29 20:08:00'),
(67,'UPI','Success','TXN00067',776.00,'2025-03-30 11:43:00'),
(68,'Cash','Failed','CASH00068',787.00,'2025-03-30 18:58:00'),
(69,'Credit Card','Success','TXN00069',795.00,'2025-03-31 09:23:00'),
(70,'Debit Card','Success','TXN00070',427.00,'2025-03-31 20:18:00'),
(71,'Wallet','Success','TXN00071',776.00,'2025-04-01 12:33:00'),
(72,'Net Banking','Success','TXN00072',617.00,'2025-04-01 19:48:00'),
(73,'UPI','Pending','TXN00073',1056.00,'2025-04-02 13:03:00'),
(74,'Cash','Success','CASH00074',547.00,'2025-04-02 20:23:00'),
(75,'Credit Card','Success','TXN00075',1095.00,'2025-04-03 11:13:00'),
(76,'Debit Card','Success','TXN00076',417.00,'2025-04-03 18:43:00');


INSERT INTO Reviews
(CustomerID, RestaurantID, Rating, ReviewText, ReviewDate)
VALUES
(45,5,4,'Very satisfied with the quality and quantity.','2025-03-20'),
(21,21,5,'Very satisfied with the quality and quantity.','2025-02-24'),
(55,15,2,'Order was missing an item.','2025-03-26'),
(5,5,3,'Average taste, delivery took a while.','2025-02-06'),
(10,10,5,'Fresh food and generous portions.','2025-02-13'),
(57,17,4,'Great taste, will order again.','2025-03-29'),
(37,37,5,'Packaging was neat and food quality was excellent.','2025-03-11'),
(72,32,4,'Fresh food and generous portions.','2025-04-03'),
(26,26,3,'Taste was fine but packaging could improve.','2025-03-01'),
(41,1,3,'Food was okay, nothing special.','2025-03-14'),
(2,2,2,'Food arrived cold and late.','2025-02-03'),
(35,35,3,'Decent food but could be better.','2025-03-10'),
(14,14,5,'Amazing experience, highly recommend this place.','2025-02-17'),
(1,3,5,'Food was delicious and delivered hot.','2025-02-07'),
(4,4,4,'Very satisfied with the quality and quantity.','2025-02-05'),
(30,30,5,'Packaging was neat and food quality was excellent.','2025-03-05'),
(29,29,5,'Very satisfied with the quality and quantity.','2025-03-02'),
(3,3,5,'Amazing experience, highly recommend this place.','2025-02-04'),
(16,16,3,'Decent food but could be better.','2025-02-19'),
(58,18,5,'Tasty food, exactly as pictured.','2025-03-27'),
(39,39,4,'Packaging was neat and food quality was excellent.','2025-03-12'),
(70,30,3,'Food was okay, nothing special.','2025-04-02'),
(64,24,3,'Average taste, delivery took a while.','2025-03-30'),
(40,40,4,'Tasty food, exactly as pictured.','2025-03-15'),
(7,7,5,'Packaging was neat and food quality was excellent.','2025-02-10'),
(15,15,1,'Quality has gone down recently.','2025-02-18'),
(44,4,3,'Taste was fine but packaging could improve.','2025-03-18'),
(76,36,4,'Very satisfied with the quality and quantity.','2025-04-06'),
(65,25,4,'Great taste, will order again.','2025-03-30'),
(49,9,4,'Fresh food and generous portions.','2025-03-24'),
(48,8,4,'Packaging was neat and food quality was excellent.','2025-03-23'),
(28,28,5,'Food was delicious and delivered hot.','2025-03-01'),
(42,2,2,'Not up to the mark, quite disappointed.','2025-03-17'),
(46,6,5,'Fresh food and generous portions.','2025-03-20'),
(59,19,5,'Very satisfied with the quality and quantity.','2025-03-29'),
(9,9,4,'Packaging was neat and food quality was excellent.','2025-02-10'),
(19,19,3,'Decent food but could be better.','2025-02-21'),
(60,20,3,'Average taste, delivery took a while.','2025-03-30'),
(74,34,5,'Packaging was neat and food quality was excellent.','2025-04-05'),
(18,18,4,'Amazing experience, highly recommend this place.','2025-02-21'),
(51,11,2,'Order was missing an item.','2025-03-24'),
(34,34,4,'Fresh food and generous portions.','2025-03-09'),
(71,31,4,'Loved the flavours, quick delivery too.','2025-04-03'),
(31,31,3,'Average taste, delivery took a while.','2025-03-04'),
(24,24,5,'Food was delicious and delivered hot.','2025-02-25'),
(52,12,3,'Taste was fine but packaging could improve.','2025-03-25'),
(50,10,5,'Very satisfied with the quality and quantity.','2025-03-25'),
(56,16,2,'Food arrived cold and late.','2025-03-26'),
(22,22,5,'Loved the flavours, quick delivery too.','2025-02-24'),
(67,27,4,'Very satisfied with the quality and quantity.','2025-04-02'),
(12,12,4,'Great taste, will order again.','2025-02-14'),
(66,26,3,'Average taste, delivery took a while.','2025-03-31'),
(36,36,2,'Order was missing an item.','2025-03-09'),
(43,3,3,'Taste was fine but packaging could improve.','2025-03-17');

#KPI's

SELECT SUM(TotalAmount) AS Total_Revenue
FROM Orders
WHERE OrderStatus = 'Delivered';

SELECT SUM(o.TotalAmount) AS UPI_Revenue
FROM Orders o
JOIN Payments p
ON o.OrderID = p.OrderID
WHERE o.OrderStatus = 'Delivered'
  AND p.PaymentMode = 'UPI';

SELECT COUNT(OrderID) AS Total_Orders
FROM Orders;


SELECT AVG(TotalAmount) AS Average_Order_Value
FROM Orders
WHERE OrderStatus = 'Delivered';


SELECT COUNT(CustomerID) AS Total_Customers
FROM Customers;


SELECT COUNT(RestaurantID) AS Total_Restaurants
FROM Restaurants;


SELECT AVG(Rating) AS Average_Restaurant_Rating
FROM Restaurants;


SELECT COUNT(PartnerID) AS Total_Delivery_Partners
FROM DeliveryPartners;

#Buisness Insights
SELECT
    cat.CategoryName,
    SUM(o.TotalAmount) AS Category_Revenue
FROM Orders o
JOIN Restaurants r ON o.RestaurantID = r.RestaurantID
JOIN Categories cat ON r.CategoryID = cat.CategoryID
WHERE o.OrderStatus = 'Delivered'
GROUP BY cat.CategoryName
ORDER BY Category_Revenue DESC;


SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS Order_Month,
    SUM(TotalAmount) AS Monthly_Revenue
FROM Orders
WHERE OrderStatus = 'Delivered'
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Order_Month ASC;


SELECT
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    COUNT(o.OrderID) AS Total_Orders_Placed
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY Customer_Name
ORDER BY Total_Orders_Placed DESC
LIMIT 10;


SELECT
    RestaurantName,
    Rating
FROM Restaurants
WHERE Rating > (SELECT AVG(Rating) FROM Restaurants)
ORDER BY Rating DESC;


SELECT
    r.RestaurantName,
    COUNT(o.OrderID) AS Delivered_Orders
FROM Orders o
JOIN Restaurants r ON o.RestaurantID = r.RestaurantID
WHERE o.OrderStatus = 'Delivered'
GROUP BY r.RestaurantName
HAVING COUNT(o.OrderID) > 3;


SELECT
    cat.CategoryName,
    r.RestaurantName,
    SUM(o.TotalAmount) AS Revenue,
    RANK() OVER (PARTITION BY cat.CategoryName ORDER BY SUM(o.TotalAmount) DESC) AS Category_Rank
FROM Orders o
JOIN Restaurants r ON o.RestaurantID = r.RestaurantID
JOIN Categories cat ON r.CategoryID = cat.CategoryID
WHERE o.OrderStatus = 'Delivered'
GROUP BY cat.CategoryName, r.RestaurantName;


SELECT
    CustomerID,
    SUM(TotalAmount) AS Total_Spend,
    DENSE_RANK() OVER (ORDER BY SUM(TotalAmount) DESC) AS Spend_Rank
FROM Orders
WHERE OrderStatus = 'Delivered'
GROUP BY CustomerID;


SELECT
    Order_Month,
    Monthly_Revenue,
    Monthly_Revenue - LAG(Monthly_Revenue) OVER (ORDER BY Order_Month) AS Revenue_Change_From_Prev_Month
FROM (
    SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Order_Month, SUM(TotalAmount) AS Monthly_Revenue
    FROM Orders
    WHERE OrderStatus = 'Delivered'
    GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
) AS MonthlySales;


SELECT
    CustomerID,
    OrderID,
    OrderDate,
    LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS Next_Order_Date
FROM Orders
WHERE OrderStatus = 'Delivered';


SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


CREATE OR REPLACE VIEW RestaurantPerformance AS
SELECT
    r.RestaurantID,
    r.RestaurantName,
    COUNT(o.OrderID) AS Total_Orders,
    SUM(o.TotalAmount) AS Total_Revenue,
    ROUND(AVG(rev.Rating), 2) AS Avg_Customer_Rating
FROM Restaurants r
LEFT JOIN Orders o ON r.RestaurantID = o.RestaurantID AND o.OrderStatus = 'Delivered'
LEFT JOIN Reviews rev ON r.RestaurantID = rev.RestaurantID
GROUP BY r.RestaurantID, r.RestaurantName;


SELECT *
FROM RestaurantPerformance
ORDER BY Total_Revenue DESC
LIMIT 10;


SELECT
    m.FoodName,
    SUM(od.Quantity) AS Total_Quantity_Sold
FROM OrderDetails od
JOIN MenuItems m ON od.MenuID = m.MenuID
GROUP BY m.FoodName
ORDER BY Total_Quantity_Sold DESC
LIMIT 3;


SELECT
    c.Area,
    COUNT(o.OrderID) AS Orders_From_Area
FROM Orders o
RIGHT JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.Area
ORDER BY Orders_From_Area DESC;


SELECT
    dp.PartnerName,
    dp.Rating,
    COUNT(o.OrderID) AS Deliveries_Completed
FROM DeliveryPartners dp
JOIN Orders o ON dp.PartnerID = o.PartnerID
WHERE o.OrderStatus = 'Delivered'
GROUP BY dp.PartnerName, dp.Rating
ORDER BY Deliveries_Completed ASC;
