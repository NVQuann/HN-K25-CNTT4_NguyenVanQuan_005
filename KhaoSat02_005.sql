CREATE DATABASE football_management;

USE football_management;

-- Tạo bảng Teams
CREATE TABLE Teams (
    team_id VARCHAR(5) PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    stadium VARCHAR(100) NOT NULL,
    coach VARCHAR(100) NOT NULL,
    market_value DECIMAL(15,2) NOT NULL CHECK(market_value > 0),
    `status` VARCHAR(20) NOT NULL DEFAULT 'Active'
);

-- Tạo bảng Players
CREATE TABLE Players (
    player_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    `position` VARCHAR(50) NOT NULL,
    nationality VARCHAR(50) NOT NULL,
    team_id VARCHAR(5) NOT NULL,
    salary DECIMAL(15,2) NOT NULL,
    birth_year INT NOT NULL,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

-- Tạo bảng Matches
CREATE TABLE Matches (
    match_id INT PRIMARY KEY AUTO_INCREMENT,
    team_id VARCHAR(5) NOT NULL,
    opponent_name VARCHAR(100) NOT NULL,
    match_date DATETIME NOT NULL,
    ticket_sold INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

-- Tạo bảng Statistics
CREATE TABLE Statistics (
    stat_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    player_id VARCHAR(5) NOT NULL,
    goals INT NOT NULL,
    assists INT NOT NULL,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- Chèn dữ liệu bảng Teams
INSERT INTO Teams VALUES
('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'),
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'),
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'),
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'),
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');

-- Chèn dữ liệu bảng Players
INSERT INTO Players VALUES
('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000),
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001),
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992),
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994),
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002);

-- Chèn dữ liệu bảng Matches
INSERT INTO Matches (team_id, opponent_name, match_date, ticket_sold) VALUES
('T01', 'Arsenal', '2025-11-10 20:00:00', 55000),
('T03', 'Manchester United', '2025-11-12 18:30:00', 60000),
('T05', 'Manchester City', '2025-11-15 22:00:00', 40000),
('T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

-- Chèn dữ liệu bảng Statistics
INSERT INTO Statistics (match_id, player_id, goals, assists) VALUES
(1, 'P01', 2, 0),
(1, 'P02', 1, 1),
(2, 'P03', 1, 0),
(3, 'P01', 1, 0),
(3, 'P05', 0, 1);

-- Cập nhật/Xóa
-- 1
UPDATE Teams
SET coach = 'Ruud van Nistelrooy' 
WHERE team_id = 'T04';

-- 2 
UPDATE Players 
SET salary = salary * 1.1 
WHERE nationality = 'Anh';

-- 3
DELETE FROM Statistics
WHERE goals = 0 AND assists = 0;

-- 4
UPDATE Teams 
SET status = 'Relegated' 
WHERE market_value < 900000000;

-- 5
UPDATE Matches 
SET ticket_sold = 0 
WHERE MONTH(match_date) = 11 AND YEAR(match_date) = 2025 AND ticket_sold IS NULL;


-- Truy vấn cơ bản
-- 1
SELECT * FROM Players 
WHERE salary BETWEEN 200000 AND 400000;

-- 2
SELECT full_name, position 
FROM Players 
WHERE full_name LIKE 'b%';

-- 3
SELECT team_name, stadium 
FROM Teams
ORDER BY market_value DESC;

-- 4
SELECT * FROM Players 
ORDER BY birth_year DESC 
LIMIT 3;

-- 5
SELECT*
FROM Matches 
WHERE match_date LIKE '2025-11%';

-- 6
SELECT *
FROM Teams 
WHERE team_name LIKE 'Man%' OR team_name LIKE '%City';

-- 7
SELECT *
FROM Statistics
WHERE goals BETWEEN 1 AND 3;

-- 8
SELECT *
FROM Teams 
ORDER BY stadium ASC;


-- Truy vấn nâng cao
-- 1. 
SELECT s.match_id, p.full_name, s.goals, m.match_date
FROM Statistics s
JOIN Players p ON s.player_id = p.player_id
JOIN Matches m ON s.match_id = m.match_id
WHERE p.nationality = 'Na Uy';

-- 2.
SELECT nationality, COUNT(*) AS so_luong_cau_thu
FROM Players 
GROUP BY nationality;

-- 5.
SELECT t.team_name, SUM(p.salary) AS tong_so_luong_tuan
FROM Teams t
JOIN Players p ON t.team_id = p.team_id
GROUP BY t.team_name;

-- 7. 
SELECT * FROM Players 
WHERE salary = (SELECT MAX(salary) FROM Players);

-- 8.
SELECT m.* 
FROM Matches m
JOIN Teams t ON m.team_id = t.team_id
WHERE (t.team_name = 'Manchester City' OR m.opponent_name = 'Manchester City')
AND m.ticket_sold > 50000;