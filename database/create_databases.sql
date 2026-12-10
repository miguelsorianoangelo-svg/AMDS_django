-- Run this script once in pgAdmin 4 Query Tool while connected to the
-- default 'postgres' database as a PostgreSQL administrator.
-- Replace the password below with a strong password and use the same
-- password in the project's local .env file.

CREATE ROLE amds_admin WITH LOGIN PASSWORD 'SetYourOwnStrongPasswordHere';

CREATE DATABASE amds_students OWNER amds_admin;
CREATE DATABASE amds_teachers OWNER amds_admin;
