-- Task 1: Create and use the cricket_league database
CREATE DATABASE cricket_league;
USE cricket_league;

-- Task 2: Create the teams table with primary key and auto-increment
CREATE TABLE teams (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(30) NOT NULL,
    city VARCHAR(20)
);

-- Task 3: Create the players table with role and runs CHECK constraints
CREATE TABLE players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(50) NOT NULL,
    role VARCHAR(15) CHECK (role IN ('Batsman', 'Bowler', 'All-Rounder', 'Wicketkeeper')),
    runs INT CHECK (runs >= 0),
    matches INT,
    team_id INT
);

-- Task 4: Insert two teams into the teams table
INSERT INTO team (team_name, city)
VALUES 
    ('Mumbai Indians', 'Mumbai'),
    ('Chennai Super Kings', 'Chennai');

-- Task 5: Insert four players into the players table
INSERT INTO players (player_id, player_name, role, runs, matches, team_id)
VALUES
    (101, 'Rohit Sharma', 'Batsman', 6500, 250, 1),
    (102, 'Jasprit Bumrah', 'Bowler', 60, 130, 1),
    (103, 'MS Dhoni', 'Wicketkeeper', 5200, 260, 2),
    (104, 'Rishabh Pant', 'Wicketkeeper', 3200, 110, NULL);

-- Task 6: Add strike_rate column and update Rohit Sharma's strike rate to 131
ALTER TABLE players
ADD COLUMN strike_rate FLOAT;

UPDATE players
SET strike_rate = 131
WHERE player_id = 101;

-- Task 7: Filter non-bowlers with 3000 to 7000 runs sorted highest to lowest
SELECT player_name, role, runs
FROM players
WHERE role <> 'Bowler'
  AND runs BETWEEN 3000 AND 7000
ORDER BY runs DESC;

-- Task 8: Find players whose name starts with 'R' and have no team
SELECT *
FROM players
WHERE player_name LIKE 'R%'
  AND team_id IS NULL;

-- Task 9: Display uppercase player names and the first 3 letters of their role
SELECT UPPER(player_name) AS upper_name,
       LEFT(role, 3) AS short_role
FROM players;

-- Task 10: Show roles with total runs greater than 5000
SELECT role, SUM(runs) AS total_runs
FROM players
GROUP BY role
HAVING SUM(runs) > 5000;

-- Task 11: Display player name, role, and team name for assigned players
SELECT p.player_name, p.role, t.team_name
FROM players p
INNER JOIN teams t ON p.team_id = t.team_id;

-- Task 12: Display all players with their team name including unassigned players
SELECT p.player_name, p.runs, t.team_name
FROM players p
LEFT JOIN teams t ON p.team_id = t.team_id;

DROP DATABASE IF EXISTS cricket_league;
DROP TABLE players, teams;
