-- Create the database 'usersdb'
CREATE DATABASE usersdb;

-- Connect to the database 'usersdb'
\c usersdb

CREATE SEQUENCE testcontent_id_seq;

CREATE TABLE testcontent (
    test_id TEXT DEFAULT ('test_' || nextval('testcontent_id_seq')),
    test_name TEXT,
    test_content TEXT,
    test_time INTEGER,
    PRIMARY KEY (test_id)
);

CREATE SEQUENCE user_id_seq START 1;

CREATE TABLE Users (
    User_ID TEXT DEFAULT ('user_' || nextval('user_id_seq')),
    User_Name VARCHAR(255),
    Email VARCHAR(255),
    Password VARCHAR(255),
    User_Role VARCHAR(255),
    test_id VARCHAR(255),
    test_name TEXT,
    test_response TEXT,
    feedback TEXT,
    time_remaining INTEGER,
    total_timespend INTEGER,
    final_submission BOOLEAN,
    current_question_no INTEGER,
    PRIMARY KEY (Email),
    CONSTRAINT fk_test_id
        FOREIGN KEY (test_id)
        REFERENCES testcontent (test_id)
        ON DELETE SET NULL
);

CREATE TABLE adminrole (
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    PRIMARY KEY (email)
);

INSERT INTO adminrole (email, password, role)
VALUES ('superadmin@celestialsys.com', 'password123', 'super_admin');
