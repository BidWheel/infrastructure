\getenv password db_password

-- Create database user if it does not exist
SELECT format(
    'CREATE ROLE %I LOGIN PASSWORD %L',
    :'db_user',
    :'password'
)
WHERE NOT EXISTS (
    SELECT 1
    FROM pg_roles
    WHERE rolname = :'db_user'
)
\gexec

-- Create database if it does not exist
SELECT format('CREATE DATABASE %I', :'db')
WHERE NOT EXISTS (
    SELECT 1
    FROM pg_database
    WHERE datname = :'db'
)
\gexec

-- Assign database ownership
ALTER DATABASE :"db" OWNER TO :"db_user";

-- Revoke public access
REVOKE ALL ON DATABASE :"db" FROM PUBLIC;

-- Grant database access
GRANT CONNECT ON DATABASE :"db" TO :"db_user";
