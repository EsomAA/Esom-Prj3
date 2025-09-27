import sqlite3

# Connect to the SQLite database (creates the file if it doesn't exist)
conn = sqlite3.connect("movie.db")
cursor = conn.cursor()

# Read the SQL script from the file
with open("movie_database_schema.sql", "r") as file:
    sql_script = file.read()

# Execute the SQL script
cursor.executescript(sql_script)

# Execute your SQL commands here
cursor.execute("SELECT * FROM movies;")
rows = cursor.fetchall()

# Print results
for row in rows:
    print(row)


# Commit changes and close the connection
conn.commit()
conn.close()

print("Database setup complete!")


