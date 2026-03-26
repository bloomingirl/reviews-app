CREATE DATABASE IF NOT EXISTS reviewsdb;
USE reviewsdb;

CREATE TABLE IF NOT EXISTS product (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(80) NOT NULL
);

CREATE TABLE IF NOT EXISTS review (
    id INT PRIMARY KEY AUTO_INCREMENT,
    content VARCHAR(200) NOT NULL,
    product_id INT NOT NULL,
    polarity FLOAT,
    subjectivity FLOAT,
    FOREIGN KEY (product_id) REFERENCES product(id)
);