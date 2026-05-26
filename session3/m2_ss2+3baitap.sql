CREATE DATABASE m2_baitap;

USE m2_baitap;

-- session2_bai1
CREATE TABLE ss2_bai1_students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    gender ENUM('Male', 'Female')
);


-- session2_bai2
CREATE TABLE ss2_bai2_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);


-- session2_bai3
CREATE TABLE ss2_bai3_students_constraint (
	student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK(age >= 18)
);


-- session2_bai4
CREATE TABLE ss2_bai4_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    matkhau VARCHAR(255) NOT NULL,
    trangthai VARCHAR(10) DEFAULT 'ACTIVE',
    CHECK (trangthai IN ('ACTIVE', 'INACTIVE'))
);


-- session2_bai5
CREATE TABLE ss2_bai5_classes (
	Ma_lop INT PRIMARY KEY,
    Ten_lop VARCHAR(100) NOT NULL,
    Nam_lop VARCHAR(20) NOT NULL    
);

CREATE TABLE ss2_bai5_students (
	Ma_Sv INT PRIMARY KEY,
    Ten_Sv VARCHAR(100) NOT NULL,
    Ngay_sinh DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    Malop INT NOT NULL,
    FOREIGN KEY (Malop) REFERENCES ss2_bai5_classes (Ma_lop)
);


-- session2_bai6
CREATE TABLE ss2_bai6_orders (
	order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    trangthai VARCHAR(20) NOT NULL
);

CREATE TABLE ss2_bai6_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);


CREATE TABLE ss2_bai6_order_items (
    Ma_sp INT,
    Ma_hang INT,
    quantity INT NOT NULL,
    PRIMARY KEY (Ma_sp, Ma_hang),
    FOREIGN KEY (Ma_sp) REFERENCES ss2_bai6_orders(order_id),
    FOREIGN KEY (Ma_hang) REFERENCES ss2_bai6_products(product_id)
);



-- session3_bai1
CREATE TABLE ss3_bai1_classes (
    Ma_lop INT PRIMARY KEY,
    Ten_lop VARCHAR(100) NOT NULL,
    Nam_lop VARCHAR(20) NOT NULL    
);

CREATE TABLE ss3_bai1_students (
    Ma_Sv INT PRIMARY KEY,
    Ten_Sv VARCHAR(100) NOT NULL,
    Ngay_sinh DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    Malop INT NOT NULL,
    FOREIGN KEY (Malop) REFERENCES ss3_bai1_classes (Ma_lop)
);

-- session3_bai2
CREATE TABLE ss3_bai2_books (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(200),
    author VARCHAR(100)
);

CREATE TABLE ss3_bai2_readers (
    reader_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE ss3_bai2_muon (
    muon_id INT PRIMARY KEY,
    book_id INT,
    reader_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES ss3_bai2_books(book_id),
    FOREIGN KEY (reader_id) REFERENCES ss3_bai2_readers(reader_id)
);

ALTER TABLE ss3_bai2_muon 
MODIFY borrow_date DATE NOT NULL;


-- session3_bai3
CREATE TABLE ss3_bai3_orders (
	order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    trangthai VARCHAR(20) NOT NULL
);

CREATE TABLE ss3_bai3_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);


CREATE TABLE ss3_bai3_order_items (
    Ma_sp INT,
    Ma_hang INT,
    quantity INT NOT NULL,
    PRIMARY KEY (Ma_sp, Ma_hang),
    FOREIGN KEY (Ma_sp) REFERENCES ss2_bai6_orders(order_id),
    FOREIGN KEY (Ma_hang) REFERENCES ss2_bai6_products(product_id)
);


-- session3_bai4
CREATE TABLE ss3_bai4_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    pass VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    trangthai VARCHAR(10) DEFAULT 'ACTIVE'
);

ALTER TABLE ss3_bai4_users
ADD CHECK (trangthai IN ('ACTIVE', 'INACTIVE'));


DROP TABLE ss3_bai4_users;


-- session3_bai5
CREATE TABLE ss3_bai5_teachers (
	teacher_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE ss3_bai5_courses (
	course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    mota TEXT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    teacher_id INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES ss3_bai5_teachers(teacher_id)
);


CREATE TABLE ss3_bai5_students (
	student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE ss3_bai5_trunggian (
	student_id INT,
    course_id INT,
    PRIMARY KEY (student_id,course_id),
    FOREIGN KEY (student_id) REFERENCES ss3_bai5_students(student_id),
    FOREIGN KEY (course_id) REFERENCES ss3_bai5_courses(course_id)
);

ALTER TABLE ss3_bai5_courses
ADD CHECK(price > 0);

DROP TABLE ss3_bai5_trunggian;
















