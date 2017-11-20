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
  submission_id  SERIAL,
  value          TEXT,
  student_id     CHAR(8) REFERENCES students(student_id),
  challenge_id   INTEGER,
  PRIMARY KEY    (submission_id)
);
