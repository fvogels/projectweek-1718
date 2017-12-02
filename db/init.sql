DROP DATABASE IF EXISTS projectweek;

CREATE DATABASE projectweek;

\c projectweek;



CREATE TABLE students (
  student_id     CHAR(8) NOT NULL,
  first_name     TEXT NOT NULL,
  last_name      TEXT NOT NULL,
  password_hash  CHAR(64),
  password_salt  CHAR(16),
  PRIMARY KEY    (student_id)
);

CREATE TABLE submissions (
  submission_id  SERIAL NOT NULL,
  data           TEXT NOT NULL,
  judgment       TEXT,
  student_id     CHAR(8) REFERENCES students(student_id),
  challenge_id   INTEGER NOT NULL,
  timestamp      TIMESTAMP NOT NULL,
  ip_address     VARCHAR(20) NOT NULL,
  PRIMARY KEY    (submission_id)
);


INSERT INTO students VALUES ('r1234567', 'Boaty', 'McBoatface', 'A', 'A');
