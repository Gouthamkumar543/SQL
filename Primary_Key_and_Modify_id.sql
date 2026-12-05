CREATE DATABASE demo_db;

USE demo_db;

CREATE TABLE demo_tb(
	id INT,
    name VARCHAR(20)
);

INSERT INTO demo_tb VALUES 
(2,"RAM"),
(3,"SAI");

SELECT * FROM demo_tb;

ALTER TABLE demo_tb
MODIFY COLUMN id INT PRIMARY KEY AUTO_INCREMENT;

INSERT INTO demo_tb (name) VALUES 
("goutham");