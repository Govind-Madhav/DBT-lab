-- Experiment 12: NoSQL Exercise (Hive & OrientDB)

-- 12a. HIVE (HiveQL)
/*
-- Database Operations
CREATE DATABASE IF NOT EXISTS lab_hive_db;
USE lab_hive_db;
it_department_viewit_department_view
-- Table with Partitioning
CREATE TABLE IF NOT EXISTS student_logs (
    student_id INT,
    action STRING,
    log_time TIMESTAMP
)
PARTITIONED BY (log_date STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

-- Loading data example
-- LOAD DATA LOCAL INPATH '/tmp/logs.csv' INTO TABLE student_logs PARTITION (log_date='2023-10-01');

-- Query
SELECT * FROM student_logs WHERE log_date = '2023-10-01';
*/

-- 12b. OrientDB (Graph Database Features)
/*
-- OrientDB uses a SQL-like syntax for Graph operations
CREATE CLASS Person EXTENDS V;
CREATE PROPERTY Person.name STRING;

CREATE CLASS Follows EXTENDS E;

-- Create Vertices
CREATE VERTEX Person SET name = 'Luca';
CREATE VERTEX Person SET name = 'Mark';

-- Create Edge (Graph Relationship)
CREATE EDGE Follows FROM (SELECT FROM Person WHERE name = 'Luca') TO (SELECT FROM Person WHERE name = 'Mark');

-- Query Graph
SELECT expand(out('Follows')) FROM Person WHERE name = 'Luca';
*/
