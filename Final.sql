-- ============================================================
-- SECTION 1: DROP EXISTING TABLES & SEQUENCES
-- ============================================================

DROP TABLE IF EXISTS SUSTAINABILITY_REPORT;
DROP TABLE IF EXISTS ENERGY_USAGE;
DROP TABLE IF EXISTS PAYMENT;
DROP TABLE IF EXISTS TRIP;
DROP TABLE IF EXISTS BOOKING;
DROP TABLE IF EXISTS CAB;
DROP TABLE IF EXISTS DRIVER;
DROP TABLE IF EXISTS CUSTOMER;

DROP SEQUENCE IF EXISTS SEQ_CUSTOMER;
DROP SEQUENCE IF EXISTS SEQ_DRIVER;
DROP SEQUENCE IF EXISTS SEQ_CAB;
DROP SEQUENCE IF EXISTS SEQ_BOOKING;
DROP SEQUENCE IF EXISTS SEQ_TRIP;
DROP SEQUENCE IF EXISTS SEQ_PAYMENT;       
DROP SEQUENCE IF EXISTS SEQ_ENERGY;
DROP SEQUENCE IF EXISTS SEQ_REPORT;

-- ============================================================
-- SECTION 2: CREATE TABLES
-- ============================================================

CREATE TABLE CUSTOMER (
    customer_id       NUMBER        PRIMARY KEY,
    name              VARCHAR2(100) NOT NULL,
    phone             VARCHAR2(15)  NOT NULL UNIQUE,
    email             VARCHAR2(100) UNIQUE,
    registration_date DATE          NOT NULL
);

CREATE TABLE DRIVER (
    driver_id      NUMBER        PRIMARY KEY,
    name           VARCHAR2(100) NOT NULL,
    license_number VARCHAR2(50)  NOT NULL UNIQUE,
    phone          VARCHAR2(15)  NOT NULL UNIQUE,
    daily_cost     NUMBER(8,2)   NOT NULL,   
    cost_per_km    NUMBER(6,2)   NOT NULL    
);

CREATE TABLE CAB (
    cab_id              NUMBER       PRIMARY KEY,
    type                VARCHAR2(20) NOT NULL
                            CHECK (type IN ('Electric','Petrol','Diesel')),
    status              VARCHAR2(20) DEFAULT 'Available'
                            CHECK (status IN ('Available','Busy')),
    registration_number VARCHAR2(20) NOT NULL UNIQUE,
    fuel_rate_per_km    NUMBER(6,3)  NOT NULL
);

CREATE TABLE BOOKING (
    booking_id      NUMBER        PRIMARY KEY,
    customer_id     NUMBER        NOT NULL,
    cab_id          NUMBER        NOT NULL,
    driver_id       NUMBER        NOT NULL,
    booking_time    DATE          NOT NULL,
    pickup_location VARCHAR2(200) NOT NULL,
    drop_location   VARCHAR2(200) NOT NULL,
    booking_status  VARCHAR2(20)  DEFAULT 'Confirmed'
                        CHECK (booking_status IN ('Confirmed','Completed','Cancelled')),
    CONSTRAINT fk_bk_cust   FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id),
    CONSTRAINT fk_bk_cab    FOREIGN KEY (cab_id)      REFERENCES CAB(cab_id),
    CONSTRAINT fk_bk_driver FOREIGN KEY (driver_id)   REFERENCES DRIVER(driver_id)
);

CREATE TABLE TRIP (
    trip_id       NUMBER        PRIMARY KEY,
    booking_id    NUMBER        NOT NULL UNIQUE,
    start_time    DATE,
    end_time      DATE,
    distance      NUMBER(8,2),
    fare          NUMBER(10,2),
    driver_cost   NUMBER(10,2),
    fuel_cost     NUMBER(10,2),
    profit        NUMBER(10,2),
    trip_status   VARCHAR2(20)  DEFAULT 'Pending'
                      CHECK (trip_status IN ('Pending','Ongoing','Completed','Cancelled')),
    driver_rating NUMBER(2,1)   CHECK (driver_rating BETWEEN 1 AND 5),
    review_text   VARCHAR2(300),
    CONSTRAINT fk_trip_bk FOREIGN KEY (booking_id) REFERENCES BOOKING(booking_id)
);

CREATE TABLE PAYMENT (
    payment_id     NUMBER        PRIMARY KEY,
    trip_id        NUMBER        NOT NULL UNIQUE,
    amount         NUMBER(10,2)  NOT NULL,
    payment_method VARCHAR2(10)  NOT NULL
                       CHECK (payment_method IN ('Cash','Card','UPI')),
    payment_date   DATE          NOT NULL,
    CONSTRAINT fk_pay_trip FOREIGN KEY (trip_id) REFERENCES TRIP(trip_id)
);

CREATE TABLE ENERGY_USAGE (
    usage_id        NUMBER        PRIMARY KEY,
    trip_id         NUMBER        NOT NULL UNIQUE,
    energy_consumed NUMBER(10,3)  NOT NULL,
    recorded_at     DATE          NOT NULL,
    CONSTRAINT fk_en_trip FOREIGN KEY (trip_id) REFERENCES TRIP(trip_id)
);

CREATE TABLE SUSTAINABILITY_REPORT (
    report_id       NUMBER        PRIMARY KEY,
    cab_id          NUMBER        NOT NULL,
    total_energy    NUMBER(12,3),
    carbon_emission NUMBER(12,3),
    report_date     DATE          NOT NULL,
    CONSTRAINT fk_rep_cab FOREIGN KEY (cab_id) REFERENCES CAB(cab_id)
);


-- ============================================================
-- SECTION 3: SEQUENCES  
-- ============================================================

CREATE SEQUENCE seq_customer START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_driver   START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_cab      START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_booking  START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_trip     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_payment  START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_energy   START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_report   START WITH 1 INCREMENT BY 1 NOCACHE;


-- ============================================================
-- SECTION 4: MASTER DATA
-- ============================================================

BEGIN
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Paras Singla',    '9876500001','paras@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Gurjeevan Singh', '9876500002','gurjeevan@mail.com',  SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sneha Sharma',    '9876500003','sneha@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rahul Mehta',     '9876500004','rahul@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Priya Kapoor',    '9876500005','priya@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Amit Sharma',     '9876500006','amit@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ritu Verma',      '9876500007','ritu@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Vikas Gupta',     '9876500008','vikas@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Kavya Nair',      '9876500009','kavya@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Deepak Joshi',    '9876500010','deepak@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ananya Bose',     '9876500011','ananya@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sunil Reddy',     '9876500012','sunil@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Meera Singh',     '9876500013','meera@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Aryan Tiwari',    '9876500014','aryan@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Divya Pillai',    '9876500015','divya@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rohan Das',       '9876500016','rohan@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pooja Mishra',    '9876500017','pooja@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Karan Malhotra',  '9876500018','karan@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Simran Kaur',     '9876500019','simran@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Nikhil Pandey',   '9876500020','nikhil@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sonal Bhatt',     '9876500021','sonal@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rajesh Kumar',    '9876500022','rajesh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Anjali Dubey',    '9876500023','anjali@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Tushar Saxena',   '9876500024','tushar@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Nisha Yadav',     '9876500025','nisha@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Harpreet Sandhu', '9876500026','harpreet@mail.com',   SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Gaurav Gupta',    '9876500027','gaurav@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Komal Agarwal',   '9876500028','komal@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Manish Chandra',  '9876500029','manish@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Taruna Sethi',    '9876500030','taruna@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Vikram Luthra',   '9876500031','vikram@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pallavi Menon',   '9876500032','pallavi@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Siddharth Roy',   '9876500033','siddharth@mail.com',  SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ritika Ghosh',    '9876500034','ritika@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Aakash Bansal',   '9876500035','aakash@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sheetal Jain',    '9876500036','sheetal@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pankaj Trivedi',  '9876500037','pankaj@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Yogita Dixit',    '9876500038','yogita@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Naveen Bajaj',    '9876500039','naveen@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Preeti Rawat',    '9876500040','preeti@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sandeep Gill',    '9876500041','sandeep@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Manju Thakur',    '9876500042','manju@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Abhishek Rana',   '9876500043','abhishek@mail.com',   SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Lata Sinha',      '9876500044','lata@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Hemant Bisht',    '9876500045','hemant@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Chandni Arora',   '9876500046','chandni@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Suresh Walia',    '9876500047','sureshw@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Bharti Chopra',   '9876500048','bharti@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Dinesh Rana',     '9876500049','dinesh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Vandana Sood',    '9876500050','vandana@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Mohit Bhardwaj',  '9876500051','mohit@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rekha Sharma',    '9876500052','rekha@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sachin Tyagi',    '9876500053','sachin@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Swati Nagpal',    '9876500054','swati@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Vijay Tandon',    '9876500055','vijay@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Priyanka Anand',  '9876500056','priyanka@mail.com',   SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Anil Khanna',     '9876500057','anil@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Deepika Batra',   '9876500058','deepika@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Jatin Mahajan',   '9876500059','jatin@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sunita Garg',     '9876500060','sunita@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Lokesh Dua',      '9876500061','lokesh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Tanvi Bajwa',     '9876500062','tanvi@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Gurpreet Mann',   '9876500063','gurpreet@mail.com',   SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Isha Vashisht',   '9876500064','isha@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rakesh Oberoi',   '9876500065','rakesh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Neha Goel',       '9876500066','neha@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sumit Dhawan',    '9876500067','sumit@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Kavita Chawla',   '9876500068','kavita@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rajan Setia',     '9876500069','rajan@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Shalini Mehra',   '9876500070','shalini@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Nitin Ahuja',     '9876500071','nitin@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Monika Grover',   '9876500072','monika@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ashok Bhandari',  '9876500073','ashok@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sundeep Hora',    '9876500074','sundeep@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pooja Kohli',     '9876500075','poojakohli@mail.com', SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rajeev Nanda',    '9876500076','rajeev@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ankita Suri',     '9876500077','ankita@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Hardik Puri',     '9876500078','hardik@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sonam Lal',       '9876500079','sonam@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Prabhat Koli',    '9876500080','prabhat@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Geeta Mathur',    '9876500081','geeta@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Alok Vohra',      '9876500082','alok@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Trisha Dewan',    '9876500083','trisha@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Chirag Mittal',   '9876500084','chirag@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Raveena Sodhi',   '9876500085','raveena@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ankit Saini',     '9876500086','ankit@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Bhavna Sisodia',  '9876500087','bhavna@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Lalit Chauhan',   '9876500088','lalit@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Nidhi Bakshi',    '9876500089','nidhi@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Varun Sehgal',    '9876500090','varun@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sunaina Khurana', '9876500091','sunaina@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pawan Bhatt',     '9876500092','pawan@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Renu Kapila',     '9876500093','renu@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Shubham Negi',    '9876500094','shubham@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Aarti Madan',     '9876500095','aarti@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Yash Jolly',      '9876500096','yash@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Tanu Rastogi',    '9876500097','tanu@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Harsh Khosla',    '9876500098','harsh@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pinki Sabharwal', '9876500099','pinki@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Dev Manchanda',   '9876500100','dev@mail.com',        SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Gurdeep Walia',   '9876500101','gurdeep@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ramona Sethi',    '9876500102','ramona@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Jasdeep Gill',    '9876500103','jasdeep@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Bindu Arora',     '9876500104','bindu@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Tarun Bajaj',     '9876500105','tarunb@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ishaan Rao',      '9876500106','ishaan@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Charu Malhotra',  '9876500107','charu@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Vivek Batra',     '9876500108','vivek@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Usha Pandey',     '9876500109','usha@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Arpit Jain',      '9876500110','arpit@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Dipali Negi',     '9876500111','dipali@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sanjeev Khanna',  '9876500112','sanjeev@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Harsha Pillai',   '9876500113','harsha@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Dhruv Chauhan',   '9876500114','dhruv@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Kajal Tiwari',    '9876500115','kajal@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Mukesh Sharma',   '9876500116','mukesh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Garima Yadav',    '9876500117','garima@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ravinder Hora',   '9876500118','ravinder@mail.com',   SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Jasmine Kaur',    '9876500119','jasmine@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Naresh Goyal',    '9876500120','naresh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sweta Mishra',    '9876500121','sweta@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rishi Saxena',    '9876500122','rishi@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pooja Dewan',     '9876500123','poojad@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Mohit Garg',      '9876500124','mohitg@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Suman Vohra',     '9876500125','suman@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Arjun Khatri',    '9876500126','arjunk@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Leena Bhatt',     '9876500127','leena@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Pranav Goel',     '9876500128','pranav@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Rina Tandon',     '9876500129','rina@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Yuvraj Sodhi',    '9876500130','yuvraj@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Nitu Saini',      '9876500131','nitu@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sandeep Lal',     '9876500132','sandeeplal@mail.com', SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Roshni Koli',     '9876500133','roshni@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Prem Mathur',     '9876500134','prem@mail.com',       SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Seema Das',       '9876500135','seema@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Kapil Mittal',    '9876500136','kapil@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Suneel Reddy',    '9876500137','suneel@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Divya Bajwa',     '9876500138','divyab@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Harsimran Brar',  '9876500139','harsimran@mail.com',  SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Tejas Verma',     '9876500140','tejas@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Asmita Chopra',   '9876500141','asmita@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Kartik Sood',     '9876500142','kartik@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Meghna Bisht',    '9876500143','meghna@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Suraj Narang',    '9876500144','suraj@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Ritesh Dhawan',   '9876500145','ritesh@mail.com',     SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Aanchal Vij',     '9876500146','aanchal@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Gaurav Madan',    '9876500147','gauravmadan@mail.com',SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Bhavesh Jolly',   '9876500148','bhavesh@mail.com',    SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Sapna Rastogi',   '9876500149','sapna@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));
    INSERT INTO CUSTOMER VALUES (seq_customer.NEXTVAL,'Kunal Khosla',    '9876500150','kunal@mail.com',      SYSDATE - TRUNC(DBMS_RANDOM.VALUE(100,730)));

    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Arjun Verma',     'PB-DL-001','9988000001',  300, 6.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Ravi Kumar',      'PB-DL-002','9988000002',  250, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Suresh Patel',    'PB-DL-003','9988000003',  200, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Manpreet Singh',  'PB-DL-004','9988000004',  350, 7.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Gurmail Dhillon', 'PB-DL-005','9988000005',  400, 7.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Balwinder Rana',  'PB-DL-006','9988000006',  250, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Hardeep Gill',    'PB-DL-007','9988000007',  300, 6.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Satnam Sidhu',    'PB-DL-008','9988000008',  200, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Kulwant Brar',    'PB-DL-009','9988000009',  150, 5.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Jaswant Cheema',  'PB-DL-010','9988000010',  450, 7.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Paramjit Saini',  'PB-DL-011','9988000011',  300, 6.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Daljit Sandhu',   'PB-DL-012','9988000012',  250, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Amarjit Bajwa',   'PB-DL-013','9988000013',  200, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Pritam Kang',     'PB-DL-014','9988000014',  350, 7.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Lakhwinder Mann', 'PB-DL-015','9988000015',  400, 7.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Rajinder Atwal',  'PB-DL-016','9988000016',  250, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Surjit Sohal',    'PB-DL-017','9988000017',  300, 6.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Bikramjit Sekhon','PB-DL-018','9988000018',  500, 8.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Nachhatar Dhami', 'PB-DL-019','9988000019',  200, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Charanjit Grewal','PB-DL-020','9988000020',  150, 5.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Avtar Bhullar',   'PB-DL-021','9988000021',  300, 6.50);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Gurbachan Hayer', 'PB-DL-022','9988000022',  250, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Resham Gakhal',   'PB-DL-023','9988000023',  200, 6.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Inderjit Chahal', 'PB-DL-024','9988000024',  350, 7.00);
    INSERT INTO DRIVER VALUES (seq_driver.NEXTVAL,'Nirmal Mavi',     'PB-DL-025','9988000025',  200, 5.00);

    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-001',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-002',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-003',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-004',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-005',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-006',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-007',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-008',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-009',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-010',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-011',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-012',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-013',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-014',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Electric','Available','PB-EV-015',0.20);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-001',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-002',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-003',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-004',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-005',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-006',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-007',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-008',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-009',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-010',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-011',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-012',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Petrol',  'Available','PB-PT-013',0.08);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-001',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-002',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-003',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-004',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-005',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-006',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-007',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-008',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-009',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-010',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-011',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-012',0.07);
    INSERT INTO CAB VALUES (seq_cab.NEXTVAL,'Diesel',  'Available','PB-DS-013',0.07);
    COMMIT;
END;
/


-- ============================================================
-- SECTION 5: PL/SQL FUNCTIONS
-- ============================================================

CREATE OR REPLACE FUNCTION calculate_fare (
    p_distance IN NUMBER,
    p_type     IN VARCHAR2
) RETURN NUMBER IS
    v_rate   NUMBER;
    v_calc   NUMBER;
BEGIN
    IF    UPPER(p_type) = 'ELECTRIC' THEN v_rate := 10;
    ELSIF UPPER(p_type) = 'PETROL'   THEN v_rate := 20;
    ELSE                                  v_rate := 18;  -- Diesel
    END IF;
    v_calc := ROUND(p_distance * v_rate, 2);

    RETURN GREATEST(v_calc, 150);
END calculate_fare;
/


CREATE OR REPLACE FUNCTION calculate_fuel_cost (
    p_distance  IN NUMBER,
    p_fuel_rate IN NUMBER,
    p_type      IN VARCHAR2
) RETURN NUMBER IS
    v_price NUMBER;
BEGIN
    IF    UPPER(p_type) = 'ELECTRIC' THEN v_price := 8;
    ELSIF UPPER(p_type) = 'PETROL'   THEN v_price := 94;
    ELSE                                   v_price := 82;  -- Diesel
    END IF;
    RETURN ROUND(p_distance * p_fuel_rate * v_price, 2);
END calculate_fuel_cost;
/


CREATE OR REPLACE FUNCTION calculate_driver_cost (
    p_distance    IN NUMBER,
    p_cost_per_km IN NUMBER
) RETURN NUMBER IS
BEGIN
    RETURN ROUND(p_distance * p_cost_per_km, 2);
END calculate_driver_cost;
/


CREATE OR REPLACE FUNCTION calculate_profit (
    p_distance     IN NUMBER,
    p_type         IN VARCHAR2,
    p_fuel_rate    IN NUMBER,
    p_cost_per_km  IN NUMBER
) RETURN NUMBER IS
    v_fare         NUMBER;
    v_fuel_cost    NUMBER;
    v_driver_cost  NUMBER;
    v_profit       NUMBER;
BEGIN
    v_fare := calculate_fare(p_distance, p_type);
    v_fuel_cost := calculate_fuel_cost(p_distance, p_fuel_rate, p_type);
    v_driver_cost := calculate_driver_cost( p_distance, p_cost_per_km);
    v_profit := v_fare - v_driver_cost - v_fuel_cost;

    RETURN ROUND(v_profit, 2);
END calculate_profit;
/


CREATE OR REPLACE FUNCTION calculate_carbon (
    p_energy IN NUMBER,
    p_type   IN VARCHAR2
) RETURN NUMBER IS
    v_factor NUMBER;
BEGIN
    IF    UPPER(p_type) = 'ELECTRIC' THEN v_factor := 0;
    ELSIF UPPER(p_type) = 'PETROL'   THEN v_factor := 2.31;
    ELSE                                   v_factor := 2.68;
    END IF;
    RETURN ROUND(p_energy * v_factor, 3);
END calculate_carbon;
/

-- ============================================================
-- SECTION 6: INSERT BOOKINGS, TRIPS, PAYMENTS, ENERGY
-- ============================================================

BEGIN
    INSERT INTO BOOKING VALUES (1,7,1,1, SYSDATE-90,'Patiala Bus Stand','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (1,1, SYSDATE-90+(7/24),SYSDATE-90+(7/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (1,1, calculate_fare(18, 'Electric'),'UPI',SYSDATE-90);
    INSERT INTO ENERGY_USAGE VALUES (1,1, ROUND(18 * 0.2, 3),SYSDATE-90);

    INSERT INTO BOOKING VALUES (2,12,16,5, SYSDATE-90,'Civil Lines','Rajbagh Colony','Completed');
    INSERT INTO TRIP VALUES (2,2, SYSDATE-90+(9/24),SYSDATE-90+(9/24)+(25/(40*24)), 25,calculate_fare(25, 'Petrol'),calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(25, 0.08, 'Petrol'),(calculate_fare(25, 'Petrol') - calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(25, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (2,2, calculate_fare(25, 'Petrol'),'Cash',SYSDATE-90);
    INSERT INTO ENERGY_USAGE VALUES (2,2, ROUND(25 * 0.08, 3),SYSDATE-90);

    INSERT INTO BOOKING VALUES (3,23,29,10, SYSDATE-90,'Model Town','Baradari Gardens','Completed');
    INSERT INTO TRIP VALUES (3,3, SYSDATE-90+(11/24),SYSDATE-90+(11/24)+(32/(40*24)), 32,calculate_fare(32, 'Diesel'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(32, 0.07, 'Diesel'),(calculate_fare(32, 'Diesel') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(32, 0.07, 'Diesel')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (3,3, calculate_fare(32, 'Diesel'),'Card',SYSDATE-90);
    INSERT INTO ENERGY_USAGE VALUES (3,3, ROUND(32 * 0.07, 3),SYSDATE-90);

    INSERT INTO BOOKING VALUES (4,45,2,2, SYSDATE-88,'Leela Bhawan Chowk','ISBT Patiala','Completed');
    INSERT INTO TRIP VALUES (4,4, SYSDATE-88+(8/24),SYSDATE-88+(8/24)+(15/(40*24)), 15,calculate_fare(15, 'Electric'),calculate_driver_cost(15, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(15, 0.2, 'Electric'),(calculate_fare(15, 'Electric') - calculate_driver_cost(15, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(15, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (4,4, calculate_fare(15, 'Electric'),'UPI',SYSDATE-88);
    INSERT INTO ENERGY_USAGE VALUES (4,4, ROUND(15 * 0.2, 3),SYSDATE-88);

    INSERT INTO BOOKING VALUES (5,3,17,6, SYSDATE-88,'NIT Patiala Gate','Sector 9 Patiala','Completed');
    INSERT INTO TRIP VALUES (5,5, SYSDATE-88+(10/24),SYSDATE-88+(10/24)+(40/(40*24)), 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(40, 0.08, 'Petrol'),(calculate_fare(40, 'Petrol') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(40, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (5,5, calculate_fare(40, 'Petrol'),'UPI',SYSDATE-88);
    INSERT INTO ENERGY_USAGE VALUES (5,5, ROUND(40 * 0.08, 3),SYSDATE-88);

    INSERT INTO BOOKING VALUES (6,67,3,3, SYSDATE-86,'Chandigarh ISBT 17','Mohali Phase 5','Cancelled');
    INSERT INTO BOOKING VALUES (7,19,30,11, SYSDATE-86,'Zirakpur Highway','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (7,7, SYSDATE-86+(8/24),SYSDATE-86+(8/24)+(55/(40*24)), 55,calculate_fare(55, 'Diesel'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(55, 0.07, 'Diesel'),(calculate_fare(55, 'Diesel') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(55, 0.07, 'Diesel')),'Completed',4,'Cab was clean, AC was working well.');
    INSERT INTO PAYMENT VALUES (7,7, calculate_fare(55, 'Diesel'),'Cash',SYSDATE-86);
    INSERT INTO ENERGY_USAGE VALUES (7,7, ROUND(55 * 0.07, 3),SYSDATE-86);

    INSERT INTO BOOKING VALUES (8,88,4,4, SYSDATE-85,'Amritsar Railway Station','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (8,8, SYSDATE-85+(7/24),SYSDATE-85+(7/24)+(60/(40*24)), 60,calculate_fare(60, 'Electric'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(60, 0.2, 'Electric'),(calculate_fare(60, 'Electric') - calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(60, 0.2, 'Electric')),'Completed',5,'Will definitely book again with this driver.');
    INSERT INTO PAYMENT VALUES (8,8, calculate_fare(60, 'Electric'),'Card',SYSDATE-85);
    INSERT INTO ENERGY_USAGE VALUES (8,8, ROUND(60 * 0.2, 3),SYSDATE-85);

    INSERT INTO BOOKING VALUES (9,55,18,7, SYSDATE-85,'Fatehgarh Sahib','Rupnagar Bus Stand','Completed');
    INSERT INTO TRIP VALUES (9,9, SYSDATE-85+(11/24),SYSDATE-85+(11/24)+(22/(40*24)), 22,calculate_fare(22, 'Petrol'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(22, 0.08, 'Petrol'),(calculate_fare(22, 'Petrol') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(22, 0.08, 'Petrol')),'Completed',3,'Late pickup but good ride overall.');
    INSERT INTO PAYMENT VALUES (9,9, calculate_fare(22, 'Petrol'),'UPI',SYSDATE-85);
    INSERT INTO ENERGY_USAGE VALUES (9,9, ROUND(22 * 0.08, 3),SYSDATE-85);

    INSERT INTO BOOKING VALUES (10,101,31,12, SYSDATE-84,'Ropar City Centre','Rajpura Railway Station','Completed');
    INSERT INTO TRIP VALUES (10,10, SYSDATE-84+(9/24),SYSDATE-84+(9/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (10,10, calculate_fare(28, 'Diesel'),'UPI',SYSDATE-84);
    INSERT INTO ENERGY_USAGE VALUES (10,10, ROUND(28 * 0.07, 3),SYSDATE-84);

    INSERT INTO BOOKING VALUES (11,130,6,13, SYSDATE-83,'Patiala Bus Stand','Civil Lines','Completed');
    INSERT INTO TRIP VALUES (11,11, SYSDATE-83+(8/24),SYSDATE-83+(8/24)+(12/(40*24)), 12,calculate_fare(12, 'Electric'),calculate_driver_cost(12, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(12, 0.2, 'Electric'),(calculate_fare(12, 'Electric') - calculate_driver_cost(12, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(12, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (11,11, calculate_fare(12, 'Electric'),'UPI',SYSDATE-83);
    INSERT INTO ENERGY_USAGE VALUES (11,11, ROUND(12 * 0.2, 3),SYSDATE-83);

    INSERT INTO BOOKING VALUES (12,78,19,14, SYSDATE-83,'Model Town','NIT Patiala Gate','Completed');
    INSERT INTO TRIP VALUES (12,12, SYSDATE-83+(11/24),SYSDATE-83+(11/24)+(48/(40*24)), 48,calculate_fare(48, 'Petrol'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(48, 0.08, 'Petrol'),(calculate_fare(48, 'Petrol') - calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(48, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (12,12, calculate_fare(48, 'Petrol'),'Cash',SYSDATE-83);
    INSERT INTO ENERGY_USAGE VALUES (12,12, ROUND(48 * 0.08, 3),SYSDATE-83);

    INSERT INTO BOOKING VALUES (13,42,32,15, SYSDATE-82,'Rajbagh Colony','Sector 9 Patiala','Completed');
    INSERT INTO TRIP VALUES (13,13, SYSDATE-82+(7/24),SYSDATE-82+(7/24)+(10/(40*24)), 10,calculate_fare(10, 'Diesel'),calculate_driver_cost(10, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(10, 0.07, 'Diesel'),(calculate_fare(10, 'Diesel') - calculate_driver_cost(10, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(10, 0.07, 'Diesel')),'Completed',2,'Driver took wrong route initially.');
    INSERT INTO PAYMENT VALUES (13,13, calculate_fare(10, 'Diesel'),'Card',SYSDATE-82);
    INSERT INTO ENERGY_USAGE VALUES (13,13, ROUND(10 * 0.07, 3),SYSDATE-82);

    INSERT INTO BOOKING VALUES (14,5,7,16, SYSDATE-80,'Leela Bhawan Chowk','ISBT Patiala','Completed');
    INSERT INTO TRIP VALUES (14,14, SYSDATE-80+(9/24),SYSDATE-80+(9/24)+(20/(40*24)), 20,calculate_fare(20, 'Electric'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(20, 0.2, 'Electric'),(calculate_fare(20, 'Electric') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(20, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (14,14, calculate_fare(20, 'Electric'),'UPI',SYSDATE-80);
    INSERT INTO ENERGY_USAGE VALUES (14,14, ROUND(20 * 0.2, 3),SYSDATE-80);

    INSERT INTO BOOKING VALUES (15,99,21,17, SYSDATE-80,'Chandigarh ISBT 17','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (15,15, SYSDATE-80+(13/24),SYSDATE-80+(13/24)+(35/(40*24)), 35,calculate_fare(35, 'Petrol'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(35, 0.08, 'Petrol'),(calculate_fare(35, 'Petrol') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(35, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (15,15, calculate_fare(35, 'Petrol'),'UPI',SYSDATE-80);
    INSERT INTO ENERGY_USAGE VALUES (15,15, ROUND(35 * 0.08, 3),SYSDATE-80);

    INSERT INTO BOOKING VALUES (16,14,34,18, SYSDATE-78,'Fatehgarh Sahib','Rupnagar Bus Stand','Cancelled');
    INSERT INTO BOOKING VALUES (17,63,8,19, SYSDATE-78,'Patiala Bus Stand','Zirakpur Highway','Completed');
    INSERT INTO TRIP VALUES (17,17, SYSDATE-78+(8/24),SYSDATE-78+(8/24)+(52/(40*24)), 52,calculate_fare(52, 'Electric'),calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(52, 0.2, 'Electric'),(calculate_fare(52, 'Electric') - calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(52, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (17,17, calculate_fare(52, 'Electric'),'UPI',SYSDATE-78);
    INSERT INTO ENERGY_USAGE VALUES (17,17, ROUND(52 * 0.2, 3),SYSDATE-78);

    INSERT INTO BOOKING VALUES (18,110,22,20, SYSDATE-75,'Amritsar Railway Station','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (18,18, SYSDATE-75+(9/24),SYSDATE-75+(9/24)+(45/(40*24)), 45,calculate_fare(45, 'Petrol'),calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(45, 0.08, 'Petrol'),(calculate_fare(45, 'Petrol') - calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(45, 0.08, 'Petrol')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (18,18, calculate_fare(45, 'Petrol'),'Cash',SYSDATE-75);
    INSERT INTO ENERGY_USAGE VALUES (18,18, ROUND(45 * 0.08, 3),SYSDATE-75);

    INSERT INTO BOOKING VALUES (19,38,35,21, SYSDATE-75,'Civil Lines','Rajbagh Colony','Completed');
    INSERT INTO TRIP VALUES (19,19, SYSDATE-75+(12/24),SYSDATE-75+(12/24)+(17/(40*24)), 17,calculate_fare(17, 'Diesel'),calculate_driver_cost(17, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(17, 0.07, 'Diesel'),(calculate_fare(17, 'Diesel') - calculate_driver_cost(17, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(17, 0.07, 'Diesel')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (19,19, calculate_fare(17, 'Diesel'),'Card',SYSDATE-75);
    INSERT INTO ENERGY_USAGE VALUES (19,19, ROUND(17 * 0.07, 3),SYSDATE-75);

    INSERT INTO BOOKING VALUES (20,72,9,22, SYSDATE-73,'Model Town','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (20,20, SYSDATE-73+(8/24),SYSDATE-73+(8/24)+(58/(40*24)), 58,calculate_fare(58, 'Electric'),calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(58, 0.2, 'Electric'),(calculate_fare(58, 'Electric') - calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(58, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (20,20, calculate_fare(58, 'Electric'),'UPI',SYSDATE-73);
    INSERT INTO ENERGY_USAGE VALUES (20,20, ROUND(58 * 0.2, 3),SYSDATE-73);

    INSERT INTO BOOKING VALUES (21,89,36,24, SYSDATE-72,'Sirhind Fort Road','Fatehgarh Sahib','Cancelled');
    INSERT INTO BOOKING VALUES (22,120,10,25, SYSDATE-70,'NIT Patiala Gate','Rajpura Railway Station','Completed');
    INSERT INTO TRIP VALUES (22,22, SYSDATE-70+(9/24),SYSDATE-70+(9/24)+(30/(40*24)), 30,calculate_fare(30, 'Electric'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(30, 0.2, 'Electric'),(calculate_fare(30, 'Electric') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)) - calculate_fuel_cost(30, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (22,22, calculate_fare(30, 'Electric'),'UPI',SYSDATE-70);
    INSERT INTO ENERGY_USAGE VALUES (22,22, ROUND(30 * 0.2, 3),SYSDATE-70);

    INSERT INTO BOOKING VALUES (23,2,24,1, SYSDATE-70,'Chandigarh ISBT 17','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (23,23, SYSDATE-70+(12/24),SYSDATE-70+(12/24)+(42/(40*24)), 42,calculate_fare(42, 'Petrol'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(42, 0.08, 'Petrol'),(calculate_fare(42, 'Petrol') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(42, 0.08, 'Petrol')),'Completed',3,'Late pickup but good ride overall.');
    INSERT INTO PAYMENT VALUES (23,23, calculate_fare(42, 'Petrol'),'Cash',SYSDATE-70);
    INSERT INTO ENERGY_USAGE VALUES (23,23, ROUND(42 * 0.08, 3),SYSDATE-70);

    INSERT INTO BOOKING VALUES (24,33,37,2, SYSDATE-68,'Patiala Bus Stand','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (24,24, SYSDATE-68+(8/24),SYSDATE-68+(8/24)+(65/(40*24)), 65,calculate_fare(65, 'Diesel'),calculate_driver_cost(65, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(65, 0.07, 'Diesel'),(calculate_fare(65, 'Diesel') - calculate_driver_cost(65, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(65, 0.07, 'Diesel')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (24,24, calculate_fare(65, 'Diesel'),'Card',SYSDATE-68);
    INSERT INTO ENERGY_USAGE VALUES (24,24, ROUND(65 * 0.07, 3),SYSDATE-68);

    INSERT INTO BOOKING VALUES (25,148,11,3, SYSDATE-65,'Civil Lines','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (25,25, SYSDATE-65+(7/24),SYSDATE-65+(7/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (25,25, calculate_fare(22, 'Electric'),'UPI',SYSDATE-65);
    INSERT INTO ENERGY_USAGE VALUES (25,25, ROUND(22 * 0.2, 3),SYSDATE-65);

    INSERT INTO BOOKING VALUES (26,76,25,4, SYSDATE-65,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (26,26, SYSDATE-65+(11/24),SYSDATE-65+(11/24)+(50/(40*24)), 50,calculate_fare(50, 'Petrol'),calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(50, 0.08, 'Petrol'),(calculate_fare(50, 'Petrol') - calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(50, 0.08, 'Petrol')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (26,26, calculate_fare(50, 'Petrol'),'UPI',SYSDATE-65);
    INSERT INTO ENERGY_USAGE VALUES (26,26, ROUND(50 * 0.08, 3),SYSDATE-65);

    INSERT INTO BOOKING VALUES (27,50,39,5, SYSDATE-62,'Sector 9 Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (27,27, SYSDATE-62+(9/24),SYSDATE-62+(9/24)+(20/(40*24)), 20,calculate_fare(20, 'Diesel'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(20, 0.07, 'Diesel'),(calculate_fare(20, 'Diesel') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(20, 0.07, 'Diesel')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (27,27, calculate_fare(20, 'Diesel'),'Cash',SYSDATE-62);
    INSERT INTO ENERGY_USAGE VALUES (27,27, ROUND(20 * 0.07, 3),SYSDATE-62);

    INSERT INTO BOOKING VALUES (28,7,13,6, SYSDATE-60,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (28,28, SYSDATE-60+(8/24),SYSDATE-60+(8/24)+(44/(40*24)), 44,calculate_fare(44, 'Electric'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(44, 0.2, 'Electric'),(calculate_fare(44, 'Electric') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(44, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (28,28, calculate_fare(44, 'Electric'),'UPI',SYSDATE-60);
    INSERT INTO ENERGY_USAGE VALUES (28,28, ROUND(44 * 0.2, 3),SYSDATE-60);

    INSERT INTO BOOKING VALUES (29,88,26,7, SYSDATE-60,'NIT Patiala Gate','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (29,29, SYSDATE-60+(11/24),SYSDATE-60+(11/24)+(38/(40*24)), 38,calculate_fare(38, 'Petrol'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(38, 0.08, 'Petrol'),(calculate_fare(38, 'Petrol') - calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(38, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (29,29, calculate_fare(38, 'Petrol'),'Card',SYSDATE-60);
    INSERT INTO ENERGY_USAGE VALUES (29,29, ROUND(38 * 0.08, 3),SYSDATE-60);

    INSERT INTO BOOKING VALUES (30,96,40,14, SYSDATE-59,'Patiala Bus Stand','NIT Patiala Gate','Cancelled');
    INSERT INTO BOOKING VALUES (31,15,14,8, SYSDATE-58,'Patiala Bus Stand','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (31,31, SYSDATE-58+(8/24),SYSDATE-58+(8/24)+(16/(40*24)), 16,calculate_fare(16, 'Electric'),calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(16, 0.2, 'Electric'),(calculate_fare(16, 'Electric') - calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(16, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (31,31, calculate_fare(16, 'Electric'),'UPI',SYSDATE-58);
    INSERT INTO ENERGY_USAGE VALUES (31,31, ROUND(16 * 0.2, 3),SYSDATE-58);

    INSERT INTO BOOKING VALUES (32,27,27,9, SYSDATE-58,'Civil Lines','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (32,32, SYSDATE-58+(10/24),SYSDATE-58+(10/24)+(36/(40*24)), 36,calculate_fare(36, 'Petrol'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(36, 0.08, 'Petrol'),(calculate_fare(36, 'Petrol') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(36, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (32,32, calculate_fare(36, 'Petrol'),'Cash',SYSDATE-58);
    INSERT INTO ENERGY_USAGE VALUES (32,32, ROUND(36 * 0.08, 3),SYSDATE-58);

    INSERT INTO BOOKING VALUES (33,40,40,10, SYSDATE-58,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (33,33, SYSDATE-58+(14/24),SYSDATE-58+(14/24)+(55/(40*24)), 55,calculate_fare(55, 'Diesel'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(55, 0.07, 'Diesel'),(calculate_fare(55, 'Diesel') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(55, 0.07, 'Diesel')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (33,33, calculate_fare(55, 'Diesel'),'Card',SYSDATE-58);
    INSERT INTO ENERGY_USAGE VALUES (33,33, ROUND(55 * 0.07, 3),SYSDATE-58);

    INSERT INTO BOOKING VALUES (34,1,15,11, SYSDATE-56,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (34,34, SYSDATE-56+(9/24),SYSDATE-56+(9/24)+(40/(40*24)), 40,calculate_fare(40, 'Electric'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(40, 0.2, 'Electric'),(calculate_fare(40, 'Electric') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(40, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (34,34, calculate_fare(40, 'Electric'),'UPI',SYSDATE-56);
    INSERT INTO ENERGY_USAGE VALUES (34,34, ROUND(40 * 0.2, 3),SYSDATE-56);

    INSERT INTO BOOKING VALUES (35,52,29,12, SYSDATE-56,'Model Town','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (35,35, SYSDATE-56+(11/24),SYSDATE-56+(11/24)+(29/(40*24)), 29,calculate_fare(29, 'Diesel'),calculate_driver_cost(29, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(29, 0.07, 'Diesel'),(calculate_fare(29, 'Diesel') - calculate_driver_cost(29, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(29, 0.07, 'Diesel')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (35,35, calculate_fare(29, 'Diesel'),'UPI',SYSDATE-56);
    INSERT INTO ENERGY_USAGE VALUES (35,35, ROUND(29 * 0.07, 3),SYSDATE-56);

    INSERT INTO BOOKING VALUES (36,83,16,13, SYSDATE-55,'Zirakpur Highway','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (36,36, SYSDATE-55+(8/24),SYSDATE-55+(8/24)+(33/(40*24)), 33,calculate_fare(33, 'Petrol'),calculate_driver_cost(33, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(33, 0.08, 'Petrol'),(calculate_fare(33, 'Petrol') - calculate_driver_cost(33, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(33, 0.08, 'Petrol')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (36,36, calculate_fare(33, 'Petrol'),'Cash',SYSDATE-55);
    INSERT INTO ENERGY_USAGE VALUES (36,36, ROUND(33 * 0.08, 3),SYSDATE-55);

    INSERT INTO BOOKING VALUES (37,96,36,14, SYSDATE-55,'Patiala Bus Stand','NIT Patiala Gate','Cancelled');
    INSERT INTO BOOKING VALUES (38,114,1,15, SYSDATE-55,'Amritsar Railway Station','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (38,38, SYSDATE-55+(12/24),SYSDATE-55+(12/24)+(50/(40*24)), 50,calculate_fare(50, 'Electric'),calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(50, 0.2, 'Electric'),(calculate_fare(50, 'Electric') - calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(50, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (38,38, calculate_fare(50, 'Electric'),'Card',SYSDATE-55);
    INSERT INTO ENERGY_USAGE VALUES (38,38, ROUND(50 * 0.2, 3),SYSDATE-55);

    INSERT INTO BOOKING VALUES (39,7,17,16, SYSDATE-53,'Patiala Bus Stand','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (39,39, SYSDATE-53+(9/24),SYSDATE-53+(9/24)+(18/(40*24)), 18,calculate_fare(18, 'Petrol'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(18, 0.08, 'Petrol'),(calculate_fare(18, 'Petrol') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(18, 0.08, 'Petrol')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (39,39, calculate_fare(18, 'Petrol'),'UPI',SYSDATE-53);
    INSERT INTO ENERGY_USAGE VALUES (39,39, ROUND(18 * 0.08, 3),SYSDATE-53);

    INSERT INTO BOOKING VALUES (40,30,30,17, SYSDATE-53,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (40,40, SYSDATE-53+(13/24),SYSDATE-53+(13/24)+(42/(40*24)), 42,calculate_fare(42, 'Diesel'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(42, 0.07, 'Diesel'),(calculate_fare(42, 'Diesel') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(42, 0.07, 'Diesel')),'Completed',3,'Late pickup but good ride overall.');
    INSERT INTO PAYMENT VALUES (40,40, calculate_fare(42, 'Diesel'),'Cash',SYSDATE-53);
    INSERT INTO ENERGY_USAGE VALUES (40,40, ROUND(42 * 0.07, 3),SYSDATE-53);

    INSERT INTO BOOKING VALUES (41,65,2,18, SYSDATE-51,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (41,41, SYSDATE-51+(8/24),SYSDATE-51+(8/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (41,41, calculate_fare(22, 'Electric'),'UPI',SYSDATE-51);
    INSERT INTO ENERGY_USAGE VALUES (41,41, ROUND(22 * 0.2, 3),SYSDATE-51);

    INSERT INTO BOOKING VALUES (42,88,18,19, SYSDATE-51,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (42,42, SYSDATE-51+(11/24),SYSDATE-51+(11/24)+(44/(40*24)), 44,calculate_fare(44, 'Petrol'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(44, 0.08, 'Petrol'),(calculate_fare(44, 'Petrol') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(44, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (42,42, calculate_fare(44, 'Petrol'),'UPI',SYSDATE-51);
    INSERT INTO ENERGY_USAGE VALUES (42,42, ROUND(44 * 0.08, 3),SYSDATE-51);

    INSERT INTO BOOKING VALUES (43,130,31,20, SYSDATE-51,'Model Town','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (43,43, SYSDATE-51+(15/24),SYSDATE-51+(15/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (43,43, calculate_fare(28, 'Diesel'),'Card',SYSDATE-51);
    INSERT INTO ENERGY_USAGE VALUES (43,43, ROUND(28 * 0.07, 3),SYSDATE-51);

    INSERT INTO BOOKING VALUES (44,5,3,21, SYSDATE-49,'Patiala Bus Stand','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (44,44, SYSDATE-49+(9/24),SYSDATE-49+(9/24)+(38/(40*24)), 38,calculate_fare(38, 'Electric'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(38, 0.2, 'Electric'),(calculate_fare(38, 'Electric') - calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(38, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (44,44, calculate_fare(38, 'Electric'),'UPI',SYSDATE-49);
    INSERT INTO ENERGY_USAGE VALUES (44,44, ROUND(38 * 0.2, 3),SYSDATE-49);

    INSERT INTO BOOKING VALUES (45,99,23,22, SYSDATE-49,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (45,45, SYSDATE-49+(12/24),SYSDATE-49+(12/24)+(25/(40*24)), 25,calculate_fare(25, 'Petrol'),calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(25, 0.08, 'Petrol'),(calculate_fare(25, 'Petrol') - calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(25, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (45,45, calculate_fare(25, 'Petrol'),'Cash',SYSDATE-49);
    INSERT INTO ENERGY_USAGE VALUES (45,45, ROUND(25 * 0.08, 3),SYSDATE-49);

    INSERT INTO BOOKING VALUES (46,11,4,23, SYSDATE-47,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (46,46, SYSDATE-47+(8/24),SYSDATE-47+(8/24)+(40/(40*24)), 40,calculate_fare(40, 'Electric'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),calculate_fuel_cost(40, 0.2, 'Electric'),(calculate_fare(40, 'Electric') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)) - calculate_fuel_cost(40, 0.2, 'Electric')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (46,46, calculate_fare(40, 'Electric'),'UPI',SYSDATE-47);
    INSERT INTO ENERGY_USAGE VALUES (46,46, ROUND(40 * 0.2, 3),SYSDATE-47);

    INSERT INTO BOOKING VALUES (47,44,32,24, SYSDATE-47,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (47,47, SYSDATE-47+(11/24),SYSDATE-47+(11/24)+(60/(40*24)), 60,calculate_fare(60, 'Diesel'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),calculate_fuel_cost(60, 0.07, 'Diesel'),(calculate_fare(60, 'Diesel') - calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)) - calculate_fuel_cost(60, 0.07, 'Diesel')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (47,47, calculate_fare(60, 'Diesel'),'UPI',SYSDATE-47);
    INSERT INTO ENERGY_USAGE VALUES (47,47, ROUND(60 * 0.07, 3),SYSDATE-47);

    INSERT INTO BOOKING VALUES (48,78,19,25, SYSDATE-47,'NIT Patiala Gate','Zirakpur Highway','Completed');
    INSERT INTO TRIP VALUES (48,48, SYSDATE-47+(14/24),SYSDATE-47+(14/24)+(15/(40*24)), 15,calculate_fare(15, 'Petrol'),calculate_driver_cost(15, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(15, 0.08, 'Petrol'),(calculate_fare(15, 'Petrol') - calculate_driver_cost(15, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)) - calculate_fuel_cost(15, 0.08, 'Petrol')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (48,48, calculate_fare(15, 'Petrol'),'Card',SYSDATE-47);
    INSERT INTO ENERGY_USAGE VALUES (48,48, ROUND(15 * 0.08, 3),SYSDATE-47);

    INSERT INTO BOOKING VALUES (49,120,41,1, SYSDATE-45,'Patiala Bus Stand','Model Town','Cancelled');
    INSERT INTO BOOKING VALUES (50,37,5,2, SYSDATE-45,'Civil Lines','Rajbagh Colony','Completed');
    INSERT INTO TRIP VALUES (50,50, SYSDATE-45+(11/24),SYSDATE-45+(11/24)+(12/(40*24)), 12,calculate_fare(12, 'Electric'),calculate_driver_cost(12, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(12, 0.2, 'Electric'),(calculate_fare(12, 'Electric') - calculate_driver_cost(12, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(12, 0.2, 'Electric')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (50,50, calculate_fare(12, 'Electric'),'Cash',SYSDATE-45);
    INSERT INTO ENERGY_USAGE VALUES (50,50, ROUND(12 * 0.2, 3),SYSDATE-45);

    INSERT INTO BOOKING VALUES (51,2,6,3, SYSDATE-43,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (51,51, SYSDATE-43+(8/24),SYSDATE-43+(8/24)+(20/(40*24)), 20,calculate_fare(20, 'Electric'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(20, 0.2, 'Electric'),(calculate_fare(20, 'Electric') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(20, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (51,51, calculate_fare(20, 'Electric'),'UPI',SYSDATE-43);
    INSERT INTO ENERGY_USAGE VALUES (51,51, ROUND(20 * 0.2, 3),SYSDATE-43);

    INSERT INTO BOOKING VALUES (52,60,21,4, SYSDATE-43,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (52,52, SYSDATE-43+(10/24),SYSDATE-43+(10/24)+(47/(40*24)), 47,calculate_fare(47, 'Petrol'),calculate_driver_cost(47, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(47, 0.08, 'Petrol'),(calculate_fare(47, 'Petrol') - calculate_driver_cost(47, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(47, 0.08, 'Petrol')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (52,52, calculate_fare(47, 'Petrol'),'Cash',SYSDATE-43);
    INSERT INTO ENERGY_USAGE VALUES (52,52, ROUND(47 * 0.08, 3),SYSDATE-43);

    INSERT INTO BOOKING VALUES (53,145,35,5, SYSDATE-43,'Model Town','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (53,53, SYSDATE-43+(14/24),SYSDATE-43+(14/24)+(35/(40*24)), 35,calculate_fare(35, 'Diesel'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(35, 0.07, 'Diesel'),(calculate_fare(35, 'Diesel') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(35, 0.07, 'Diesel')),'Completed',3,'Driver took wrong route initially.');
    INSERT INTO PAYMENT VALUES (53,53, calculate_fare(35, 'Diesel'),'Card',SYSDATE-43);
    INSERT INTO ENERGY_USAGE VALUES (53,53, ROUND(35 * 0.07, 3),SYSDATE-43);

    INSERT INTO BOOKING VALUES (54,19,7,6, SYSDATE-41,'Patiala Bus Stand','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (54,54, SYSDATE-41+(9/24),SYSDATE-41+(9/24)+(36/(40*24)), 36,calculate_fare(36, 'Electric'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(36, 0.2, 'Electric'),(calculate_fare(36, 'Electric') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(36, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (54,54, calculate_fare(36, 'Electric'),'UPI',SYSDATE-41);
    INSERT INTO ENERGY_USAGE VALUES (54,54, ROUND(36 * 0.2, 3),SYSDATE-41);

    INSERT INTO BOOKING VALUES (55,73,22,7, SYSDATE-41,'Civil Lines','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (55,55, SYSDATE-41+(13/24),SYSDATE-41+(13/24)+(30/(40*24)), 30,calculate_fare(30, 'Petrol'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(30, 0.08, 'Petrol'),(calculate_fare(30, 'Petrol') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(30, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (55,55, calculate_fare(30, 'Petrol'),'UPI',SYSDATE-41);
    INSERT INTO ENERGY_USAGE VALUES (55,55, ROUND(30 * 0.08, 3),SYSDATE-41);

    INSERT INTO BOOKING VALUES (56,88,8,8, SYSDATE-40,'ISBT Patiala','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (56,56, SYSDATE-40+(8/24),SYSDATE-40+(8/24)+(42/(40*24)), 42,calculate_fare(42, 'Electric'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(42, 0.2, 'Electric'),(calculate_fare(42, 'Electric') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(42, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (56,56, calculate_fare(42, 'Electric'),'Cash',SYSDATE-40);
    INSERT INTO ENERGY_USAGE VALUES (56,56, ROUND(42 * 0.2, 3),SYSDATE-40);

    INSERT INTO BOOKING VALUES (57,31,34,9, SYSDATE-40,'Rajbagh Colony','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (57,57, SYSDATE-40+(11/24),SYSDATE-40+(11/24)+(58/(40*24)), 58,calculate_fare(58, 'Diesel'),calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(58, 0.07, 'Diesel'),(calculate_fare(58, 'Diesel') - calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(58, 0.07, 'Diesel')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (57,57, calculate_fare(58, 'Diesel'),'Card',SYSDATE-40);
    INSERT INTO ENERGY_USAGE VALUES (57,57, ROUND(58 * 0.07, 3),SYSDATE-40);

    INSERT INTO BOOKING VALUES (58,112,16,10, SYSDATE-40,'NIT Patiala Gate','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (58,58, SYSDATE-40+(15/24),SYSDATE-40+(15/24)+(24/(40*24)), 24,calculate_fare(24, 'Petrol'),calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(24, 0.08, 'Petrol'),(calculate_fare(24, 'Petrol') - calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(24, 0.08, 'Petrol')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (58,58, calculate_fare(24, 'Petrol'),'UPI',SYSDATE-40);
    INSERT INTO ENERGY_USAGE VALUES (58,58, ROUND(24 * 0.08, 3),SYSDATE-40);

    INSERT INTO BOOKING VALUES (59,7,9,11, SYSDATE-38,'Patiala Bus Stand','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (59,59, SYSDATE-38+(9/24),SYSDATE-38+(9/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (59,59, calculate_fare(18, 'Electric'),'UPI',SYSDATE-38);
    INSERT INTO ENERGY_USAGE VALUES (59,59, ROUND(18 * 0.2, 3),SYSDATE-38);

    INSERT INTO BOOKING VALUES (60,48,17,12, SYSDATE-38,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (60,60, SYSDATE-38+(12/24),SYSDATE-38+(12/24)+(45/(40*24)), 45,calculate_fare(45, 'Petrol'),calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(45, 0.08, 'Petrol'),(calculate_fare(45, 'Petrol') - calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(45, 0.08, 'Petrol')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (60,60, calculate_fare(45, 'Petrol'),'Cash',SYSDATE-38);
    INSERT INTO ENERGY_USAGE VALUES (60,60, ROUND(45 * 0.08, 3),SYSDATE-38);

    INSERT INTO BOOKING VALUES (61,26,10,13, SYSDATE-36,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (61,61, SYSDATE-36+(8/24),SYSDATE-36+(8/24)+(32/(40*24)), 32,calculate_fare(32, 'Electric'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(32, 0.2, 'Electric'),(calculate_fare(32, 'Electric') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(32, 0.2, 'Electric')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (61,61, calculate_fare(32, 'Electric'),'UPI',SYSDATE-36);
    INSERT INTO ENERGY_USAGE VALUES (61,61, ROUND(32 * 0.2, 3),SYSDATE-36);

    INSERT INTO BOOKING VALUES (62,90,36,14, SYSDATE-36,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (62,62, SYSDATE-36+(11/24),SYSDATE-36+(11/24)+(49/(40*24)), 49,calculate_fare(49, 'Diesel'),calculate_driver_cost(49, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(49, 0.07, 'Diesel'),(calculate_fare(49, 'Diesel') - calculate_driver_cost(49, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(49, 0.07, 'Diesel')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (62,62, calculate_fare(49, 'Diesel'),'Card',SYSDATE-36);
    INSERT INTO ENERGY_USAGE VALUES (62,62, ROUND(49 * 0.07, 3),SYSDATE-36);

    INSERT INTO BOOKING VALUES (63,130,23,15, SYSDATE-36,'Model Town','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (63,63, SYSDATE-36+(14/24),SYSDATE-36+(14/24)+(22/(40*24)), 22,calculate_fare(22, 'Petrol'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(22, 0.08, 'Petrol'),(calculate_fare(22, 'Petrol') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(22, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (63,63, calculate_fare(22, 'Petrol'),'Cash',SYSDATE-36);
    INSERT INTO ENERGY_USAGE VALUES (63,63, ROUND(22 * 0.08, 3),SYSDATE-36);

    INSERT INTO BOOKING VALUES (64,55,11,16, SYSDATE-34,'Patiala Bus Stand','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (64,64, SYSDATE-34+(9/24),SYSDATE-34+(9/24)+(55/(40*24)), 55,calculate_fare(55, 'Electric'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(55, 0.2, 'Electric'),(calculate_fare(55, 'Electric') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(55, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (64,64, calculate_fare(55, 'Electric'),'UPI',SYSDATE-34);
    INSERT INTO ENERGY_USAGE VALUES (64,64, ROUND(55 * 0.2, 3),SYSDATE-34);

    INSERT INTO BOOKING VALUES (65,77,27,17, SYSDATE-34,'Civil Lines','NIT Patiala Gate','Cancelled');
    INSERT INTO BOOKING VALUES (66,12,13,18, SYSDATE-32,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (66,66, SYSDATE-32+(8/24),SYSDATE-32+(8/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (66,66, calculate_fare(18, 'Electric'),'UPI',SYSDATE-32);
    INSERT INTO ENERGY_USAGE VALUES (66,66, ROUND(18 * 0.2, 3),SYSDATE-32);

    INSERT INTO BOOKING VALUES (67,38,25,19, SYSDATE-32,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (67,67, SYSDATE-32+(11/24),SYSDATE-32+(11/24)+(40/(40*24)), 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(40, 0.08, 'Petrol'),(calculate_fare(40, 'Petrol') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(40, 0.08, 'Petrol')),'Completed',3,'Late pickup but good ride overall.');
    INSERT INTO PAYMENT VALUES (67,67, calculate_fare(40, 'Petrol'),'UPI',SYSDATE-32);
    INSERT INTO ENERGY_USAGE VALUES (67,67, ROUND(40 * 0.08, 3),SYSDATE-32);

    INSERT INTO BOOKING VALUES (68,91,37,20, SYSDATE-32,'Model Town','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (68,68, SYSDATE-32+(14/24),SYSDATE-32+(14/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (68,68, calculate_fare(28, 'Diesel'),'Cash',SYSDATE-32);
    INSERT INTO ENERGY_USAGE VALUES (68,68, ROUND(28 * 0.07, 3),SYSDATE-32);

    INSERT INTO BOOKING VALUES (69,4,14,21, SYSDATE-30,'Patiala Bus Stand','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (69,69, SYSDATE-30+(9/24),SYSDATE-30+(9/24)+(34/(40*24)), 34,calculate_fare(34, 'Electric'),calculate_driver_cost(34, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(34, 0.2, 'Electric'),(calculate_fare(34, 'Electric') - calculate_driver_cost(34, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(34, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (69,69, calculate_fare(34, 'Electric'),'Card',SYSDATE-30);
    INSERT INTO ENERGY_USAGE VALUES (69,69, ROUND(34 * 0.2, 3),SYSDATE-30);

    INSERT INTO BOOKING VALUES (70,66,26,22, SYSDATE-30,'Civil Lines','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (70,70, SYSDATE-30+(13/24),SYSDATE-30+(13/24)+(27/(40*24)), 27,calculate_fare(27, 'Petrol'),calculate_driver_cost(27, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(27, 0.08, 'Petrol'),(calculate_fare(27, 'Petrol') - calculate_driver_cost(27, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(27, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (70,70, calculate_fare(27, 'Petrol'),'UPI',SYSDATE-30);
    INSERT INTO ENERGY_USAGE VALUES (70,70, ROUND(27 * 0.08, 3),SYSDATE-30);

    INSERT INTO BOOKING VALUES (71,88,15,23, SYSDATE-28,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (71,71, SYSDATE-28+(8/24),SYSDATE-28+(8/24)+(44/(40*24)), 44,calculate_fare(44, 'Electric'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),calculate_fuel_cost(44, 0.2, 'Electric'),(calculate_fare(44, 'Electric') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)) - calculate_fuel_cost(44, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (71,71, calculate_fare(44, 'Electric'),'Cash',SYSDATE-28);
    INSERT INTO ENERGY_USAGE VALUES (71,71, ROUND(44 * 0.2, 3),SYSDATE-28);

    INSERT INTO BOOKING VALUES (72,103,18,24, SYSDATE-28,'Rajbagh Colony','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (72,72, SYSDATE-28+(11/24),SYSDATE-28+(11/24)+(52/(40*24)), 52,calculate_fare(52, 'Petrol'),calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),calculate_fuel_cost(52, 0.08, 'Petrol'),(calculate_fare(52, 'Petrol') - calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)) - calculate_fuel_cost(52, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (72,72, calculate_fare(52, 'Petrol'),'Card',SYSDATE-28);
    INSERT INTO ENERGY_USAGE VALUES (72,72, ROUND(52 * 0.08, 3),SYSDATE-28);

    INSERT INTO BOOKING VALUES (73,19,39,25, SYSDATE-28,'Model Town','Zirakpur Highway','Completed');
    INSERT INTO TRIP VALUES (73,73, SYSDATE-28+(14/24),SYSDATE-28+(14/24)+(15/(40*24)), 15,calculate_fare(15, 'Diesel'),calculate_driver_cost(15, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(15, 0.07, 'Diesel'),(calculate_fare(15, 'Diesel') - calculate_driver_cost(15, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)) - calculate_fuel_cost(15, 0.07, 'Diesel')),'Completed',3,'Driver took wrong route initially.');
    INSERT INTO PAYMENT VALUES (73,73, calculate_fare(15, 'Diesel'),'UPI',SYSDATE-28);
    INSERT INTO ENERGY_USAGE VALUES (73,73, ROUND(15 * 0.07, 3),SYSDATE-28);

    INSERT INTO BOOKING VALUES (74,7,1,1, SYSDATE-26,'Patiala Bus Stand','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (74,74, SYSDATE-26+(9/24),SYSDATE-26+(9/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (74,74, calculate_fare(18, 'Electric'),'UPI',SYSDATE-26);
    INSERT INTO ENERGY_USAGE VALUES (74,74, ROUND(18 * 0.2, 3),SYSDATE-26);

    INSERT INTO BOOKING VALUES (75,50,17,2, SYSDATE-26,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (75,75, SYSDATE-26+(12/24),SYSDATE-26+(12/24)+(38/(40*24)), 38,calculate_fare(38, 'Petrol'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(38, 0.08, 'Petrol'),(calculate_fare(38, 'Petrol') - calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(38, 0.08, 'Petrol')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (75,75, calculate_fare(38, 'Petrol'),'Cash',SYSDATE-26);
    INSERT INTO ENERGY_USAGE VALUES (75,75, ROUND(38 * 0.08, 3),SYSDATE-26);

    INSERT INTO BOOKING VALUES (76,22,29,3, SYSDATE-24,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (76,76, SYSDATE-24+(8/24),SYSDATE-24+(8/24)+(30/(40*24)), 30,calculate_fare(30, 'Diesel'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(30, 0.07, 'Diesel'),(calculate_fare(30, 'Diesel') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(30, 0.07, 'Diesel')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (76,76, calculate_fare(30, 'Diesel'),'Card',SYSDATE-24);
    INSERT INTO ENERGY_USAGE VALUES (76,76, ROUND(30 * 0.07, 3),SYSDATE-24);

    INSERT INTO BOOKING VALUES (77,71,2,4, SYSDATE-24,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (77,77, SYSDATE-24+(11/24),SYSDATE-24+(11/24)+(42/(40*24)), 42,calculate_fare(42, 'Electric'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(42, 0.2, 'Electric'),(calculate_fare(42, 'Electric') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(42, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (77,77, calculate_fare(42, 'Electric'),'UPI',SYSDATE-24);
    INSERT INTO ENERGY_USAGE VALUES (77,77, ROUND(42 * 0.2, 3),SYSDATE-24);

    INSERT INTO BOOKING VALUES (78,140,18,5, SYSDATE-24,'NIT Patiala Gate','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (78,78, SYSDATE-24+(15/24),SYSDATE-24+(15/24)+(22/(40*24)), 22,calculate_fare(22, 'Petrol'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(22, 0.08, 'Petrol'),(calculate_fare(22, 'Petrol') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(22, 0.08, 'Petrol')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (78,78, calculate_fare(22, 'Petrol'),'Cash',SYSDATE-24);
    INSERT INTO ENERGY_USAGE VALUES (78,78, ROUND(22 * 0.08, 3),SYSDATE-24);

    INSERT INTO BOOKING VALUES (79,88,3,6, SYSDATE-22,'Patiala Bus Stand','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (79,79, SYSDATE-22+(9/24),SYSDATE-22+(9/24)+(48/(40*24)), 48,calculate_fare(48, 'Electric'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(48, 0.2, 'Electric'),(calculate_fare(48, 'Electric') - calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(48, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (79,79, calculate_fare(48, 'Electric'),'UPI',SYSDATE-22);
    INSERT INTO ENERGY_USAGE VALUES (79,79, ROUND(48 * 0.2, 3),SYSDATE-22);

    INSERT INTO BOOKING VALUES (80,44,30,7, SYSDATE-22,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (80,80, SYSDATE-22+(13/24),SYSDATE-22+(13/24)+(60/(40*24)), 60,calculate_fare(60, 'Diesel'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(60, 0.07, 'Diesel'),(calculate_fare(60, 'Diesel') - calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(60, 0.07, 'Diesel')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (80,80, calculate_fare(60, 'Diesel'),'UPI',SYSDATE-22);
    INSERT INTO ENERGY_USAGE VALUES (80,80, ROUND(60 * 0.07, 3),SYSDATE-22);

    INSERT INTO BOOKING VALUES (81,11,16,8, SYSDATE-20,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (81,81, SYSDATE-20+(8/24),SYSDATE-20+(8/24)+(26/(40*24)), 26,calculate_fare(26, 'Petrol'),calculate_driver_cost(26, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(26, 0.08, 'Petrol'),(calculate_fare(26, 'Petrol') - calculate_driver_cost(26, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(26, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (81,81, calculate_fare(26, 'Petrol'),'Cash',SYSDATE-20);
    INSERT INTO ENERGY_USAGE VALUES (81,81, ROUND(26 * 0.08, 3),SYSDATE-20);

    INSERT INTO BOOKING VALUES (82,34,4,9, SYSDATE-20,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (82,82, SYSDATE-20+(11/24),SYSDATE-20+(11/24)+(55/(40*24)), 55,calculate_fare(55, 'Electric'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(55, 0.2, 'Electric'),(calculate_fare(55, 'Electric') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(55, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (82,82, calculate_fare(55, 'Electric'),'Card',SYSDATE-20);
    INSERT INTO ENERGY_USAGE VALUES (82,82, ROUND(55 * 0.2, 3),SYSDATE-20);

    INSERT INTO BOOKING VALUES (83,8,31,10, SYSDATE-20,'Model Town','Zirakpur Highway','Cancelled');
    INSERT INTO BOOKING VALUES (84,100,5,11, SYSDATE-18,'Patiala Bus Stand','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (84,84, SYSDATE-18+(9/24),SYSDATE-18+(9/24)+(32/(40*24)), 32,calculate_fare(32, 'Electric'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(32, 0.2, 'Electric'),(calculate_fare(32, 'Electric') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(32, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (84,84, calculate_fare(32, 'Electric'),'UPI',SYSDATE-18);
    INSERT INTO ENERGY_USAGE VALUES (84,84, ROUND(32 * 0.2, 3),SYSDATE-18);

    INSERT INTO BOOKING VALUES (85,66,21,12, SYSDATE-18,'Civil Lines','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (85,85, SYSDATE-18+(12/24),SYSDATE-18+(12/24)+(40/(40*24)), 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(40, 0.08, 'Petrol'),(calculate_fare(40, 'Petrol') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(40, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (85,85, calculate_fare(40, 'Petrol'),'Cash',SYSDATE-18);
    INSERT INTO ENERGY_USAGE VALUES (85,85, ROUND(40 * 0.08, 3),SYSDATE-18);

    INSERT INTO BOOKING VALUES (86,12,32,13, SYSDATE-16,'ISBT Patiala','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (86,86, SYSDATE-16+(8/24),SYSDATE-16+(8/24)+(18/(40*24)), 18,calculate_fare(18, 'Diesel'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(18, 0.07, 'Diesel'),(calculate_fare(18, 'Diesel') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(18, 0.07, 'Diesel')),'Completed',3,'Late pickup but good ride overall.');
    INSERT INTO PAYMENT VALUES (86,86, calculate_fare(18, 'Diesel'),'UPI',SYSDATE-16);
    INSERT INTO ENERGY_USAGE VALUES (86,86, ROUND(18 * 0.07, 3),SYSDATE-16);

    INSERT INTO BOOKING VALUES (87,75,6,14, SYSDATE-16,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (87,87, SYSDATE-16+(11/24),SYSDATE-16+(11/24)+(28/(40*24)), 28,calculate_fare(28, 'Electric'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(28, 0.2, 'Electric'),(calculate_fare(28, 'Electric') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(28, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (87,87, calculate_fare(28, 'Electric'),'UPI',SYSDATE-16);
    INSERT INTO ENERGY_USAGE VALUES (87,87, ROUND(28 * 0.2, 3),SYSDATE-16);

    INSERT INTO BOOKING VALUES (88,148,22,15, SYSDATE-16,'NIT Patiala Gate','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (88,88, SYSDATE-16+(14/24),SYSDATE-16+(14/24)+(45/(40*24)), 45,calculate_fare(45, 'Petrol'),calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(45, 0.08, 'Petrol'),(calculate_fare(45, 'Petrol') - calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(45, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (88,88, calculate_fare(45, 'Petrol'),'Card',SYSDATE-16);
    INSERT INTO ENERGY_USAGE VALUES (88,88, ROUND(45 * 0.08, 3),SYSDATE-16);

    INSERT INTO BOOKING VALUES (89,7,34,16, SYSDATE-14,'Patiala Bus Stand','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (89,89, SYSDATE-14+(9/24),SYSDATE-14+(9/24)+(35/(40*24)), 35,calculate_fare(35, 'Diesel'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(35, 0.07, 'Diesel'),(calculate_fare(35, 'Diesel') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(35, 0.07, 'Diesel')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (89,89, calculate_fare(35, 'Diesel'),'Cash',SYSDATE-14);
    INSERT INTO ENERGY_USAGE VALUES (89,89, ROUND(35 * 0.07, 3),SYSDATE-14);

    INSERT INTO BOOKING VALUES (90,29,7,17, SYSDATE-14,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (90,90, SYSDATE-14+(12/24),SYSDATE-14+(12/24)+(50/(40*24)), 50,calculate_fare(50, 'Electric'),calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(50, 0.2, 'Electric'),(calculate_fare(50, 'Electric') - calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(50, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (90,90, calculate_fare(50, 'Electric'),'UPI',SYSDATE-14);
    INSERT INTO ENERGY_USAGE VALUES (90,90, ROUND(50 * 0.2, 3),SYSDATE-14);

    INSERT INTO BOOKING VALUES (91,88,23,18, SYSDATE-12,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (91,91, SYSDATE-12+(8/24),SYSDATE-12+(8/24)+(20/(40*24)), 20,calculate_fare(20, 'Petrol'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(20, 0.08, 'Petrol'),(calculate_fare(20, 'Petrol') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(20, 0.08, 'Petrol')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (91,91, calculate_fare(20, 'Petrol'),'UPI',SYSDATE-12);
    INSERT INTO ENERGY_USAGE VALUES (91,91, ROUND(20 * 0.08, 3),SYSDATE-12);

    INSERT INTO BOOKING VALUES (92,60,35,19, SYSDATE-12,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (92,92, SYSDATE-12+(11/24),SYSDATE-12+(11/24)+(44/(40*24)), 44,calculate_fare(44, 'Diesel'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(44, 0.07, 'Diesel'),(calculate_fare(44, 'Diesel') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(44, 0.07, 'Diesel')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (92,92, calculate_fare(44, 'Diesel'),'Cash',SYSDATE-12);
    INSERT INTO ENERGY_USAGE VALUES (92,92, ROUND(44 * 0.07, 3),SYSDATE-12);

    INSERT INTO BOOKING VALUES (93,1,8,20, SYSDATE-12,'Model Town','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (93,93, SYSDATE-12+(15/24),SYSDATE-12+(15/24)+(16/(40*24)), 16,calculate_fare(16, 'Electric'),calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(16, 0.2, 'Electric'),(calculate_fare(16, 'Electric') - calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(16, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (93,93, calculate_fare(16, 'Electric'),'Card',SYSDATE-12);
    INSERT INTO ENERGY_USAGE VALUES (93,93, ROUND(16 * 0.2, 3),SYSDATE-12);

    INSERT INTO BOOKING VALUES (94,55,24,21, SYSDATE-10,'Patiala Bus Stand','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (94,94, SYSDATE-10+(9/24),SYSDATE-10+(9/24)+(38/(40*24)), 38,calculate_fare(38, 'Petrol'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(38, 0.08, 'Petrol'),(calculate_fare(38, 'Petrol') - calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(38, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (94,94, calculate_fare(38, 'Petrol'),'UPI',SYSDATE-10);
    INSERT INTO ENERGY_USAGE VALUES (94,94, ROUND(38 * 0.08, 3),SYSDATE-10);

    INSERT INTO BOOKING VALUES (95,90,36,22, SYSDATE-10,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (95,95, SYSDATE-10+(13/24),SYSDATE-10+(13/24)+(60/(40*24)), 60,calculate_fare(60, 'Diesel'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(60, 0.07, 'Diesel'),(calculate_fare(60, 'Diesel') - calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(60, 0.07, 'Diesel')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (95,95, calculate_fare(60, 'Diesel'),'Cash',SYSDATE-10);
    INSERT INTO ENERGY_USAGE VALUES (95,95, ROUND(60 * 0.07, 3),SYSDATE-10);

    INSERT INTO BOOKING VALUES (96,13,9,23, SYSDATE-8,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (96,96, SYSDATE-8+(8/24),SYSDATE-8+(8/24)+(24/(40*24)), 24,calculate_fare(24, 'Electric'),calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),calculate_fuel_cost(24, 0.2, 'Electric'),(calculate_fare(24, 'Electric') - calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)) - calculate_fuel_cost(24, 0.2, 'Electric')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (96,96, calculate_fare(24, 'Electric'),'UPI',SYSDATE-8);
    INSERT INTO ENERGY_USAGE VALUES (96,96, ROUND(24 * 0.2, 3),SYSDATE-8);

    INSERT INTO BOOKING VALUES (97,33,27,24, SYSDATE-8,'Patiala Bus Stand','NIT Patiala Gate','Cancelled');
    INSERT INTO BOOKING VALUES (98,107,25,25, SYSDATE-8,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (98,98, SYSDATE-8+(12/24),SYSDATE-8+(12/24)+(42/(40*24)), 42,calculate_fare(42, 'Petrol'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(42, 0.08, 'Petrol'),(calculate_fare(42, 'Petrol') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)) - calculate_fuel_cost(42, 0.08, 'Petrol')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (98,98, calculate_fare(42, 'Petrol'),'UPI',SYSDATE-8);
    INSERT INTO ENERGY_USAGE VALUES (98,98, ROUND(42 * 0.08, 3),SYSDATE-8);

    INSERT INTO BOOKING VALUES (99,7,37,1, SYSDATE-6,'Patiala Bus Stand','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (99,99, SYSDATE-6+(9/24),SYSDATE-6+(9/24)+(30/(40*24)), 30,calculate_fare(30, 'Diesel'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(30, 0.07, 'Diesel'),(calculate_fare(30, 'Diesel') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(30, 0.07, 'Diesel')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (99,99, calculate_fare(30, 'Diesel'),'Card',SYSDATE-6);
    INSERT INTO ENERGY_USAGE VALUES (99,99, ROUND(30 * 0.07, 3),SYSDATE-6);

    INSERT INTO BOOKING VALUES (100,88,10,2, SYSDATE-6,'Civil Lines','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (100,100, SYSDATE-6+(12/24),SYSDATE-6+(12/24)+(36/(40*24)), 36,calculate_fare(36, 'Electric'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(36, 0.2, 'Electric'),(calculate_fare(36, 'Electric') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(36, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (100,100, calculate_fare(36, 'Electric'),'Cash',SYSDATE-6);
    INSERT INTO ENERGY_USAGE VALUES (100,100, ROUND(36 * 0.2, 3),SYSDATE-6);

    INSERT INTO BOOKING VALUES (101,44,26,3, SYSDATE-5,'ISBT Patiala','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (101,101, SYSDATE-5+(8/24),SYSDATE-5+(8/24)+(28/(40*24)), 28,calculate_fare(28, 'Petrol'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(28, 0.08, 'Petrol'),(calculate_fare(28, 'Petrol') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(28, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (101,101, calculate_fare(28, 'Petrol'),'UPI',SYSDATE-5);
    INSERT INTO ENERGY_USAGE VALUES (101,101, ROUND(28 * 0.08, 3),SYSDATE-5);

    INSERT INTO BOOKING VALUES (102,120,39,4, SYSDATE-5,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (102,102, SYSDATE-5+(11/24),SYSDATE-5+(11/24)+(20/(40*24)), 20,calculate_fare(20, 'Diesel'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(20, 0.07, 'Diesel'),(calculate_fare(20, 'Diesel') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(20, 0.07, 'Diesel')),'Completed',3,'Late pickup but good ride overall.');
    INSERT INTO PAYMENT VALUES (102,102, calculate_fare(20, 'Diesel'),'UPI',SYSDATE-5);
    INSERT INTO ENERGY_USAGE VALUES (102,102, ROUND(20 * 0.07, 3),SYSDATE-5);

    INSERT INTO BOOKING VALUES (103,19,11,5, SYSDATE-5,'Model Town','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (103,103, SYSDATE-5+(15/24),SYSDATE-5+(15/24)+(55/(40*24)), 55,calculate_fare(55, 'Electric'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(55, 0.2, 'Electric'),(calculate_fare(55, 'Electric') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(55, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (103,103, calculate_fare(55, 'Electric'),'Card',SYSDATE-5);
    INSERT INTO ENERGY_USAGE VALUES (103,103, ROUND(55 * 0.2, 3),SYSDATE-5);

    INSERT INTO BOOKING VALUES (104,73,17,6, SYSDATE-4,'Patiala Bus Stand','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (104,104, SYSDATE-4+(9/24),SYSDATE-4+(9/24)+(18/(40*24)), 18,calculate_fare(18, 'Petrol'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(18, 0.08, 'Petrol'),(calculate_fare(18, 'Petrol') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(18, 0.08, 'Petrol')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (104,104, calculate_fare(18, 'Petrol'),'Cash',SYSDATE-4);
    INSERT INTO ENERGY_USAGE VALUES (104,104, ROUND(18 * 0.08, 3),SYSDATE-4);

    INSERT INTO BOOKING VALUES (105,5,40,7, SYSDATE-4,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (105,105, SYSDATE-4+(13/24),SYSDATE-4+(13/24)+(46/(40*24)), 46,calculate_fare(46, 'Diesel'),calculate_driver_cost(46, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(46, 0.07, 'Diesel'),(calculate_fare(46, 'Diesel') - calculate_driver_cost(46, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(46, 0.07, 'Diesel')),'Completed',4,'Cab was clean and AC was good.');
    INSERT INTO PAYMENT VALUES (105,105, calculate_fare(46, 'Diesel'),'UPI',SYSDATE-4);
    INSERT INTO ENERGY_USAGE VALUES (105,105, ROUND(46 * 0.07, 3),SYSDATE-4);

    INSERT INTO BOOKING VALUES (106,88,14,8, SYSDATE-3,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (106,106, SYSDATE-3+(8/24),SYSDATE-3+(8/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (106,106, calculate_fare(22, 'Electric'),'Card',SYSDATE-3);
    INSERT INTO ENERGY_USAGE VALUES (106,106, ROUND(22 * 0.2, 3),SYSDATE-3);

    INSERT INTO BOOKING VALUES (107,36,26,9, SYSDATE-3,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (107,107, SYSDATE-3+(11/24),SYSDATE-3+(11/24)+(38/(40*24)), 38,calculate_fare(38, 'Petrol'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(38, 0.08, 'Petrol'),(calculate_fare(38, 'Petrol') - calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(38, 0.08, 'Petrol')),'Completed',4,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (107,107, calculate_fare(38, 'Petrol'),'Cash',SYSDATE-3);
    INSERT INTO ENERGY_USAGE VALUES (107,107, ROUND(38 * 0.08, 3),SYSDATE-3);

    INSERT INTO BOOKING VALUES (108,149,40,10, SYSDATE-3,'NIT Patiala Gate','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (108,108, SYSDATE-3+(15/24),SYSDATE-3+(15/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (108,108, calculate_fare(28, 'Diesel'),'UPI',SYSDATE-3);
    INSERT INTO ENERGY_USAGE VALUES (108,108, ROUND(28 * 0.07, 3),SYSDATE-3);

    INSERT INTO BOOKING VALUES (109,7,13,11, SYSDATE-2,'Patiala Bus Stand','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (109,109, SYSDATE-2+(9/24),SYSDATE-2+(9/24)+(44/(40*24)), 44,calculate_fare(44, 'Electric'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(44, 0.2, 'Electric'),(calculate_fare(44, 'Electric') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(44, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (109,109, calculate_fare(44, 'Electric'),'UPI',SYSDATE-2);
    INSERT INTO ENERGY_USAGE VALUES (109,109, ROUND(44 * 0.2, 3),SYSDATE-2);

    INSERT INTO BOOKING VALUES (110,50,29,12, SYSDATE-2,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (110,110, SYSDATE-2+(13/24),SYSDATE-2+(13/24)+(55/(40*24)), 55,calculate_fare(55, 'Diesel'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(55, 0.07, 'Diesel'),(calculate_fare(55, 'Diesel') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(55, 0.07, 'Diesel')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (110,110, calculate_fare(55, 'Diesel'),'Cash',SYSDATE-2);
    INSERT INTO ENERGY_USAGE VALUES (110,110, ROUND(55 * 0.07, 3),SYSDATE-2);

    INSERT INTO BOOKING VALUES (111,22,14,13, SYSDATE-1,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (111,111, SYSDATE-1+(8/24),SYSDATE-1+(8/24)+(30/(40*24)), 30,calculate_fare(30, 'Electric'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(30, 0.2, 'Electric'),(calculate_fare(30, 'Electric') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(30, 0.2, 'Electric')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (111,111, calculate_fare(30, 'Electric'),'UPI',SYSDATE-1);
    INSERT INTO ENERGY_USAGE VALUES (111,111, ROUND(30 * 0.2, 3),SYSDATE-1);

    INSERT INTO BOOKING VALUES (112,101,30,14, SYSDATE-1,'Rajbagh Colony','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (112,112, SYSDATE-1+(11/24),SYSDATE-1+(11/24)+(42/(40*24)), 42,calculate_fare(42, 'Diesel'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(42, 0.07, 'Diesel'),(calculate_fare(42, 'Diesel') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(42, 0.07, 'Diesel')),'Completed',3,'Average experience, cab was okay.');
    INSERT INTO PAYMENT VALUES (112,112, calculate_fare(42, 'Diesel'),'Card',SYSDATE-1);
    INSERT INTO ENERGY_USAGE VALUES (112,112, ROUND(42 * 0.07, 3),SYSDATE-1);

    INSERT INTO BOOKING VALUES (113,88,15,15, SYSDATE-1,'Model Town','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (113,113, SYSDATE-1+(15/24),SYSDATE-1+(15/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (113,113, calculate_fare(22, 'Electric'),'Cash',SYSDATE-1);
    INSERT INTO ENERGY_USAGE VALUES (113,113, ROUND(22 * 0.2, 3),SYSDATE-1);

    INSERT INTO BOOKING VALUES (114,14,35,16, SYSDATE-7,'Patiala Bus Stand','Ropar City Centre','Cancelled');
    INSERT INTO BOOKING VALUES (115,25,2,17, SYSDATE-7,'Civil Lines','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (115,115, SYSDATE-7+(9/24),SYSDATE-7+(9/24)+(33/(40*24)), 33,calculate_fare(33, 'Electric'),calculate_driver_cost(33, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(33, 0.2, 'Electric'),(calculate_fare(33, 'Electric') - calculate_driver_cost(33, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(33, 0.2, 'Electric')),'Completed',4,'Decent ride, reached on time.');
    INSERT INTO PAYMENT VALUES (115,115, calculate_fare(33, 'Electric'),'UPI',SYSDATE-7);
    INSERT INTO ENERGY_USAGE VALUES (115,115, ROUND(33 * 0.2, 3),SYSDATE-7);

    INSERT INTO BOOKING VALUES (116,56,19,18, SYSDATE-7,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (116,116, SYSDATE-7+(12/24),SYSDATE-7+(12/24)+(28/(40*24)), 28,calculate_fare(28, 'Petrol'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(28, 0.08, 'Petrol'),(calculate_fare(28, 'Petrol') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(28, 0.08, 'Petrol')),'Completed',5,'Will book again with this driver.');
    INSERT INTO PAYMENT VALUES (116,116, calculate_fare(28, 'Petrol'),'Card',SYSDATE-7);
    INSERT INTO ENERGY_USAGE VALUES (116,116, ROUND(28 * 0.08, 3),SYSDATE-7);

    INSERT INTO BOOKING VALUES (117,80,31,19, SYSDATE-7,'Model Town','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (117,117, SYSDATE-7+(14/24),SYSDATE-7+(14/24)+(36/(40*24)), 36,calculate_fare(36, 'Diesel'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(36, 0.07, 'Diesel'),(calculate_fare(36, 'Diesel') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(36, 0.07, 'Diesel')),'Completed',4,'Good ride, comfortable trip.');
    INSERT INTO PAYMENT VALUES (117,117, calculate_fare(36, 'Diesel'),'UPI',SYSDATE-7);
    INSERT INTO ENERGY_USAGE VALUES (117,117, ROUND(36 * 0.07, 3),SYSDATE-7);

    INSERT INTO BOOKING VALUES (118,95,3,20, SYSDATE-9,'Rajbagh Colony','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (118,118, SYSDATE-9+(8/24),SYSDATE-9+(8/24)+(20/(40*24)), 20,calculate_fare(20, 'Electric'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(20, 0.2, 'Electric'),(calculate_fare(20, 'Electric') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(20, 0.2, 'Electric')),'Completed',3,'Average, could be better.');
    INSERT INTO PAYMENT VALUES (118,118, calculate_fare(20, 'Electric'),'Cash',SYSDATE-9);
    INSERT INTO ENERGY_USAGE VALUES (118,118, ROUND(20 * 0.2, 3),SYSDATE-9);

    INSERT INTO BOOKING VALUES (119,115,22,21, SYSDATE-9,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (119,119, SYSDATE-9+(11/24),SYSDATE-9+(11/24)+(44/(40*24)), 44,calculate_fare(44, 'Petrol'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(44, 0.08, 'Petrol'),(calculate_fare(44, 'Petrol') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(44, 0.08, 'Petrol')),'Completed',4,'Driver was polite and helpful.');
    INSERT INTO PAYMENT VALUES (119,119, calculate_fare(44, 'Petrol'),'UPI',SYSDATE-9);
    INSERT INTO ENERGY_USAGE VALUES (119,119, ROUND(44 * 0.08, 3),SYSDATE-9);

    INSERT INTO BOOKING VALUES (120,62,37,22, SYSDATE-9,'Patiala Bus Stand','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (120,120, SYSDATE-9+(14/24),SYSDATE-9+(14/24)+(52/(40*24)), 52,calculate_fare(52, 'Diesel'),calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(52, 0.07, 'Diesel'),(calculate_fare(52, 'Diesel') - calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(52, 0.07, 'Diesel')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (120,120, calculate_fare(52, 'Diesel'),'Card',SYSDATE-9);
    INSERT INTO ENERGY_USAGE VALUES (120,120, ROUND(52 * 0.07, 3),SYSDATE-9);

    INSERT INTO BOOKING VALUES (121,27,4,3, SYSDATE-59,'Patiala Bus Stand','Civil Lines','Completed');
    INSERT INTO TRIP VALUES (121,121, SYSDATE-59+(7/24),SYSDATE-59+(7/24)+(14/(40*24)), 14,calculate_fare(14, 'Electric'),calculate_driver_cost(14, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(14, 0.2, 'Electric'),(calculate_fare(14, 'Electric') - calculate_driver_cost(14, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(14, 0.2, 'Electric')),'Completed',4,'Quick and efficient trip.');
    INSERT INTO PAYMENT VALUES (121,121, calculate_fare(14, 'Electric'),'UPI',SYSDATE-59);
    INSERT INTO ENERGY_USAGE VALUES (121,121, ROUND(14 * 0.2, 3),SYSDATE-59);

    INSERT INTO BOOKING VALUES (122,41,16,4, SYSDATE-59,'Model Town','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (122,122, SYSDATE-59+(10/24),SYSDATE-59+(10/24)+(22/(40*24)), 22,calculate_fare(22, 'Petrol'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(22, 0.08, 'Petrol'),(calculate_fare(22, 'Petrol') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(22, 0.08, 'Petrol')),'Completed',5,'Excellent service!');
    INSERT INTO PAYMENT VALUES (122,122, calculate_fare(22, 'Petrol'),'Cash',SYSDATE-59);
    INSERT INTO ENERGY_USAGE VALUES (122,122, ROUND(22 * 0.08, 3),SYSDATE-59);

    INSERT INTO BOOKING VALUES (123,58,30,5, SYSDATE-59,'Civil Lines','ISBT Patiala','Completed');
    INSERT INTO TRIP VALUES (123,123, SYSDATE-59+(13/24),SYSDATE-59+(13/24)+(35/(40*24)), 35,calculate_fare(35, 'Diesel'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(35, 0.07, 'Diesel'),(calculate_fare(35, 'Diesel') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(35, 0.07, 'Diesel')),'Completed',3,'Okay experience.');
    INSERT INTO PAYMENT VALUES (123,123, calculate_fare(35, 'Diesel'),'Card',SYSDATE-59);
    INSERT INTO ENERGY_USAGE VALUES (123,123, ROUND(35 * 0.07, 3),SYSDATE-59);

    INSERT INTO BOOKING VALUES (124,86,2,6, SYSDATE-57,'Patiala Bus Stand','Rajbagh Colony','Completed');
    INSERT INTO TRIP VALUES (124,124, SYSDATE-57+(8/24),SYSDATE-57+(8/24)+(16/(40*24)), 16,calculate_fare(16, 'Electric'),calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(16, 0.2, 'Electric'),(calculate_fare(16, 'Electric') - calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(16, 0.2, 'Electric')),'Completed',5,'Very smooth and safe driving.');
    INSERT INTO PAYMENT VALUES (124,124, calculate_fare(16, 'Electric'),'UPI',SYSDATE-57);
    INSERT INTO ENERGY_USAGE VALUES (124,124, ROUND(16 * 0.2, 3),SYSDATE-57);

    INSERT INTO BOOKING VALUES (125,97,21,7, SYSDATE-57,'Rajbagh Colony','NIT Patiala Gate','Completed');
    INSERT INTO TRIP VALUES (125,125, SYSDATE-57+(11/24),SYSDATE-57+(11/24)+(28/(40*24)), 28,calculate_fare(28, 'Petrol'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(28, 0.08, 'Petrol'),(calculate_fare(28, 'Petrol') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(28, 0.08, 'Petrol')),'Completed',4,'Driver was helpful.');
    INSERT INTO PAYMENT VALUES (125,125, calculate_fare(28, 'Petrol'),'UPI',SYSDATE-57);
    INSERT INTO ENERGY_USAGE VALUES (125,125, ROUND(28 * 0.08, 3),SYSDATE-57);

    INSERT INTO BOOKING VALUES (126,119,32,8, SYSDATE-57,'NIT Patiala Gate','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (126,126, SYSDATE-57+(14/24),SYSDATE-57+(14/24)+(42/(40*24)), 42,calculate_fare(42, 'Diesel'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(42, 0.07, 'Diesel'),(calculate_fare(42, 'Diesel') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(42, 0.07, 'Diesel')),'Completed',4,'Decent ride.');
    INSERT INTO PAYMENT VALUES (126,126, calculate_fare(42, 'Diesel'),'Cash',SYSDATE-57);
    INSERT INTO ENERGY_USAGE VALUES (126,126, ROUND(42 * 0.07, 3),SYSDATE-57);

    INSERT INTO BOOKING VALUES (127,125,9,9, SYSDATE-54,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (127,127, SYSDATE-54+(9/24),SYSDATE-54+(9/24)+(36/(40*24)), 36,calculate_fare(36, 'Electric'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(36, 0.2, 'Electric'),(calculate_fare(36, 'Electric') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(36, 0.2, 'Electric')),'Completed',5,'Excellent driver!');
    INSERT INTO PAYMENT VALUES (127,127, calculate_fare(36, 'Electric'),'Card',SYSDATE-54);
    INSERT INTO ENERGY_USAGE VALUES (127,127, ROUND(36 * 0.2, 3),SYSDATE-54);

    INSERT INTO BOOKING VALUES (128,131,25,10, SYSDATE-54,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (128,128, SYSDATE-54+(12/24),SYSDATE-54+(12/24)+(55/(40*24)), 55,calculate_fare(55, 'Petrol'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(55, 0.08, 'Petrol'),(calculate_fare(55, 'Petrol') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(55, 0.08, 'Petrol')),'Completed',4,'Good experience overall.');
    INSERT INTO PAYMENT VALUES (128,128, calculate_fare(55, 'Petrol'),'UPI',SYSDATE-54);
    INSERT INTO ENERGY_USAGE VALUES (128,128, ROUND(55 * 0.08, 3),SYSDATE-54);

    INSERT INTO BOOKING VALUES (129,138,40,11, SYSDATE-54,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (129,129, SYSDATE-54+(15/24),SYSDATE-54+(15/24)+(25/(40*24)), 25,calculate_fare(25, 'Diesel'),calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(25, 0.07, 'Diesel'),(calculate_fare(25, 'Diesel') - calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(25, 0.07, 'Diesel')),'Completed',3,'Average trip.');
    INSERT INTO PAYMENT VALUES (129,129, calculate_fare(25, 'Diesel'),'UPI',SYSDATE-54);
    INSERT INTO ENERGY_USAGE VALUES (129,129, ROUND(25 * 0.07, 3),SYSDATE-54);

    INSERT INTO BOOKING VALUES (130,143,19,12, SYSDATE-52,'Patiala Bus Stand','Ludhiana Clock Tower','Cancelled');
    INSERT INTO BOOKING VALUES (131,146,6,13, SYSDATE-52,'Model Town','Zirakpur Highway','Completed');
    INSERT INTO TRIP VALUES (131,131, SYSDATE-52+(11/24),SYSDATE-52+(11/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',5,'Loved the ride!');
    INSERT INTO PAYMENT VALUES (131,131, calculate_fare(18, 'Electric'),'Cash',SYSDATE-52);
    INSERT INTO ENERGY_USAGE VALUES (131,131, ROUND(18 * 0.2, 3),SYSDATE-52);

    INSERT INTO BOOKING VALUES (132,150,21,14, SYSDATE-52,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (132,132, SYSDATE-52+(14/24),SYSDATE-52+(14/24)+(32/(40*24)), 32,calculate_fare(32, 'Petrol'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(32, 0.08, 'Petrol'),(calculate_fare(32, 'Petrol') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(32, 0.08, 'Petrol')),'Completed',4,'Good driver.');
    INSERT INTO PAYMENT VALUES (132,132, calculate_fare(32, 'Petrol'),'UPI',SYSDATE-52);
    INSERT INTO ENERGY_USAGE VALUES (132,132, ROUND(32 * 0.08, 3),SYSDATE-52);

    INSERT INTO BOOKING VALUES (133,28,35,15, SYSDATE-50,'Civil Lines','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (133,133, SYSDATE-50+(8/24),SYSDATE-50+(8/24)+(45/(40*24)), 45,calculate_fare(45, 'Diesel'),calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(45, 0.07, 'Diesel'),(calculate_fare(45, 'Diesel') - calculate_driver_cost(45, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(45, 0.07, 'Diesel')),'Completed',5,'Will book again!');
    INSERT INTO PAYMENT VALUES (133,133, calculate_fare(45, 'Diesel'),'Card',SYSDATE-50);
    INSERT INTO ENERGY_USAGE VALUES (133,133, ROUND(45 * 0.07, 3),SYSDATE-50);

    INSERT INTO BOOKING VALUES (134,43,7,16, SYSDATE-50,'Rajbagh Colony','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (134,134, SYSDATE-50+(11/24),SYSDATE-50+(11/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',4,'Comfortable ride.');
    INSERT INTO PAYMENT VALUES (134,134, calculate_fare(18, 'Electric'),'Cash',SYSDATE-50);
    INSERT INTO ENERGY_USAGE VALUES (134,134, ROUND(18 * 0.2, 3),SYSDATE-50);

    INSERT INTO BOOKING VALUES (135,61,17,17, SYSDATE-50,'Patiala Bus Stand','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (135,135, SYSDATE-50+(14/24),SYSDATE-50+(14/24)+(40/(40*24)), 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(40, 0.08, 'Petrol'),(calculate_fare(40, 'Petrol') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(40, 0.08, 'Petrol')),'Completed',3,'Cab was okay.');
    INSERT INTO PAYMENT VALUES (135,135, calculate_fare(40, 'Petrol'),'UPI',SYSDATE-50);
    INSERT INTO ENERGY_USAGE VALUES (135,135, ROUND(40 * 0.08, 3),SYSDATE-50);

    INSERT INTO BOOKING VALUES (136,74,30,18, SYSDATE-48,'ISBT Patiala','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (136,136, SYSDATE-48+(9/24),SYSDATE-48+(9/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',4,'Driver was pleasant.');
    INSERT INTO PAYMENT VALUES (136,136, calculate_fare(28, 'Diesel'),'UPI',SYSDATE-48);
    INSERT INTO ENERGY_USAGE VALUES (136,136, ROUND(28 * 0.07, 3),SYSDATE-48);

    INSERT INTO BOOKING VALUES (137,81,8,19, SYSDATE-48,'Model Town','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (137,137, SYSDATE-48+(12/24),SYSDATE-48+(12/24)+(60/(40*24)), 60,calculate_fare(60, 'Electric'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(60, 0.2, 'Electric'),(calculate_fare(60, 'Electric') - calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(60, 0.2, 'Electric')),'Completed',5,'Best ride so far!');
    INSERT INTO PAYMENT VALUES (137,137, calculate_fare(60, 'Electric'),'Card',SYSDATE-48);
    INSERT INTO ENERGY_USAGE VALUES (137,137, ROUND(60 * 0.2, 3),SYSDATE-48);

    INSERT INTO BOOKING VALUES (138,93,22,20, SYSDATE-48,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (138,138, SYSDATE-48+(15/24),SYSDATE-48+(15/24)+(48/(40*24)), 48,calculate_fare(48, 'Petrol'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(48, 0.08, 'Petrol'),(calculate_fare(48, 'Petrol') - calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(48, 0.08, 'Petrol')),'Completed',4,'Smooth journey.');
    INSERT INTO PAYMENT VALUES (138,138, calculate_fare(48, 'Petrol'),'Cash',SYSDATE-48);
    INSERT INTO ENERGY_USAGE VALUES (138,138, ROUND(48 * 0.08, 3),SYSDATE-48);

    INSERT INTO BOOKING VALUES (139,105,3,21, SYSDATE-46,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (139,139, SYSDATE-46+(8/24),SYSDATE-46+(8/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',5,'Excellent punctuality.');
    INSERT INTO PAYMENT VALUES (139,139, calculate_fare(22, 'Electric'),'UPI',SYSDATE-46);
    INSERT INTO ENERGY_USAGE VALUES (139,139, ROUND(22 * 0.2, 3),SYSDATE-46);

    INSERT INTO BOOKING VALUES (140,113,29,22, SYSDATE-46,'Patiala Bus Stand','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (140,140, SYSDATE-46+(11/24),SYSDATE-46+(11/24)+(35/(40*24)), 35,calculate_fare(35, 'Diesel'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(35, 0.07, 'Diesel'),(calculate_fare(35, 'Diesel') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(35, 0.07, 'Diesel')),'Completed',4,'Good ride overall.');
    INSERT INTO PAYMENT VALUES (140,140, calculate_fare(35, 'Diesel'),'Card',SYSDATE-46);
    INSERT INTO ENERGY_USAGE VALUES (140,140, ROUND(35 * 0.07, 3),SYSDATE-46);

    INSERT INTO BOOKING VALUES (141,121,24,23, SYSDATE-46,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (141,141, SYSDATE-46+(14/24),SYSDATE-46+(14/24)+(28/(40*24)), 28,calculate_fare(28, 'Petrol'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),calculate_fuel_cost(28, 0.08, 'Petrol'),(calculate_fare(28, 'Petrol') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)) - calculate_fuel_cost(28, 0.08, 'Petrol')),'Completed',3,'Average experience.');
    INSERT INTO PAYMENT VALUES (141,141, calculate_fare(28, 'Petrol'),'UPI',SYSDATE-46);
    INSERT INTO ENERGY_USAGE VALUES (141,141, ROUND(28 * 0.08, 3),SYSDATE-46);

    INSERT INTO BOOKING VALUES (142,132,4,24, SYSDATE-44,'Civil Lines','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (142,142, SYSDATE-44+(9/24),SYSDATE-44+(9/24)+(16/(40*24)), 16,calculate_fare(16, 'Electric'),calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),calculate_fuel_cost(16, 0.2, 'Electric'),(calculate_fare(16, 'Electric') - calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)) - calculate_fuel_cost(16, 0.2, 'Electric')),'Completed',5,'Great driver!');
    INSERT INTO PAYMENT VALUES (142,142, calculate_fare(16, 'Electric'),'Cash',SYSDATE-44);
    INSERT INTO ENERGY_USAGE VALUES (142,142, ROUND(16 * 0.2, 3),SYSDATE-44);

    INSERT INTO BOOKING VALUES (143,137,16,25, SYSDATE-44,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (143,143, SYSDATE-44+(12/24),SYSDATE-44+(12/24)+(40/(40*24)), 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(40, 0.08, 'Petrol'),(calculate_fare(40, 'Petrol') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)) - calculate_fuel_cost(40, 0.08, 'Petrol')),'Completed',4,'Comfortable trip.');
    INSERT INTO PAYMENT VALUES (143,143, calculate_fare(40, 'Petrol'),'UPI',SYSDATE-44);
    INSERT INTO ENERGY_USAGE VALUES (143,143, ROUND(40 * 0.08, 3),SYSDATE-44);

    INSERT INTO BOOKING VALUES (144,141,31,1, SYSDATE-44,'Model Town','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (144,144, SYSDATE-44+(15/24),SYSDATE-44+(15/24)+(55/(40*24)), 55,calculate_fare(55, 'Diesel'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(55, 0.07, 'Diesel'),(calculate_fare(55, 'Diesel') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(55, 0.07, 'Diesel')),'Completed',5,'Wonderful experience.');
    INSERT INTO PAYMENT VALUES (144,144, calculate_fare(55, 'Diesel'),'Card',SYSDATE-44);
    INSERT INTO ENERGY_USAGE VALUES (144,144, ROUND(55 * 0.07, 3),SYSDATE-44);

    INSERT INTO BOOKING VALUES (145,3,9,2, SYSDATE-42,'Patiala Bus Stand','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (145,145, SYSDATE-42+(8/24),SYSDATE-42+(8/24)+(30/(40*24)), 30,calculate_fare(30, 'Electric'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(30, 0.2, 'Electric'),(calculate_fare(30, 'Electric') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(30, 0.2, 'Electric')),'Completed',4,'Reached on time.');
    INSERT INTO PAYMENT VALUES (145,145, calculate_fare(30, 'Electric'),'Cash',SYSDATE-42);
    INSERT INTO ENERGY_USAGE VALUES (145,145, ROUND(30 * 0.2, 3),SYSDATE-42);

    INSERT INTO BOOKING VALUES (146,93,22,3, SYSDATE-42,'ISBT Patiala','Ludhiana Clock Tower','Cancelled');
    INSERT INTO BOOKING VALUES (147,109,17,4, SYSDATE-42,'Civil Lines','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (147,147, SYSDATE-42+(12/24),SYSDATE-42+(12/24)+(22/(40*24)), 22,calculate_fare(22, 'Petrol'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(22, 0.08, 'Petrol'),(calculate_fare(22, 'Petrol') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(22, 0.08, 'Petrol')),'Completed',5,'Driver was very professional.');
    INSERT INTO PAYMENT VALUES (147,147, calculate_fare(22, 'Petrol'),'UPI',SYSDATE-42);
    INSERT INTO ENERGY_USAGE VALUES (147,147, ROUND(22 * 0.08, 3),SYSDATE-42);

    INSERT INTO BOOKING VALUES (148,117,35,5, SYSDATE-42,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (148,148, SYSDATE-42+(15/24),SYSDATE-42+(15/24)+(18/(40*24)), 18,calculate_fare(18, 'Diesel'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(18, 0.07, 'Diesel'),(calculate_fare(18, 'Diesel') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(18, 0.07, 'Diesel')),'Completed',4,'Good service.');
    INSERT INTO PAYMENT VALUES (148,148, calculate_fare(18, 'Diesel'),'UPI',SYSDATE-42);
    INSERT INTO ENERGY_USAGE VALUES (148,148, ROUND(18 * 0.07, 3),SYSDATE-42);

    INSERT INTO BOOKING VALUES (149,122,5,6, SYSDATE-39,'ISBT Patiala','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (149,149, SYSDATE-39+(8/24),SYSDATE-39+(8/24)+(44/(40*24)), 44,calculate_fare(44, 'Electric'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(44, 0.2, 'Electric'),(calculate_fare(44, 'Electric') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(44, 0.2, 'Electric')),'Completed',5,'Exceptional experience!');
    INSERT INTO PAYMENT VALUES (149,149, calculate_fare(44, 'Electric'),'Card',SYSDATE-39);
    INSERT INTO ENERGY_USAGE VALUES (149,149, ROUND(44 * 0.2, 3),SYSDATE-39);

    INSERT INTO BOOKING VALUES (150,127,26,7, SYSDATE-39,'Model Town','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (150,150, SYSDATE-39+(11/24),SYSDATE-39+(11/24)+(36/(40*24)), 36,calculate_fare(36, 'Petrol'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(36, 0.08, 'Petrol'),(calculate_fare(36, 'Petrol') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(36, 0.08, 'Petrol')),'Completed',4,'Driver knew route well.');
    INSERT INTO PAYMENT VALUES (150,150, calculate_fare(36, 'Petrol'),'Cash',SYSDATE-39);
    INSERT INTO ENERGY_USAGE VALUES (150,150, ROUND(36 * 0.08, 3),SYSDATE-39);

    INSERT INTO BOOKING VALUES (151,133,37,8, SYSDATE-39,'Patiala Bus Stand','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (151,151, SYSDATE-39+(14/24),SYSDATE-39+(14/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',3,'Trip was fine.');
    INSERT INTO PAYMENT VALUES (151,151, calculate_fare(28, 'Diesel'),'UPI',SYSDATE-39);
    INSERT INTO ENERGY_USAGE VALUES (151,151, ROUND(28 * 0.07, 3),SYSDATE-39);

    INSERT INTO BOOKING VALUES (152,136,1,9, SYSDATE-37,'Civil Lines','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (152,152, SYSDATE-37+(9/24),SYSDATE-37+(9/24)+(20/(40*24)), 20,calculate_fare(20, 'Electric'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(20, 0.2, 'Electric'),(calculate_fare(20, 'Electric') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(20, 0.2, 'Electric')),'Completed',5,'Will recommend!');
    INSERT INTO PAYMENT VALUES (152,152, calculate_fare(20, 'Electric'),'UPI',SYSDATE-37);
    INSERT INTO ENERGY_USAGE VALUES (152,152, ROUND(20 * 0.2, 3),SYSDATE-37);

    INSERT INTO BOOKING VALUES (153,142,18,10, SYSDATE-37,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (153,153, SYSDATE-37+(12/24),SYSDATE-37+(12/24)+(32/(40*24)), 32,calculate_fare(32, 'Petrol'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(32, 0.08, 'Petrol'),(calculate_fare(32, 'Petrol') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(32, 0.08, 'Petrol')),'Completed',4,'Comfortable journey.');
    INSERT INTO PAYMENT VALUES (153,153, calculate_fare(32, 'Petrol'),'Card',SYSDATE-37);
    INSERT INTO ENERGY_USAGE VALUES (153,153, ROUND(32 * 0.08, 3),SYSDATE-37);

    INSERT INTO BOOKING VALUES (154,144,29,11, SYSDATE-37,'Rajbagh Colony','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (154,154, SYSDATE-37+(15/24),SYSDATE-37+(15/24)+(50/(40*24)), 50,calculate_fare(50, 'Diesel'),calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(50, 0.07, 'Diesel'),(calculate_fare(50, 'Diesel') - calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(50, 0.07, 'Diesel')),'Completed',5,'Excellent driver!');
    INSERT INTO PAYMENT VALUES (154,154, calculate_fare(50, 'Diesel'),'Cash',SYSDATE-37);
    INSERT INTO ENERGY_USAGE VALUES (154,154, ROUND(50 * 0.07, 3),SYSDATE-37);

    INSERT INTO BOOKING VALUES (155,6,2,12, SYSDATE-35,'Patiala Bus Stand','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (155,155, SYSDATE-35+(8/24),SYSDATE-35+(8/24)+(58/(40*24)), 58,calculate_fare(58, 'Electric'),calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(58, 0.2, 'Electric'),(calculate_fare(58, 'Electric') - calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(58, 0.2, 'Electric')),'Completed',4,'Great trip!');
    INSERT INTO PAYMENT VALUES (155,155, calculate_fare(58, 'Electric'),'UPI',SYSDATE-35);
    INSERT INTO ENERGY_USAGE VALUES (155,155, ROUND(58 * 0.2, 3),SYSDATE-35);

    INSERT INTO BOOKING VALUES (156,17,24,13, SYSDATE-35,'Model Town','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (156,156, SYSDATE-35+(11/24),SYSDATE-35+(11/24)+(24/(40*24)), 24,calculate_fare(24, 'Petrol'),calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(24, 0.08, 'Petrol'),(calculate_fare(24, 'Petrol') - calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(24, 0.08, 'Petrol')),'Completed',4,'Smooth and quick.');
    INSERT INTO PAYMENT VALUES (156,156, calculate_fare(24, 'Petrol'),'Card',SYSDATE-35);
    INSERT INTO ENERGY_USAGE VALUES (156,156, ROUND(24 * 0.08, 3),SYSDATE-35);

    INSERT INTO BOOKING VALUES (157,32,38,14, SYSDATE-35,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (157,157, SYSDATE-35+(14/24),SYSDATE-35+(14/24)+(40/(40*24)), 40,calculate_fare(40, 'Diesel'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(40, 0.07, 'Diesel'),(calculate_fare(40, 'Diesel') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(40, 0.07, 'Diesel')),'Completed',3,'Average ride.');
    INSERT INTO PAYMENT VALUES (157,157, calculate_fare(40, 'Diesel'),'UPI',SYSDATE-35);
    INSERT INTO ENERGY_USAGE VALUES (157,157, ROUND(40 * 0.07, 3),SYSDATE-35);

    INSERT INTO BOOKING VALUES (158,47,10,15, SYSDATE-33,'Civil Lines','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (158,158, SYSDATE-33+(9/24),SYSDATE-33+(9/24)+(26/(40*24)), 26,calculate_fare(26, 'Electric'),calculate_driver_cost(26, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(26, 0.2, 'Electric'),(calculate_fare(26, 'Electric') - calculate_driver_cost(26, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(26, 0.2, 'Electric')),'Completed',5,'Love this service!');
    INSERT INTO PAYMENT VALUES (158,158, calculate_fare(26, 'Electric'),'Cash',SYSDATE-33);
    INSERT INTO ENERGY_USAGE VALUES (158,158, ROUND(26 * 0.2, 3),SYSDATE-33);

    INSERT INTO BOOKING VALUES (159,64,21,16, SYSDATE-33,'Rajbagh Colony','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (159,159, SYSDATE-33+(12/24),SYSDATE-33+(12/24)+(34/(40*24)), 34,calculate_fare(34, 'Petrol'),calculate_driver_cost(34, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(34, 0.08, 'Petrol'),(calculate_fare(34, 'Petrol') - calculate_driver_cost(34, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(34, 0.08, 'Petrol')),'Completed',4,'Driver was polite.');
    INSERT INTO PAYMENT VALUES (159,159, calculate_fare(34, 'Petrol'),'UPI',SYSDATE-33);
    INSERT INTO ENERGY_USAGE VALUES (159,159, ROUND(34 * 0.08, 3),SYSDATE-33);

    INSERT INTO BOOKING VALUES (160,82,39,17, SYSDATE-33,'Patiala Bus Stand','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (160,160, SYSDATE-33+(15/24),SYSDATE-33+(15/24)+(22/(40*24)), 22,calculate_fare(22, 'Diesel'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(22, 0.07, 'Diesel'),(calculate_fare(22, 'Diesel') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(22, 0.07, 'Diesel')),'Completed',5,'Excellent service!');
    INSERT INTO PAYMENT VALUES (160,160, calculate_fare(22, 'Diesel'),'Card',SYSDATE-33);
    INSERT INTO ENERGY_USAGE VALUES (160,160, ROUND(22 * 0.07, 3),SYSDATE-33);

    INSERT INTO BOOKING VALUES (161,92,6,18, SYSDATE-31,'ISBT Patiala','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (161,161, SYSDATE-31+(8/24),SYSDATE-31+(8/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',4,'Good trip.');
    INSERT INTO PAYMENT VALUES (161,161, calculate_fare(18, 'Electric'),'Cash',SYSDATE-31);
    INSERT INTO ENERGY_USAGE VALUES (161,161, ROUND(18 * 0.2, 3),SYSDATE-31);

    INSERT INTO BOOKING VALUES (162,98,24,19, SYSDATE-31,'Civil Lines','Ludhiana Clock Tower','Cancelled');
    INSERT INTO BOOKING VALUES (163,104,32,20, SYSDATE-31,'Rajbagh Colony','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (163,163, SYSDATE-31+(12/24),SYSDATE-31+(12/24)+(48/(40*24)), 48,calculate_fare(48, 'Diesel'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(48, 0.07, 'Diesel'),(calculate_fare(48, 'Diesel') - calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(48, 0.07, 'Diesel')),'Completed',5,'Wonderful driver!');
    INSERT INTO PAYMENT VALUES (163,163, calculate_fare(48, 'Diesel'),'UPI',SYSDATE-31);
    INSERT INTO ENERGY_USAGE VALUES (163,163, ROUND(48 * 0.07, 3),SYSDATE-31);

    INSERT INTO BOOKING VALUES (164,108,15,21, SYSDATE-29,'Model Town','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (164,164, SYSDATE-29+(9/24),SYSDATE-29+(9/24)+(35/(40*24)), 35,calculate_fare(35, 'Electric'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(35, 0.2, 'Electric'),(calculate_fare(35, 'Electric') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(35, 0.2, 'Electric')),'Completed',4,'Comfortable ride.');
    INSERT INTO PAYMENT VALUES (164,164, calculate_fare(35, 'Electric'),'UPI',SYSDATE-29);
    INSERT INTO ENERGY_USAGE VALUES (164,164, ROUND(35 * 0.2, 3),SYSDATE-29);

    INSERT INTO BOOKING VALUES (165,116,26,22, SYSDATE-29,'Patiala Bus Stand','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (165,165, SYSDATE-29+(12/24),SYSDATE-29+(12/24)+(42/(40*24)), 42,calculate_fare(42, 'Petrol'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(42, 0.08, 'Petrol'),(calculate_fare(42, 'Petrol') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(42, 0.08, 'Petrol')),'Completed',3,'Okay experience.');
    INSERT INTO PAYMENT VALUES (165,165, calculate_fare(42, 'Petrol'),'Card',SYSDATE-29);
    INSERT INTO ENERGY_USAGE VALUES (165,165, ROUND(42 * 0.08, 3),SYSDATE-29);

    INSERT INTO BOOKING VALUES (166,123,37,23, SYSDATE-29,'ISBT Patiala','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (166,166, SYSDATE-29+(15/24),SYSDATE-29+(15/24)+(30/(40*24)), 30,calculate_fare(30, 'Diesel'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),calculate_fuel_cost(30, 0.07, 'Diesel'),(calculate_fare(30, 'Diesel') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)) - calculate_fuel_cost(30, 0.07, 'Diesel')),'Completed',5,'Excellent ride!');
    INSERT INTO PAYMENT VALUES (166,166, calculate_fare(30, 'Diesel'),'Cash',SYSDATE-29);
    INSERT INTO ENERGY_USAGE VALUES (166,166, ROUND(30 * 0.07, 3),SYSDATE-29);

    INSERT INTO BOOKING VALUES (167,126,3,24, SYSDATE-27,'Civil Lines','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (167,167, SYSDATE-27+(8/24),SYSDATE-27+(8/24)+(20/(40*24)), 20,calculate_fare(20, 'Electric'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),calculate_fuel_cost(20, 0.2, 'Electric'),(calculate_fare(20, 'Electric') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)) - calculate_fuel_cost(20, 0.2, 'Electric')),'Completed',4,'Good service as always.');
    INSERT INTO PAYMENT VALUES (167,167, calculate_fare(20, 'Electric'),'UPI',SYSDATE-27);
    INSERT INTO ENERGY_USAGE VALUES (167,167, ROUND(20 * 0.2, 3),SYSDATE-27);

    INSERT INTO BOOKING VALUES (168,134,18,25, SYSDATE-27,'Rajbagh Colony','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (168,168, SYSDATE-27+(11/24),SYSDATE-27+(11/24)+(38/(40*24)), 38,calculate_fare(38, 'Petrol'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(38, 0.08, 'Petrol'),(calculate_fare(38, 'Petrol') - calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)) - calculate_fuel_cost(38, 0.08, 'Petrol')),'Completed',4,'Smooth experience.');
    INSERT INTO PAYMENT VALUES (168,168, calculate_fare(38, 'Petrol'),'UPI',SYSDATE-27);
    INSERT INTO ENERGY_USAGE VALUES (168,168, ROUND(38 * 0.08, 3),SYSDATE-27);

    INSERT INTO BOOKING VALUES (169,139,29,1, SYSDATE-27,'Model Town','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (169,169, SYSDATE-27+(14/24),SYSDATE-27+(14/24)+(55/(40*24)), 55,calculate_fare(55, 'Diesel'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(55, 0.07, 'Diesel'),(calculate_fare(55, 'Diesel') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(55, 0.07, 'Diesel')),'Completed',5,'Very professional driver!');
    INSERT INTO PAYMENT VALUES (169,169, calculate_fare(55, 'Diesel'),'Card',SYSDATE-27);
    INSERT INTO ENERGY_USAGE VALUES (169,169, ROUND(55 * 0.07, 3),SYSDATE-27);

    INSERT INTO BOOKING VALUES (170,147,7,2, SYSDATE-25,'Patiala Bus Stand','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (170,170, SYSDATE-25+(9/24),SYSDATE-25+(9/24)+(46/(40*24)), 46,calculate_fare(46, 'Electric'),calculate_driver_cost(46, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(46, 0.2, 'Electric'),(calculate_fare(46, 'Electric') - calculate_driver_cost(46, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)) - calculate_fuel_cost(46, 0.2, 'Electric')),'Completed',4,'Will book again.');
    INSERT INTO PAYMENT VALUES (170,170, calculate_fare(46, 'Electric'),'Cash',SYSDATE-25);
    INSERT INTO ENERGY_USAGE VALUES (170,170, ROUND(46 * 0.2, 3),SYSDATE-25);

    INSERT INTO BOOKING VALUES (171,10,23,3, SYSDATE-25,'ISBT Patiala','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (171,171, SYSDATE-25+(12/24),SYSDATE-25+(12/24)+(28/(40*24)), 28,calculate_fare(28, 'Petrol'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(28, 0.08, 'Petrol'),(calculate_fare(28, 'Petrol') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(28, 0.08, 'Petrol')),'Completed',5,'Excellent punctuality!');
    INSERT INTO PAYMENT VALUES (171,171, calculate_fare(28, 'Petrol'),'UPI',SYSDATE-25);
    INSERT INTO ENERGY_USAGE VALUES (171,171, ROUND(28 * 0.08, 3),SYSDATE-25);

    INSERT INTO BOOKING VALUES (172,20,35,4, SYSDATE-25,'Civil Lines','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (172,172, SYSDATE-25+(15/24),SYSDATE-25+(15/24)+(36/(40*24)), 36,calculate_fare(36, 'Diesel'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(36, 0.07, 'Diesel'),(calculate_fare(36, 'Diesel') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(36, 0.07, 'Diesel')),'Completed',3,'Average, nothing special.');
    INSERT INTO PAYMENT VALUES (172,172, calculate_fare(36, 'Diesel'),'Card',SYSDATE-25);
    INSERT INTO ENERGY_USAGE VALUES (172,172, ROUND(36 * 0.07, 3),SYSDATE-25);

    INSERT INTO BOOKING VALUES (173,35,1,5, SYSDATE-23,'Rajbagh Colony','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (173,173, SYSDATE-23+(8/24),SYSDATE-23+(8/24)+(16/(40*24)), 16,calculate_fare(16, 'Electric'),calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(16, 0.2, 'Electric'),(calculate_fare(16, 'Electric') - calculate_driver_cost(16, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)) - calculate_fuel_cost(16, 0.2, 'Electric')),'Completed',5,'Great driver!');
    INSERT INTO PAYMENT VALUES (173,173, calculate_fare(16, 'Electric'),'UPI',SYSDATE-23);
    INSERT INTO ENERGY_USAGE VALUES (173,173, ROUND(16 * 0.2, 3),SYSDATE-23);

    INSERT INTO BOOKING VALUES (174,46,19,6, SYSDATE-23,'Model Town','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (174,174, SYSDATE-23+(11/24),SYSDATE-23+(11/24)+(30/(40*24)), 30,calculate_fare(30, 'Petrol'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(30, 0.08, 'Petrol'),(calculate_fare(30, 'Petrol') - calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(30, 0.08, 'Petrol')),'Completed',4,'Decent ride.');
    INSERT INTO PAYMENT VALUES (174,174, calculate_fare(30, 'Petrol'),'Cash',SYSDATE-23);
    INSERT INTO ENERGY_USAGE VALUES (174,174, ROUND(30 * 0.08, 3),SYSDATE-23);

    INSERT INTO BOOKING VALUES (175,57,37,7, SYSDATE-23,'Patiala Bus Stand','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (175,175, SYSDATE-23+(14/24),SYSDATE-23+(14/24)+(42/(40*24)), 42,calculate_fare(42, 'Diesel'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(42, 0.07, 'Diesel'),(calculate_fare(42, 'Diesel') - calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)) - calculate_fuel_cost(42, 0.07, 'Diesel')),'Completed',5,'Loved the experience!');
    INSERT INTO PAYMENT VALUES (175,175, calculate_fare(42, 'Diesel'),'UPI',SYSDATE-23);
    INSERT INTO ENERGY_USAGE VALUES (175,175, ROUND(42 * 0.07, 3),SYSDATE-23);

    INSERT INTO BOOKING VALUES (176,68,4,8, SYSDATE-21,'ISBT Patiala','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (176,176, SYSDATE-21+(9/24),SYSDATE-21+(9/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',4,'Driver was on time.');
    INSERT INTO PAYMENT VALUES (176,176, calculate_fare(22, 'Electric'),'Card',SYSDATE-21);
    INSERT INTO ENERGY_USAGE VALUES (176,176, ROUND(22 * 0.2, 3),SYSDATE-21);

    INSERT INTO BOOKING VALUES (177,79,22,9, SYSDATE-21,'Civil Lines','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (177,177, SYSDATE-21+(12/24),SYSDATE-21+(12/24)+(48/(40*24)), 48,calculate_fare(48, 'Petrol'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(48, 0.08, 'Petrol'),(calculate_fare(48, 'Petrol') - calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)) - calculate_fuel_cost(48, 0.08, 'Petrol')),'Completed',3,'Could improve.');
    INSERT INTO PAYMENT VALUES (177,177, calculate_fare(48, 'Petrol'),'Cash',SYSDATE-21);
    INSERT INTO ENERGY_USAGE VALUES (177,177, ROUND(48 * 0.08, 3),SYSDATE-21);

    INSERT INTO BOOKING VALUES (178,87,31,10, SYSDATE-21,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (178,178, SYSDATE-21+(15/24),SYSDATE-21+(15/24)+(35/(40*24)), 35,calculate_fare(35, 'Diesel'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(35, 0.07, 'Diesel'),(calculate_fare(35, 'Diesel') - calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(35, 0.07, 'Diesel')),'Completed',5,'Wonderful experience!');
    INSERT INTO PAYMENT VALUES (178,178, calculate_fare(35, 'Diesel'),'UPI',SYSDATE-21);
    INSERT INTO ENERGY_USAGE VALUES (178,178, ROUND(35 * 0.07, 3),SYSDATE-21);

    INSERT INTO BOOKING VALUES (179,94,8,11, SYSDATE-19,'Model Town','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (179,179, SYSDATE-19+(8/24),SYSDATE-19+(8/24)+(25/(40*24)), 25,calculate_fare(25, 'Electric'),calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(25, 0.2, 'Electric'),(calculate_fare(25, 'Electric') - calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)) - calculate_fuel_cost(25, 0.2, 'Electric')),'Completed',4,'Good ride.');
    INSERT INTO PAYMENT VALUES (179,179, calculate_fare(25, 'Electric'),'UPI',SYSDATE-19);
    INSERT INTO ENERGY_USAGE VALUES (179,179, ROUND(25 * 0.2, 3),SYSDATE-19);

    INSERT INTO BOOKING VALUES (180,102,26,12, SYSDATE-19,'Patiala Bus Stand','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (180,180, SYSDATE-19+(11/24),SYSDATE-19+(11/24)+(58/(40*24)), 58,calculate_fare(58, 'Petrol'),calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(58, 0.08, 'Petrol'),(calculate_fare(58, 'Petrol') - calculate_driver_cost(58, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)) - calculate_fuel_cost(58, 0.08, 'Petrol')),'Completed',5,'Will book again!');
    INSERT INTO PAYMENT VALUES (180,180, calculate_fare(58, 'Petrol'),'Card',SYSDATE-19);
    INSERT INTO ENERGY_USAGE VALUES (180,180, ROUND(58 * 0.08, 3),SYSDATE-19);

    INSERT INTO BOOKING VALUES (181,111,40,13, SYSDATE-19,'ISBT Patiala','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (181,181, SYSDATE-19+(14/24),SYSDATE-19+(14/24)+(28/(40*24)), 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(28, 0.07, 'Diesel'),(calculate_fare(28, 'Diesel') - calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)) - calculate_fuel_cost(28, 0.07, 'Diesel')),'Completed',4,'Decent service.');
    INSERT INTO PAYMENT VALUES (181,181, calculate_fare(28, 'Diesel'),'Cash',SYSDATE-19);
    INSERT INTO ENERGY_USAGE VALUES (181,181, ROUND(28 * 0.07, 3),SYSDATE-19);

    INSERT INTO BOOKING VALUES (182,118,5,14, SYSDATE-17,'Civil Lines','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (182,182, SYSDATE-17+(9/24),SYSDATE-17+(9/24)+(14/(40*24)), 14,calculate_fare(14, 'Electric'),calculate_driver_cost(14, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(14, 0.2, 'Electric'),(calculate_fare(14, 'Electric') - calculate_driver_cost(14, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)) - calculate_fuel_cost(14, 0.2, 'Electric')),'Completed',5,'Excellent driver!');
    INSERT INTO PAYMENT VALUES (182,182, calculate_fare(14, 'Electric'),'UPI',SYSDATE-17);
    INSERT INTO ENERGY_USAGE VALUES (182,182, ROUND(14 * 0.2, 3),SYSDATE-17);

    INSERT INTO BOOKING VALUES (183,124,24,15, SYSDATE-17,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (183,183, SYSDATE-17+(12/24),SYSDATE-17+(12/24)+(40/(40*24)), 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(40, 0.08, 'Petrol'),(calculate_fare(40, 'Petrol') - calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)) - calculate_fuel_cost(40, 0.08, 'Petrol')),'Completed',4,'Good experience.');
    INSERT INTO PAYMENT VALUES (183,183, calculate_fare(40, 'Petrol'),'UPI',SYSDATE-17);
    INSERT INTO ENERGY_USAGE VALUES (183,183, ROUND(40 * 0.08, 3),SYSDATE-17);

    INSERT INTO BOOKING VALUES (184,129,30,16, SYSDATE-17,'Model Town','Ludhiana Clock Tower','Completed');
    INSERT INTO TRIP VALUES (184,184, SYSDATE-17+(15/24),SYSDATE-17+(15/24)+(52/(40*24)), 52,calculate_fare(52, 'Diesel'),calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(52, 0.07, 'Diesel'),(calculate_fare(52, 'Diesel') - calculate_driver_cost(52, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)) - calculate_fuel_cost(52, 0.07, 'Diesel')),'Completed',3,'Average ride.');
    INSERT INTO PAYMENT VALUES (184,184, calculate_fare(52, 'Diesel'),'Card',SYSDATE-17);
    INSERT INTO ENERGY_USAGE VALUES (184,184, ROUND(52 * 0.07, 3),SYSDATE-17);

    INSERT INTO BOOKING VALUES (185,135,9,17, SYSDATE-15,'Patiala Bus Stand','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (185,185, SYSDATE-15+(8/24),SYSDATE-15+(8/24)+(36/(40*24)), 36,calculate_fare(36, 'Electric'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(36, 0.2, 'Electric'),(calculate_fare(36, 'Electric') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)) - calculate_fuel_cost(36, 0.2, 'Electric')),'Completed',5,'Best service!');
    INSERT INTO PAYMENT VALUES (185,185, calculate_fare(36, 'Electric'),'Cash',SYSDATE-15);
    INSERT INTO ENERGY_USAGE VALUES (185,185, ROUND(36 * 0.2, 3),SYSDATE-15);

    INSERT INTO BOOKING VALUES (186,45,17,18, SYSDATE-15,'ISBT Patiala','Ropar City Centre','Completed');
    INSERT INTO TRIP VALUES (186,186, SYSDATE-15+(11/24),SYSDATE-15+(11/24)+(24/(40*24)), 24,calculate_fare(24, 'Petrol'),calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(24, 0.08, 'Petrol'),(calculate_fare(24, 'Petrol') - calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)) - calculate_fuel_cost(24, 0.08, 'Petrol')),'Completed',4,'Comfortable journey.');
    INSERT INTO PAYMENT VALUES (186,186, calculate_fare(24, 'Petrol'),'UPI',SYSDATE-15);
    INSERT INTO ENERGY_USAGE VALUES (186,186, ROUND(24 * 0.08, 3),SYSDATE-15);

    INSERT INTO BOOKING VALUES (187,53,35,19, SYSDATE-15,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (187,187, SYSDATE-15+(14/24),SYSDATE-15+(14/24)+(60/(40*24)), 60,calculate_fare(60, 'Diesel'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(60, 0.07, 'Diesel'),(calculate_fare(60, 'Diesel') - calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)) - calculate_fuel_cost(60, 0.07, 'Diesel')),'Completed',5,'Excellent driver!');
    INSERT INTO PAYMENT VALUES (187,187, calculate_fare(60, 'Diesel'),'Card',SYSDATE-15);
    INSERT INTO ENERGY_USAGE VALUES (187,187, ROUND(60 * 0.07, 3),SYSDATE-15);

    INSERT INTO BOOKING VALUES (188,69,2,20, SYSDATE-13,'Rajbagh Colony','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (188,188, SYSDATE-13+(9/24),SYSDATE-13+(9/24)+(20/(40*24)), 20,calculate_fare(20, 'Electric'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(20, 0.2, 'Electric'),(calculate_fare(20, 'Electric') - calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)) - calculate_fuel_cost(20, 0.2, 'Electric')),'Completed',4,'Good trip overall.');
    INSERT INTO PAYMENT VALUES (188,188, calculate_fare(20, 'Electric'),'UPI',SYSDATE-13);
    INSERT INTO ENERGY_USAGE VALUES (188,188, ROUND(20 * 0.2, 3),SYSDATE-13);

    INSERT INTO BOOKING VALUES (189,84,16,21, SYSDATE-13,'Model Town','Sirhind Fort Road','Completed');
    INSERT INTO TRIP VALUES (189,189, SYSDATE-13+(12/24),SYSDATE-13+(12/24)+(32/(40*24)), 32,calculate_fare(32, 'Petrol'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(32, 0.08, 'Petrol'),(calculate_fare(32, 'Petrol') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)) - calculate_fuel_cost(32, 0.08, 'Petrol')),'Completed',5,'Will recommend!');
    INSERT INTO PAYMENT VALUES (189,189, calculate_fare(32, 'Petrol'),'Cash',SYSDATE-13);
    INSERT INTO ENERGY_USAGE VALUES (189,189, ROUND(32 * 0.08, 3),SYSDATE-13);

    INSERT INTO BOOKING VALUES (190,85,32,22, SYSDATE-13,'Patiala Bus Stand','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (190,190, SYSDATE-13+(15/24),SYSDATE-13+(15/24)+(44/(40*24)), 44,calculate_fare(44, 'Diesel'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(44, 0.07, 'Diesel'),(calculate_fare(44, 'Diesel') - calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)) - calculate_fuel_cost(44, 0.07, 'Diesel')),'Completed',4,'Driver was professional.');
    INSERT INTO PAYMENT VALUES (190,190, calculate_fare(44, 'Diesel'),'UPI',SYSDATE-13);
    INSERT INTO ENERGY_USAGE VALUES (190,190, ROUND(44 * 0.07, 3),SYSDATE-13);

    INSERT INTO BOOKING VALUES (191,39,9,1, SYSDATE-11,'ISBT Patiala','Thapar University Gate','Completed');
    INSERT INTO TRIP VALUES (191,191, SYSDATE-11+(8/24),SYSDATE-11+(8/24)+(18/(40*24)), 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(18, 0.2, 'Electric'),(calculate_fare(18, 'Electric') - calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)) - calculate_fuel_cost(18, 0.2, 'Electric')),'Completed',4,'Quick and comfortable ride.');
    INSERT INTO PAYMENT VALUES (191,191, calculate_fare(18, 'Electric'),'Cash',SYSDATE-11);
    INSERT INTO ENERGY_USAGE VALUES (191,191, ROUND(18 * 0.2, 3),SYSDATE-11);

    INSERT INTO BOOKING VALUES (192,72,24,2, SYSDATE-11,'Civil Lines','Mohali Phase 5','Cancelled');
    INSERT INTO BOOKING VALUES (193,96,32,3, SYSDATE-11,'Rajbagh Colony','Chandigarh ISBT 17','Completed');
    INSERT INTO TRIP VALUES (193,193, SYSDATE-11+(14/24),SYSDATE-11+(14/24)+(36/(40*24)), 36,calculate_fare(36, 'Diesel'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(36, 0.07, 'Diesel'),(calculate_fare(36, 'Diesel') - calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)) - calculate_fuel_cost(36, 0.07, 'Diesel')),'Completed',4,'Good experience overall.');
    INSERT INTO PAYMENT VALUES (193,193, calculate_fare(36, 'Diesel'),'Card',SYSDATE-11);
    INSERT INTO ENERGY_USAGE VALUES (193,193, ROUND(36 * 0.07, 3),SYSDATE-11);

    INSERT INTO BOOKING VALUES (194,23,14,4, SYSDATE-10,'Model Town','Fatehgarh Sahib','Completed');
    INSERT INTO TRIP VALUES (194,194, SYSDATE-10+(9/24),SYSDATE-10+(9/24)+(22/(40*24)), 22,calculate_fare(22, 'Electric'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(22, 0.2, 'Electric'),(calculate_fare(22, 'Electric') - calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)) - calculate_fuel_cost(22, 0.2, 'Electric')),'Completed',5,'Smooth and safe trip.');
    INSERT INTO PAYMENT VALUES (194,194, calculate_fare(22, 'Electric'),'UPI',SYSDATE-10);
    INSERT INTO ENERGY_USAGE VALUES (194,194, ROUND(22 * 0.2, 3),SYSDATE-10);

    INSERT INTO BOOKING VALUES (195,49,25,5, SYSDATE-10,'Patiala Bus Stand','Sirhind Fort Road','Cancelled');
    INSERT INTO BOOKING VALUES (196,63,6,6, SYSDATE-11,'Civil Lines','Amritsar Railway Station','Completed');
    INSERT INTO TRIP VALUES (196,196, SYSDATE-11+(8/24),SYSDATE-11+(8/24)+(55/(40*24)), 55,calculate_fare(55, 'Electric'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(55, 0.2, 'Electric'),(calculate_fare(55, 'Electric') - calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)) - calculate_fuel_cost(55, 0.2, 'Electric')),'Completed',5,'Excellent driver, very punctual!');
    INSERT INTO PAYMENT VALUES (196,196, calculate_fare(55, 'Electric'),'UPI',SYSDATE-11);
    INSERT INTO ENERGY_USAGE VALUES (196,196, ROUND(55 * 0.2, 3),SYSDATE-11);

    INSERT INTO BOOKING VALUES (197,71,17,7, SYSDATE-11,'ISBT Patiala','Ropar City Centre','Cancelled');
    INSERT INTO BOOKING VALUES (198,75,3,8, SYSDATE-11,'Rajbagh Colony','Ludhiana Clock Tower','Cancelled');
    INSERT INTO BOOKING VALUES (199,89,21,9, SYSDATE-11,'Model Town','Thapar University Gate','Cancelled');
    INSERT INTO BOOKING VALUES (200,98,4,10, SYSDATE-11,'Patiala Bus Stand','Mohali Phase 5','Completed');
    INSERT INTO TRIP VALUES (200,200, SYSDATE-11+(12/24),SYSDATE-11+(12/24)+(32/(40*24)), 32,calculate_fare(32, 'Electric'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(32, 0.2, 'Electric'),(calculate_fare(32, 'Electric') - calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)) - calculate_fuel_cost(32, 0.2, 'Electric')),'Completed',5,'Very professional driver!');
    INSERT INTO PAYMENT VALUES (200,200, calculate_fare(32, 'Electric'),'UPI',SYSDATE-11);
    INSERT INTO ENERGY_USAGE VALUES (200,200, ROUND(32 * 0.2, 3),SYSDATE-11);

    INSERT INTO BOOKING VALUES (216,120,7,16, SYSDATE+1,'ISBT Patiala','Thapar University Gate','Confirmed');
    INSERT INTO TRIP VALUES (216,216, SYSDATE+1+(8/24),NULL, 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(18, 0.2, 'Electric'),calculate_profit(18,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (217,50,23,14, SYSDATE+1,'Civil Lines','Mohali Phase 5','Confirmed');
    INSERT INTO TRIP VALUES (217,217, SYSDATE+1+(10/24),NULL, 35,calculate_fare(35, 'Petrol'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),calculate_fuel_cost(35, 0.08, 'Petrol'),calculate_profit(35,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=14)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (218,99,32,15, SYSDATE+1,'Rajbagh Colony','Amritsar Railway Station','Confirmed');
    INSERT INTO TRIP VALUES (218,218, SYSDATE+1+(9/24),NULL, 55,calculate_fare(55, 'Diesel'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),calculate_fuel_cost(55, 0.07, 'Diesel'),calculate_profit(55,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=15)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (219,7,9,22, SYSDATE+1,'Model Town','Ludhiana Clock Tower','Confirmed');
    INSERT INTO TRIP VALUES (219,219, SYSDATE+1+(11/24),NULL, 48,calculate_fare(48, 'Electric'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(48, 0.2, 'Electric'),calculate_profit(48,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (220,88,17,6, SYSDATE+1,'NIT Patiala Gate','Chandigarh ISBT 17','Confirmed');
    INSERT INTO TRIP VALUES (220,220, SYSDATE+1+(13/24),NULL, 40,calculate_fare(40, 'Petrol'),calculate_driver_cost(40, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(40, 0.08, 'Petrol'),calculate_profit(40,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (221,1,10,25, SYSDATE+2,'ISBT Patiala','Fatehgarh Sahib','Confirmed');
    INSERT INTO TRIP VALUES (221,221, SYSDATE+2+(9/24),NULL, 30,calculate_fare(30, 'Electric'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),calculate_fuel_cost(30, 0.2, 'Electric'),calculate_profit(30,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=25)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (222,66,21,20, SYSDATE+2,'Civil Lines','Sirhind Fort Road','Confirmed');
    INSERT INTO TRIP VALUES (222,222, SYSDATE+2+(11/24),NULL, 24,calculate_fare(24, 'Petrol'),calculate_driver_cost(24, (SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),calculate_fuel_cost(24, 0.08, 'Petrol'),calculate_profit(24,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=20)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (223,44,29,3, SYSDATE+2,'Rajbagh Colony','Ropar City Centre','Confirmed');
    INSERT INTO TRIP VALUES (223,223, SYSDATE+2+(8/24),NULL, 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(28, 0.07, 'Diesel'),calculate_profit(28,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (224,22,15,11, SYSDATE+2,'Patiala Bus Stand','Mohali Phase 5','Confirmed');
    INSERT INTO TRIP VALUES (224,224, SYSDATE+2+(10/24),NULL, 36,calculate_fare(36, 'Electric'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(36, 0.2, 'Electric'),calculate_profit(36,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (225,55,26,7, SYSDATE+2,'Model Town','Chandigarh ISBT 17','Confirmed');
    INSERT INTO TRIP VALUES (225,225, SYSDATE+2+(14/24),NULL, 42,calculate_fare(42, 'Petrol'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),calculate_fuel_cost(42, 0.08, 'Petrol'),calculate_profit(42,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=7)),'Ongoing',NULL,NULL);

    INSERT INTO BOOKING VALUES (226,7,11,3, SYSDATE+3,'ISBT Patiala','Thapar University Gate','Confirmed');
    INSERT INTO TRIP VALUES (226,226, SYSDATE+3+(8/24),NULL, 18,calculate_fare(18, 'Electric'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(18, 0.2, 'Electric'),calculate_profit(18,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (227,88,24,24, SYSDATE+3,'Civil Lines','Ludhiana Clock Tower','Confirmed');
    INSERT INTO TRIP VALUES (227,227, SYSDATE+3+(10/24),NULL, 48,calculate_fare(48, 'Petrol'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),calculate_fuel_cost(48, 0.08, 'Petrol'),calculate_profit(48,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (228,110,35,5, SYSDATE+3,'Rajbagh Colony','Amritsar Railway Station','Confirmed');
    INSERT INTO TRIP VALUES (228,228, SYSDATE+3+(9/24),NULL, 60,calculate_fare(60, 'Diesel'),calculate_driver_cost(60, (SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),calculate_fuel_cost(60, 0.07, 'Diesel'),calculate_profit(60,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=5)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (229,33,13,13, SYSDATE+3,'Patiala Bus Stand','Sirhind Fort Road','Confirmed');
    INSERT INTO TRIP VALUES (229,229, SYSDATE+3+(11/24),NULL, 35,calculate_fare(35, 'Electric'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),calculate_fuel_cost(35, 0.2, 'Electric'),calculate_profit(35,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=13)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (230,77,22,8, SYSDATE+3,'NIT Patiala Gate','Mohali Phase 5','Confirmed');
    INSERT INTO TRIP VALUES (230,230, SYSDATE+3+(13/24),NULL, 28,calculate_fare(28, 'Petrol'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),calculate_fuel_cost(28, 0.08, 'Petrol'),calculate_profit(28,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=8)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (231,4,14,21, SYSDATE+4,'ISBT Patiala','Chandigarh ISBT 17','Confirmed');
    INSERT INTO TRIP VALUES (231,231, SYSDATE+4+(9/24),NULL, 42,calculate_fare(42, 'Electric'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),calculate_fuel_cost(42, 0.2, 'Electric'),calculate_profit(42,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=21)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (232,25,18,9, SYSDATE+4,'Civil Lines','Ropar City Centre','Confirmed');
    INSERT INTO TRIP VALUES (232,232, SYSDATE+4+(11/24),NULL, 22,calculate_fare(22, 'Petrol'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),calculate_fuel_cost(22, 0.08, 'Petrol'),calculate_profit(22,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=9)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (233,60,31,2, SYSDATE+4,'Rajbagh Colony','Fatehgarh Sahib','Confirmed');
    INSERT INTO TRIP VALUES (233,233, SYSDATE+4+(8/24),NULL, 25,calculate_fare(25, 'Diesel'),calculate_driver_cost(25, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(25, 0.07, 'Diesel'),calculate_profit(25,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (234,80,2,4, SYSDATE+4,'Model Town','Sirhind Fort Road','Confirmed');
    INSERT INTO TRIP VALUES (234,234, SYSDATE+4+(10/24),NULL, 38,calculate_fare(38, 'Electric'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(38, 0.2, 'Electric'),calculate_profit(38,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (235,115,25,16, SYSDATE+4,'Patiala Bus Stand','Ludhiana Clock Tower','Confirmed');
    INSERT INTO TRIP VALUES (235,235, SYSDATE+4+(12/24),NULL, 50,calculate_fare(50, 'Petrol'),calculate_driver_cost(50, (SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),calculate_fuel_cost(50, 0.08, 'Petrol'),calculate_profit(50,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=16)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (236,1,8,19, SYSDATE+5,'ISBT Patiala','Amritsar Railway Station','Confirmed');
    INSERT INTO TRIP VALUES (236,236, SYSDATE+5+(9/24),NULL, 55,calculate_fare(55, 'Electric'),calculate_driver_cost(55, (SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),calculate_fuel_cost(55, 0.2, 'Electric'),calculate_profit(55,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=19)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (237,66,16,17, SYSDATE+5,'Civil Lines','Zirakpur Highway','Confirmed');
    INSERT INTO TRIP VALUES (237,237, SYSDATE+5+(11/24),NULL, 32,calculate_fare(32, 'Petrol'),calculate_driver_cost(32, (SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),calculate_fuel_cost(32, 0.08, 'Petrol'),calculate_profit(32,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=17)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (238,44,37,23, SYSDATE+5,'Rajbagh Colony','Ropar City Centre','Confirmed');
    INSERT INTO TRIP VALUES (238,238, SYSDATE+5+(8/24),NULL, 20,calculate_fare(20, 'Diesel'),calculate_driver_cost(20, (SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),calculate_fuel_cost(20, 0.07, 'Diesel'),calculate_profit(20,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=23)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (239,110,4,18, SYSDATE+5,'Model Town','Chandigarh ISBT 17','Confirmed');
    INSERT INTO TRIP VALUES (239,239, SYSDATE+5+(10/24),NULL, 42,calculate_fare(42, 'Electric'),calculate_driver_cost(42, (SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),calculate_fuel_cost(42, 0.2, 'Electric'),calculate_profit(42,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=18)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (240,33,26,22, SYSDATE+5,'NIT Patiala Gate','Fatehgarh Sahib','Confirmed');
    INSERT INTO TRIP VALUES (240,240, SYSDATE+5+(13/24),NULL, 30,calculate_fare(30, 'Petrol'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(30, 0.08, 'Petrol'),calculate_profit(30,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (241,22,15,11, SYSDATE+6,'ISBT Patiala','Mohali Phase 5','Confirmed');
    INSERT INTO TRIP VALUES (241,241, SYSDATE+6+(9/24),NULL, 35,calculate_fare(35, 'Electric'),calculate_driver_cost(35, (SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),calculate_fuel_cost(35, 0.2, 'Electric'),calculate_profit(35,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=11)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (242,55,23,10, SYSDATE+6,'Civil Lines','Thapar University Gate','Confirmed');
    INSERT INTO TRIP VALUES (242,242, SYSDATE+6+(11/24),NULL, 18,calculate_fare(18, 'Petrol'),calculate_driver_cost(18, (SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),calculate_fuel_cost(18, 0.08, 'Petrol'),calculate_profit(18,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=10)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (243,77,39,24, SYSDATE+6,'Rajbagh Colony','Sirhind Fort Road','Confirmed');
    INSERT INTO TRIP VALUES (243,243, SYSDATE+6+(8/24),NULL, 28,calculate_fare(28, 'Diesel'),calculate_driver_cost(28, (SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),calculate_fuel_cost(28, 0.07, 'Diesel'),calculate_profit(28,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=24)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (244,4,3,12, SYSDATE+6,'Patiala Bus Stand','Ropar City Centre','Confirmed');
    INSERT INTO TRIP VALUES (244,244, SYSDATE+6+(10/24),NULL, 30,calculate_fare(30, 'Electric'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),calculate_fuel_cost(30, 0.2, 'Electric'),calculate_profit(30,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=12)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (245,88,19,6, SYSDATE+6,'Model Town','Ludhiana Clock Tower','Confirmed');
    INSERT INTO TRIP VALUES (245,245, SYSDATE+6+(13/24),NULL, 48,calculate_fare(48, 'Petrol'),calculate_driver_cost(48, (SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),calculate_fuel_cost(48, 0.08, 'Petrol'),calculate_profit(48,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=6)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (246,7,9,22, SYSDATE+7,'ISBT Patiala','Chandigarh ISBT 17','Confirmed');
    INSERT INTO TRIP VALUES (246,246, SYSDATE+7+(9/24),NULL, 44,calculate_fare(44, 'Electric'),calculate_driver_cost(44, (SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),calculate_fuel_cost(44, 0.2, 'Electric'),calculate_profit(44,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=22)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (247,130,24,1, SYSDATE+7,'Civil Lines','Fatehgarh Sahib','Confirmed');
    INSERT INTO TRIP VALUES (247,247, SYSDATE+7+(11/24),NULL, 38,calculate_fare(38, 'Petrol'),calculate_driver_cost(38, (SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),calculate_fuel_cost(38, 0.08, 'Petrol'),calculate_profit(38,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=1)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (248,50,31,2, SYSDATE+7,'Rajbagh Colony','Sirhind Fort Road','Confirmed');
    INSERT INTO TRIP VALUES (248,248, SYSDATE+7+(8/24),NULL, 22,calculate_fare(22, 'Diesel'),calculate_driver_cost(22, (SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),calculate_fuel_cost(22, 0.07, 'Diesel'),calculate_profit(22,'Diesel',0.07,(SELECT cost_per_km FROM DRIVER WHERE driver_id=2)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (249,1,10,3, SYSDATE+7,'Patiala Bus Stand','Mohali Phase 5','Confirmed');
    INSERT INTO TRIP VALUES (249,249, SYSDATE+7+(10/24),NULL, 30,calculate_fare(30, 'Electric'),calculate_driver_cost(30, (SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),calculate_fuel_cost(30, 0.2, 'Electric'),calculate_profit(30,'Electric',0.2,(SELECT cost_per_km FROM DRIVER WHERE driver_id=3)),'Pending',NULL,NULL);

    INSERT INTO BOOKING VALUES (250,66,22,4, SYSDATE+7,'Model Town','Ropar City Centre','Confirmed');
    INSERT INTO TRIP VALUES (250,250, SYSDATE+7+(13/24),NULL, 36,calculate_fare(36, 'Petrol'),calculate_driver_cost(36, (SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),calculate_fuel_cost(36, 0.08, 'Petrol'),calculate_profit(36,'Petrol',0.08,(SELECT cost_per_km FROM DRIVER WHERE driver_id=4)),'Pending',NULL,NULL);

    COMMIT;
END;
/

-- ============================================================
-- SECTION 9: CURSORS
-- ============================================================

-- 9.1  Sustainability Report
--      Loops through all cabs that have completed trips,
--      calculates total energy and CO2, inserts into SUSTAINABILITY_REPORT table.
CREATE OR REPLACE PROCEDURE generate_sustainability_report AS
    CURSOR c_energy IS
        SELECT c.cab_id,
               c.type,
               c.registration_number,
               ROUND(SUM(eu.energy_consumed), 3) AS total_energy
        FROM   CAB c
        JOIN   BOOKING      b  ON c.cab_id      = b.cab_id
        JOIN   TRIP         t  ON b.booking_id  = t.booking_id
        JOIN   ENERGY_USAGE eu ON t.trip_id     = eu.trip_id
        WHERE  t.trip_status = 'Completed'
        GROUP  BY c.cab_id, c.type, c.registration_number
        ORDER  BY c.type, c.cab_id;

    v_co2   NUMBER;
    v_count NUMBER := 0;
BEGIN
    DELETE FROM SUSTAINABILITY_REPORT;  -- refresh on each run

    DBMS_OUTPUT.PUT_LINE(RPAD('=', 66, '='));
    DBMS_OUTPUT.PUT_LINE('   SUSTAINABILITY REPORT — ' || TO_CHAR(SYSDATE,'DD-MON-YYYY HH24:MI'));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 66, '='));
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Cab Reg No.',  18) || RPAD('Type',10) ||
        RPAD('Energy Used',14) || RPAD('CO2 (kg)',12) || 'Eco Friendly?');
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 66, '-'));

    FOR r IN c_energy LOOP
        v_co2 := calculate_carbon(r.total_energy, r.type);
        INSERT INTO SUSTAINABILITY_REPORT
            (report_id, cab_id, total_energy, carbon_emission, report_date)
        VALUES (seq_report.NEXTVAL, r.cab_id, r.total_energy, v_co2, SYSDATE);

        DBMS_OUTPUT.PUT_LINE(
            RPAD(r.registration_number, 18) || RPAD(r.type, 10) ||
            RPAD(r.total_energy, 14)        || RPAD(v_co2, 12) ||
            CASE WHEN v_co2 = 0 THEN 'Yes (Zero Emission)' ELSE 'No' END);

        v_count := v_count + 1;
    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 66, '='));
    DBMS_OUTPUT.PUT_LINE('Total cabs in report: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('Report saved to SUSTAINABILITY_REPORT table.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ERROR generating report: ' || SQLERRM);
END generate_sustainability_report;
/
EXEC generate_sustainability_report;

-- ============================================================
-- SECTION 10:TRIGGERS
-- ============================================================
CREATE OR REPLACE TRIGGER trg_trip_status
AFTER INSERT OR UPDATE OF trip_status ON TRIP
FOR EACH ROW
BEGIN
    IF :NEW.trip_status = 'Ongoing' THEN
        UPDATE CAB
        SET status = 'Busy'
        WHERE cab_id = (
            SELECT cab_id FROM BOOKING WHERE booking_id = :NEW.booking_id
        );
    ELSE
        UPDATE CAB
        SET status = 'Available'
        WHERE cab_id = (
            SELECT cab_id FROM BOOKING WHERE booking_id = :NEW.booking_id
        );
    END IF;
END;
/

-- ============================================================
-- SECTION 11: 30 SELECT QUERIES
-- ============================================================

-- Q1.  All customers (150 total)
SELECT customer_id, name, phone, email, TO_CHAR(registration_date,'DD-MON-YYYY') AS registered_on
FROM CUSTOMER
ORDER BY customer_id;

-- Q2.  All drivers with daily cost and per-km payment rate
SELECT driver_id, name, license_number, phone, daily_cost AS "Daily Salary (Rs)", cost_per_km AS "Pay Per km (Rs)"
FROM DRIVER
ORDER BY driver_id;

-- Q3.  All cabs: type, status, fuel efficiency
SELECT cab_id, registration_number, type, status, fuel_rate_per_km AS "Fuel Rate/km"
FROM CAB
ORDER BY cab_id;

-- Q4.  Fleet inventory summary by cab type and status
SELECT type AS "Cab Type", COUNT(*) AS "Total",
       SUM(CASE WHEN status = 'Available' THEN 1 ELSE 0 END) AS "Available",
       SUM(CASE WHEN status = 'Busy'      THEN 1 ELSE 0 END) AS "Busy"
FROM CAB
GROUP BY type
ORDER BY type;

-- Q5.  All 250 bookings in chronological order 
SELECT b.booking_id,
       TO_CHAR(b.booking_time,'DD-Mon-YYYY HH24:MI') AS booked_at,
       cu.name AS customer,
       d.name AS driver,
       c.registration_number AS cab,
       c.type,
       b.pickup_location,
       b.drop_location,
       b.booking_status
FROM BOOKING b
JOIN CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN DRIVER d ON b.driver_id = d.driver_id
JOIN CAB c ON b.cab_id = c.cab_id
ORDER BY b.booking_id;

-- Q6.  Full trip financial report: all completed trips with cost breakdown
--      NOTE: fare is always >= Rs 100 (minimum fare rule ensures profit > 0)
SELECT t.trip_id,
       b.booking_id,
       cu.name                          AS customer,
       d.name                           AS driver,
       c.type                           AS cab_type,
       d.cost_per_km                    AS "Driver Rs/km",
       t.distance                       AS "km",
       t.fare                           AS "Fare (Rs)",
       t.driver_cost                    AS "Driver Cost (Rs)",
       t.fuel_cost                      AS "Fuel Cost (Rs)",
       t.profit                         AS "Profit (Rs)",
       t.trip_status
FROM   TRIP t
JOIN   BOOKING  b  ON t.booking_id  = b.booking_id
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   DRIVER   d  ON b.driver_id   = d.driver_id
JOIN   CAB      c  ON b.cab_id      = c.cab_id
ORDER  BY t.trip_id;

-- Q7.  All driver reviews stored in TRIP table
SELECT t.trip_id,
       TO_CHAR(t.end_time,'DD-Mon-YYYY') AS trip_date,
       cu.name                           AS customer,
       d.name                            AS driver,
       t.driver_rating                   AS "Stars (1-5)",
       t.review_text                     AS review
FROM   TRIP t
JOIN   BOOKING  b  ON t.booking_id  = b.booking_id
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   DRIVER   d  ON b.driver_id   = d.driver_id
WHERE  t.driver_rating IS NOT NULL
ORDER  BY t.driver_rating DESC, t.trip_id;

-- Q8.  All cancelled bookings
SELECT b.booking_id,
       TO_CHAR(b.booking_time,'DD-Mon-YYYY') AS booked_on,
       cu.name                               AS customer,
       d.name                                AS driver,
       c.registration_number                 AS cab,
       b.pickup_location,
       b.drop_location,
       b.booking_status
FROM   BOOKING b
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   DRIVER   d  ON b.driver_id   = d.driver_id
JOIN   CAB      c  ON b.cab_id      = c.cab_id
WHERE  b.booking_status = 'Cancelled'
ORDER  BY b.booking_id;

-- Q9.  10 Ongoing trips right now
SELECT t.trip_id,
       cu.name                               AS customer,
       d.name                                AS driver,
       c.registration_number                 AS cab,
       c.type,
       b.pickup_location,
       b.drop_location,
       t.distance                            AS "km",
       t.fare                                AS "Est. Fare (Rs)",
       TO_CHAR(t.start_time,'HH24:MI')       AS started_at
FROM   TRIP t
JOIN   BOOKING  b  ON t.booking_id  = b.booking_id
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   DRIVER   d  ON b.driver_id   = d.driver_id
JOIN   CAB      c  ON b.cab_id      = c.cab_id
WHERE  t.trip_status = 'Ongoing'
ORDER  BY t.start_time;

-- Q10. Future (Pending) scheduled trips
SELECT b.booking_id,
       TO_CHAR(b.booking_time,'DD-Mon-YYYY HH24:MI') AS scheduled_for,
       cu.name                                        AS customer,
       d.name                                         AS driver,
       c.registration_number                          AS cab,
       b.pickup_location,
       b.drop_location,
       t.distance                                     AS "Est. km",
       t.fare                                         AS "Est. Fare (Rs)"
FROM   BOOKING b
JOIN   TRIP     t  ON b.booking_id  = t.booking_id
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   DRIVER   d  ON b.driver_id   = d.driver_id
JOIN   CAB      c  ON b.cab_id      = c.cab_id
WHERE  t.trip_status = 'Pending'
ORDER  BY b.booking_time;

-- Q11. Days with multiple bookings (proves multi-booking per day capability)
SELECT TRUNC(b.booking_time)       AS trip_day,
       COUNT(b.booking_id)         AS total_bookings,
       COUNT(DISTINCT b.cab_id)    AS cabs_used,
       COUNT(DISTINCT b.driver_id) AS drivers_on_duty,
       COUNT(DISTINCT b.customer_id) AS unique_customers
FROM   BOOKING b
WHERE  b.booking_status != 'Cancelled'
GROUP  BY TRUNC(b.booking_time)
HAVING COUNT(b.booking_id) > 1
ORDER  BY TRUNC(b.booking_time) DESC;

-- Q12. Overall financial summary by trip status (Completed, Ongoing, Pending)
SELECT t.trip_status                                                    AS "Status",
       COUNT(t.trip_id)                                                 AS "Trips",
       SUM(t.fare)                                                      AS "Total Revenue (Rs)",
       SUM(t.fuel_cost)                                                 AS "Total Fuel Cost (Rs)",
       SUM(t.driver_cost)                                               AS "Total Driver Pay (Rs)",
       SUM(t.profit)                                                    AS "Total Profit (Rs)",
       ROUND(AVG(t.profit), 2)                                          AS "Avg Profit/Trip (Rs)",
       ROUND(SUM(t.profit) / NULLIF(SUM(t.fare), 0) * 100, 2)         AS "Profit Margin %",
       MIN(t.profit)                                                    AS "Min Profit (Rs)",
       MAX(t.profit)                                                    AS "Max Profit (Rs)"
FROM   TRIP t
WHERE  t.trip_status IN ('Completed','Ongoing','Pending')
GROUP  BY t.trip_status
ORDER  BY t.trip_status;

-- Q13. Revenue, costs, and profit grouped by cab type
SELECT c.type                       AS "Cab Type",
       COUNT(t.trip_id)             AS "Trips",
       SUM(t.distance)              AS "Total km",
       SUM(t.fare)                  AS "Revenue (Rs)",
       SUM(t.fuel_cost)             AS "Fuel Cost (Rs)",
       SUM(t.driver_cost)           AS "Driver Pay (Rs)",
       SUM(t.profit)                AS "Profit (Rs)",
       ROUND(AVG(t.profit), 2)      AS "Avg Profit/Trip",
       ROUND(AVG(t.fare), 2)        AS "Avg Fare/Trip"
FROM   TRIP t
JOIN   BOOKING b ON t.booking_id = b.booking_id
JOIN   CAB     c ON b.cab_id     = c.cab_id
WHERE  t.trip_status = 'Completed'
GROUP  BY c.type
ORDER  BY SUM(t.profit) DESC;

-- Q14. Revenue breakdown by payment method
SELECT p.payment_method             AS "Payment Method",
       COUNT(*)                     AS "Transactions",
       SUM(p.amount)                AS "Total (Rs)",
       ROUND(AVG(p.amount), 2)      AS "Avg Amount (Rs)"
FROM   PAYMENT p
GROUP  BY p.payment_method
ORDER  BY SUM(p.amount) DESC;

-- Q15. Profit analysis for all trips (Completed, Ongoing, Pending)
--      All trips should show positive profit (minimum fare = Rs 100 ensures no loss)
SELECT t.trip_id,
       t.trip_status                                     AS "Status",
       c.type                                            AS "Cab Type",
       d.cost_per_km                                     AS "Driver Rs/km",
       t.distance                                        AS "km",
       t.fare                                            AS "Fare (Rs)",
       t.fuel_cost                                       AS "Fuel Cost (Rs)",
       t.driver_cost                                     AS "Driver Cost (Rs)",
       t.profit                                          AS "Profit (Rs)",
       CASE WHEN t.profit > 0 THEN 'PROFIT ✓'
            ELSE 'CHECK'
       END                                               AS result
FROM   TRIP t
JOIN   BOOKING b ON t.booking_id = b.booking_id
JOIN   CAB     c ON b.cab_id     = c.cab_id
JOIN   DRIVER  d ON b.driver_id  = d.driver_id
WHERE  t.trip_status IN ('Completed','Ongoing','Pending')
ORDER  BY t.trip_status, t.profit ASC;

-- Q16. Running cumulative revenue by payment date (Window Function)
SELECT TO_CHAR(TRUNC(p.payment_date),'DD-Mon-YYYY')   AS pay_day,
       SUM(p.amount)                                    AS daily_revenue,
       SUM(SUM(p.amount)) OVER (
           ORDER BY TRUNC(p.payment_date)
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       )                                                AS running_total_revenue
FROM   PAYMENT p
GROUP  BY TRUNC(p.payment_date)
ORDER  BY TRUNC(p.payment_date);

-- Q17. Top 10 customers by total spending (loyalty analysis)
SELECT cu.customer_id,
       cu.name                       AS customer,
       COUNT(b.booking_id)           AS bookings,
       SUM(t.fare)                   AS "Total Spent (Rs)",
       ROUND(AVG(t.fare), 2)         AS "Avg Fare (Rs)"
FROM   BOOKING b
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   TRIP     t  ON b.booking_id  = t.booking_id
WHERE  t.trip_status = 'Completed'
GROUP  BY cu.customer_id, cu.name
ORDER  BY SUM(t.fare) DESC
FETCH FIRST 10 ROWS ONLY;

-- Q18. Repeat customers who made 3 or more bookings
SELECT cu.customer_id,
       cu.name                       AS customer,
       cu.phone,
       COUNT(b.booking_id)           AS total_bookings
FROM   BOOKING b
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
WHERE  b.booking_status != 'Cancelled'
GROUP  BY cu.customer_id, cu.name, cu.phone
HAVING COUNT(b.booking_id) >= 3
ORDER  BY total_bookings DESC;

-- Q19. Customers with no bookings at all (LEFT JOIN + IS NULL)
SELECT cu.customer_id,
       cu.name,
       cu.phone,
       cu.email
FROM   CUSTOMER cu
LEFT   JOIN BOOKING b ON cu.customer_id = b.customer_id
WHERE  b.booking_id IS NULL
ORDER  BY cu.customer_id;

-- Q20. Driver performance report: trips, km, revenue driven, per-km rate, avg rating
SELECT d.driver_id,
       d.name                          AS driver,
       d.cost_per_km                   AS "Pay Rate (Rs/km)",
       d.daily_cost                    AS "Daily Salary (Rs)",
       COUNT(t.trip_id)                AS "Completed Trips",
       NVL(SUM(t.distance), 0)         AS "Total km Driven",
       NVL(SUM(t.fare), 0)             AS "Revenue Generated (Rs)",
       NVL(SUM(t.driver_cost), 0)      AS "Total Driver Pay (Rs)",
       ROUND(AVG(t.driver_rating), 2)  AS "Avg Star Rating"
FROM   DRIVER d
LEFT   JOIN BOOKING b ON d.driver_id  = b.driver_id
LEFT   JOIN TRIP    t ON b.booking_id = t.booking_id
       AND t.trip_status = 'Completed'
GROUP  BY d.driver_id, d.name, d.cost_per_km, d.daily_cost
ORDER  BY NVL(AVG(t.driver_rating), 0) DESC NULLS LAST;

-- Q21. Driver ranking by total km driven (RANK window function)
SELECT d.driver_id,
       d.name                                        AS driver,
       SUM(t.distance)                               AS total_km,
       RANK() OVER (ORDER BY SUM(t.distance) DESC)  AS km_rank
FROM   TRIP t
JOIN   BOOKING b ON t.booking_id = b.booking_id
JOIN   DRIVER  d ON b.driver_id  = d.driver_id
WHERE  t.trip_status = 'Completed'
GROUP  BY d.driver_id, d.name
ORDER  BY km_rank;

-- Q22. Star rating distribution (1★ to 5★ breakdown)
SELECT driver_rating                               AS "Stars",
       COUNT(*)                                    AS "Review Count",
       RPAD('★', driver_rating * 2, '★')              AS visual_rating
FROM   TRIP
WHERE  driver_rating IS NOT NULL
GROUP  BY driver_rating
ORDER  BY driver_rating;

-- Q23. Energy consumption and CO2 emissions by cab type
SELECT c.type                                                              AS "Cab Type",
       COUNT(eu.usage_id)                                                  AS "Trips",
       ROUND(SUM(eu.energy_consumed), 3)                                   AS "Total Energy Used",
       ROUND(AVG(eu.energy_consumed), 3)                                   AS "Avg Energy/Trip",
       ROUND(SUM(calculate_carbon(eu.energy_consumed, c.type)), 3)         AS "Total CO2 (kg)"
FROM   ENERGY_USAGE eu
JOIN   TRIP    t ON eu.trip_id    = t.trip_id
JOIN   BOOKING b ON t.booking_id  = b.booking_id
JOIN   CAB     c ON b.cab_id      = c.cab_id
GROUP  BY c.type
ORDER  BY "Total CO2 (kg)";

-- Q24. Sustainability report with eco-ranking (cleanest cabs first)
SELECT sr.report_id,
       c.registration_number                     AS "Cab",
       c.type,
       sr.total_energy                           AS "Energy Used",
       sr.carbon_emission                        AS "CO2 (kg)",
       RANK() OVER (ORDER BY sr.carbon_emission) AS "Eco Rank"
FROM   SUSTAINABILITY_REPORT sr
JOIN   CAB c ON sr.cab_id = c.cab_id
ORDER  BY "Eco Rank";

-- Q25. Monthly booking trends: total bookings, cancellations, and revenue
SELECT TO_CHAR(b.booking_time,'MON-YYYY')                                   AS "Month",
       COUNT(b.booking_id)                                                   AS "Total Bookings",
       SUM(CASE WHEN b.booking_status = 'Cancelled' THEN 1 ELSE 0 END)     AS "Cancellations",
       SUM(CASE WHEN t.trip_status    = 'Completed' THEN t.fare ELSE 0 END) AS "Revenue (Rs)"
FROM   BOOKING b
LEFT   JOIN TRIP t ON b.booking_id = t.booking_id
GROUP  BY TO_CHAR(b.booking_time,'MON-YYYY')
ORDER  BY MIN(b.booking_time);

-- Q26. Complete end-to-end report: booking → trip → payment → review
SELECT b.booking_id,
       TO_CHAR(b.booking_time,'DD-Mon-YYYY') AS "Date",
       cu.name                               AS "Customer",
       d.name                                AS "Driver",
       d.cost_per_km                         AS "Rs/km",
       c.registration_number                 AS "Cab",
       c.type,
       t.distance                            AS "km",
       t.fare                                AS "Fare",
       t.driver_cost                         AS "Driver Pay",
       t.fuel_cost                           AS "Fuel Cost",
       t.profit                              AS "Profit",
       p.payment_method                      AS "Payment",
       t.driver_rating                       AS "Stars",
       t.review_text                         AS "Review",
       t.trip_status                         AS "Status"
FROM   BOOKING b
JOIN   CUSTOMER    cu ON b.customer_id = cu.customer_id
JOIN   DRIVER      d  ON b.driver_id   = d.driver_id
JOIN   CAB         c  ON b.cab_id      = c.cab_id
JOIN   TRIP        t  ON b.booking_id  = t.booking_id
LEFT   JOIN PAYMENT p ON t.trip_id     = p.trip_id
ORDER  BY b.booking_id;

-- Q27. Trips above average fare AND above average profit (high-value trips)
SELECT t.trip_id,
       cu.name     AS customer,
       c.type,
       t.distance  AS "km",
       t.fare      AS "Fare (Rs)",
       t.profit    AS "Profit (Rs)"
FROM   TRIP t
JOIN   BOOKING  b  ON t.booking_id  = b.booking_id
JOIN   CUSTOMER cu ON b.customer_id = cu.customer_id
JOIN   CAB      c  ON b.cab_id      = c.cab_id
WHERE  t.trip_status = 'Completed'
  AND  t.fare   > (SELECT AVG(fare)   FROM TRIP WHERE trip_status = 'Completed')
  AND  t.profit > (SELECT AVG(profit) FROM TRIP WHERE trip_status = 'Completed')
ORDER  BY t.profit DESC;

-- Q28. Most popular pickup and drop locations (UNION ALL)
SELECT location, location_type, frequency
FROM (
    SELECT pickup_location AS location,
           'Pickup'        AS location_type,
           COUNT(*)        AS frequency
    FROM   BOOKING
    GROUP  BY pickup_location
    UNION ALL
    SELECT drop_location,
           'Drop',
           COUNT(*)
    FROM   BOOKING
    GROUP  BY drop_location
)
ORDER  BY frequency DESC
FETCH FIRST 10 ROWS ONLY;

-- Q29. Cabs that have never been booked (LEFT JOIN IS NULL)
SELECT c.cab_id,
       c.registration_number,
       c.type,
       c.status
FROM   CAB c
LEFT   JOIN BOOKING b ON c.cab_id = b.cab_id
WHERE  b.cab_id IS NULL;

-- Q30. Best-rated driver per cab type using ROW_NUMBER window function
WITH driver_ratings AS (
    SELECT d.driver_id,
           d.name          AS driver,
           d.cost_per_km   AS "Rs/km",
           c.type          AS cab_type,
           ROUND(AVG(t.driver_rating), 2) AS avg_rating,
           COUNT(t.trip_id)               AS trips,
           ROW_NUMBER() OVER (
               PARTITION BY c.type
               ORDER BY AVG(t.driver_rating) DESC NULLS LAST
           ) AS rn
    FROM   DRIVER  d
    JOIN   BOOKING b ON d.driver_id  = b.driver_id
    JOIN   TRIP    t ON b.booking_id = t.booking_id
    JOIN   CAB     c ON b.cab_id     = c.cab_id
    WHERE  t.trip_status    = 'Completed'
      AND  t.driver_rating IS NOT NULL
    GROUP  BY d.driver_id, d.name, d.cost_per_km, c.type
)
SELECT cab_type             AS "Cab Type",
       driver               AS "Best Rated Driver",
       "Rs/km"              AS "Pay Rate (Rs/km)",
       avg_rating           AS "Avg Stars",
       trips                AS "Completed Trips"
FROM   driver_ratings
WHERE  rn = 1
ORDER  BY cab_type;