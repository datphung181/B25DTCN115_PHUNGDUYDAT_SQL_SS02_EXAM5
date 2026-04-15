CREATE DATABASE users_database;
USE users_database; 

-- xóa table
DROP TABLE users;
DROP TABLE manager_money;
DROP TABLE transaction_history;


CREATE TABLE users(
	id_user INT PRIMARY KEY,
    name_user VARCHAR(100) NOT NULL,
	phone VARCHAR(50) UNIQUE NOT NULL

);


CREATE TABLE manager_money(
	id_account INT AUTO_INCREMENT PRIMARY KEY,
    total_money DECIMAL(18,4) CHECK (total_money >= 0),
    id_user INT,
    FOREIGN KEY (id_user) REFERENCES users(id_user)
);


CREATE TABLE transaction_history(
	id_history INT AUTO_INCREMENT PRIMARY KEY,
    total_money DECIMAL(18,4) CHECK (total_money >= 0),
    money_deposit DECIMAL(18,4) CHECK (money_deposit > 0) DEFAULT 0,
    money_withdrawn DECIMAL(18,4) CHECK (money_withdrawn > 0)  DEFAULT 0,
    payment DECIMAL(18,4) CHECK (payment > 0) DEFAULT 0,
	id_account INT UNIQUE,
    FOREIGN KEY (id_account) REFERENCES manager_money(id_account),
	date_history DATE DEFAULT CURRENT_DATE,
    status TINYINT DEFAULT 1,
	CONSTRAINT chk_withdrawn CHECK ( money_withdrawn <= total_money),
    CONSTRAINT chk_payment CHECK ( payment <= total_money)
);