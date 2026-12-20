--Inserting 10 records into Player

INSERT INTO Player (Username, Region, SkillRating)
VALUES
('Arun', 'Chennai', 1200),
('Bala', 'Chennai', 1350),
('Karthik', 'Bangalore', 1100),
('Deepak', 'Mumbai', 1450),
('Vijay', 'Chennai', 1250),
('Ravi', 'Hyderabad', 1000),
('Sanjay', 'Bangalore', 1500),
('Praveen', 'Mumbai', 1150),
('Surya', 'Hyderabad', 1300),
('Manoj', 'Chennai', 1400);

INSERT INTO Player (Username, Region, SkillRating)
VALUES
('Hari', 'Chennai', 1250),
('Gokul', 'Bangalore', 1150),
('Naveen', 'Mumbai', 1300),
('Ajay', 'Hyderabad', 1400),
('Kiran', 'Chennai', 1100),
('Mohan', 'Bangalore', 1350),
('Suresh', 'Mumbai', 1200),
('Dinesh', 'Hyderabad', 1450),
('Rahul', 'Chennai', 1500),
('Vimal', 'Bangalore', 1000);
SELECT * FROM Player;


--Inserting 10 records to Matche
INSERT INTO Matche (Region, FormedAt, Status)
VALUES
('Chennai', SYSDATETIME(), 'Completed'),
('Chennai', SYSDATETIME(), 'Completed'),
('Bangalore', SYSDATETIME(), 'Completed'),
('Mumbai', SYSDATETIME(), 'Completed'),
('Chennai', SYSDATETIME(), 'Completed'),
('Hyderabad', SYSDATETIME(), 'Completed'),
('Bangalore', SYSDATETIME(), 'Completed'),
('Mumbai', SYSDATETIME(), 'Completed'),
('Hyderabad', SYSDATETIME(), 'Completed'),
('Chennai', SYSDATETIME(), 'Completed');

SELECT * FROM Matche;

--Inserting 10 recordss to MatchmakingQueue
INSERT INTO MatchmakingQueue
(PlayerID, Region, SkillRating, JoinedAt, Status)
VALUES
(1, 'Chennai', 1200, SYSDATETIME(), 'Waiting'),
(2, 'Chennai', 1350, SYSDATETIME(), 'Waiting'),
(3, 'Bangalore', 1100, SYSDATETIME(), 'Waiting'),
(4, 'Mumbai', 1450, SYSDATETIME(), 'Waiting'),
(5, 'Chennai', 1250, SYSDATETIME(), 'Waiting'),
(6, 'Hyderabad', 1000, SYSDATETIME(), 'Waiting'),
(7, 'Bangalore', 1500, SYSDATETIME(), 'Waiting'),
(8, 'Mumbai', 1150, SYSDATETIME(), 'Waiting'),
(9, 'Hyderabad', 1300, SYSDATETIME(), 'Waiting'),
(10, 'Chennai', 1400, SYSDATETIME(), 'Waiting');

SELECT * FROM MatchmakingQueue;

--insert 200 MatchParticipant records
INSERT INTO MatchParticipant (MatchID, PlayerID, Team)
SELECT
    m.MatchID,
    p.PlayerID,
    CASE
        WHEN p.PlayerID % 2 = 0 THEN 2
        ELSE 1
    END AS Team
FROM Matche m
CROSS JOIN Player p;

SELECT COUNT(*) AS TotalParticipants
FROM MatchParticipant;

SELECT * FROM MatchParticipant
ORDER BY MatchID, PlayerID;

--insert 10 records into MatchResult

INSERT INTO MatchResult (MatchID, WinningTeam, RecordedAt)
SELECT
    MatchID,
    CASE
        WHEN MatchID % 2 = 0 THEN 2
        ELSE 1
    END,
    SYSDATETIME()
FROM Matche;

SELECT * FROM MatchResult;

--insert 20 records into the leaderboardEntry
INSERT INTO LeaderboardEntry (PlayerID, SkillRating, UpdatedAt)
SELECT
    PlayerID,
    SkillRating,
    SYSDATETIME()
FROM Player;

SELECT * FROM LeaderboardEntry;
