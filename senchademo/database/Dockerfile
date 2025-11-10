# Use the official PostgreSQL image as the base image
FROM postgres

# Set environment variables for the PostgreSQL database
#ENV POSTGRES_DB usersdb
ENV POSTGRES_USER postgres
ENV POSTGRES_PASSWORD password@12

# Copy the SQL script to create tables and insert data
COPY init.sql /docker-entrypoint-initdb.d/
RUN pg_createcluster 15 sencha
#CMD service postgresql start && /bin/bash
# Expose the default PostgreSQL port
EXPOSE 5432
