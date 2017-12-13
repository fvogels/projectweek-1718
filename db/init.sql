DROP DATABASE IF EXISTS projectweek;

CREATE DATABASE projectweek;

\c projectweek;


CREATE TYPE submission_status AS ENUM('unjudged', 'judging', 'judged');

CREATE TABLE students (
  student_id     CHAR(8) NOT NULL,
  first_name     TEXT NOT NULL,
  last_name      TEXT NOT NULL,
  password_hash  CHAR(64),
  password_salt  CHAR(16),
  PRIMARY KEY    (student_id)
);

CREATE TABLE challenges (
  challenge_id   INTEGER,
  next_score     INTEGER NOT NULL,
  n_solved       INTEGER NOT NULL DEFAULT 0,
  dirty          BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY    (challenge_id)
);

CREATE TABLE submissions (
  submission_id  SERIAL NOT NULL,
  data           JSON NOT NULL,
  status         submission_status NOT NULL,
  student_id     CHAR(8) REFERENCES students(student_id),
  challenge_id   INTEGER NOT NULL REFERENCES challenges(challenge_id),
  timestamp      TIMESTAMP NOT NULL,
  ip_address     VARCHAR(20) NOT NULL,
  PRIMARY KEY    (submission_id)
);

CREATE TABLE judgments (
  judgment_id    SERIAL NOT NULL,
  student_id     CHAR(8) REFERENCES students(student_id),
  challenge_id   INTEGER NOT NULL REFERENCES challenges(challenge_id),
  data           JSON NOT NULL,
  score          INTEGER,
  PRIMARY KEY    (judgment_id),
  CONSTRAINT unique_judgment UNIQUE(student_id, challenge_id)
);

INSERT INTO students VALUES ('r1234567', 'Boaty', 'McBoatface', 'A', 'A');
