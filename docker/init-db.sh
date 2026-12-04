#!/bin/bash
# Prepares the database for the portal. Runs once in the db-init container.
# - waits for SQL Server
# - creates PostGradOffice from the milestone 3 scripts if it does not exist
# - creates the login the web application uses. It may only execute stored
#   procedures. It has no direct access to the tables.
set -euo pipefail

sql() { /opt/mssql-tools18/bin/sqlcmd -C -S db -U sa -P "$MSSQL_SA_PASSWORD" -b "$@"; }

echo "Waiting for SQL Server..."
for i in $(seq 1 60); do
    if sql -Q "select 1" >/dev/null 2>&1; then break; fi
    if [ "$i" = 60 ]; then echo "SQL Server did not start."; exit 1; fi
    sleep 2
done

exists=$(sql -h -1 -W -Q "set nocount on; select count(*) from sys.databases where name = 'PostGradOffice'")
if [ "$exists" = "0" ]; then
    echo "Creating PostGradOffice..."
    sql -i /sql/01-database.sql >/dev/null
    sql -i /sql/02-web-app-procedures.sql >/dev/null
    sql -i /sql/03-portal-fixes.sql >/dev/null
    if [ "${LOAD_DEMO_DATA:-1}" = "1" ]; then
        sql -i /sql/04-demo-data.sql
    fi
else
    echo "PostGradOffice already exists. Scripts were not run again."
fi

echo "Creating the application login..."
sql -v APP_PASSWORD="$PORTAL_DB_PASSWORD" -Q "
if not exists (select * from sys.server_principals where name = 'portal_app')
    create login portal_app with password = '\$(APP_PASSWORD)', check_policy = off;
else
    alter login portal_app with password = '\$(APP_PASSWORD)';
use PostGradOffice;
if not exists (select * from sys.database_principals where name = 'portal_app')
    create user portal_app for login portal_app;
grant execute to portal_app;
"
echo "Database ready."
