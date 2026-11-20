# Movie Database Management System

A relational movie database built with **Python, SQLite and SQL**. The project organises information about movies, actors, directors, genres, users and reviews, demonstrating relational database design, primary and foreign keys, and many-to-many relationships.

## Features

- Stores movie titles, release years, ratings, genres and directors.
- Maintains separate records for actors and directors.
- Links actors to movies through a many-to-many junction table.
- Stores users and their movie reviews, including a rating from 1 to 10.
- Uses primary keys, foreign keys, unique constraints and a rating check constraint to support data integrity.
- Includes sample data for exploring the database.
- Provides a Python script to initialise the database and display movie records.

## Technologies

- **Python 3** — database setup and querying using the built-in `sqlite3` module
- **SQLite** — lightweight relational database
- **SQL** — table creation, constraints, sample data and queries

## Project Structure

```text
Esom-Prj3/
├── README.md
├── movie.db                   # SQLite database file
├── movie_database_schema.sql  # Database schema and sample records
└── set_database.py           # Database setup and sample query
```

## Database Schema

The database contains seven tables:

| Table | Purpose |
| --- | --- |
| `movies` | Movie titles, release years, ratings, genres and directors |
| `actors` | Actor names and birth years |
| `directors` | Director names and birth years |
| `genres` | Movie genre names |
| `users` | Usernames and email addresses |
| `reviews` | User reviews, ratings and review dates for movies |
| `movie_actors` | Junction table linking movies and actors |

### Relationships

- Each movie can reference one genre and one director.
- A genre or director can be associated with multiple movies.
- Movies and actors have a **many-to-many** relationship through `movie_actors`.
- A user can write multiple reviews, and a movie can receive multiple reviews.

Foreign keys are enabled in the SQL setup script. The schema also includes unique constraints for genre names, usernames and email addresses, and restricts review ratings to values from 1 to 10.

## Getting Started

### Prerequisites

- Python 3 installed on your machine
- Git (to clone the repository)

No third-party Python packages are required.

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/EsomAA/Esom-Prj3.git
   cd Esom-Prj3
   ```

2. Run the database setup script:

   ```bash
   python3 set_database.py
   ```

   The script connects to `movie.db`, executes the SQL schema and sample inserts, then prints the records from the `movies` table followed by `Database setup complete!`.

   **Note:** The SQL script drops and recreates the project tables. Running the setup script again will reset their data to the supplied sample records.

3. Optionally explore the database using the SQLite command-line tool:

   ```bash
   sqlite3 movie.db
   ```

   Example commands:

   ```sql
   .tables
   SELECT * FROM movies;
   SELECT * FROM reviews;
   ```

## Example SQL Queries

Find movies and their directors:

```sql
SELECT m.title, m.release_year, d.name AS director
FROM movies AS m
JOIN directors AS d ON m.director_id = d.id;
```

Find actors appearing in each movie:

```sql
SELECT m.title, a.name AS actor
FROM movies AS m
JOIN movie_actors AS ma ON m.id = ma.movie_id
JOIN actors AS a ON ma.actor_id = a.id;
```

Find movie reviews with their authors:

```sql
SELECT m.title, u.username, r.rating, r.review_text
FROM reviews AS r
JOIN movies AS m ON r.movie_id = m.id
JOIN users AS u ON r.user_id = u.id;
```

## What This Project Demonstrates

- Designing a relational database with interconnected tables
- Representing one-to-many and many-to-many relationships
- Applying database constraints to improve data integrity
- Creating and populating tables using SQL
- Connecting Python applications to SQLite and retrieving records

## Author

**Esom Agumadu**  
[GitHub: EsomAA](https://github.com/EsomAA)
