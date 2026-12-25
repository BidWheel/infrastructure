SELECT format('CREATE DATABASE %I', :'db')
WHERE NOT EXISTS (
	SELECT 1
	FROM pg_database
	WHERE datname = :'db'
)
\gexec
