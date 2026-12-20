--Creating table player
CREATE TABLE Player
(PlayerID INT IDENTITY(1,1) PRIMARY KEY,
Username NVARCHAR(50) UNIQUE,
Region NVARCHAR(20),
SkillRating INT DEFAULT 1000,
Status NVARCHAR(20) DEFAULT 'Offline'
);

EXEC sp_help 'Player'; -- to inspect the table structure

-- Creating table MatchmakingQueue
CREATE TABLE MatchmakingQueue
(QueueEntryID BIGINT IDENTITY(1,1) PRIMARY KEY,
PlayerID INT,
Region NVARCHAR(20),
SkillRating INT,
JoinedAt DATETIME2(6),
Status NVARCHAR(20) DEFAULT 'Waiting',
FOREIGN KEY (PlayerID)
REFERENCES Player(PlayerID)
);

CREATE INDEX idx_region_status
ON MatchmakingQueue(Region, Status);



EXEC sp_help 'MatchmakingQueue';

-- Creating table Matche

CREATE TABLE Matche
(MatchID INT IDENTITY(1,1) PRIMARY KEY,
Region NVARCHAR(20),
FormedAt DATETIME2(6),
Status NVARCHAR(20) DEFAULT 'InProgress'
);


EXEC sp_help 'Matche';

--Creating table MatchParticipant
CREATE TABLE MatchParticipant
(ParticipantID INT IDENTITY(1,1) PRIMARY KEY,
MatchID INT,
PlayerID INT,
Team INT,
FOREIGN KEY (MatchID) REFERENCES Matche(MatchID),
FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID)
);

EXEC sp_help 'MatchParticipant';


--Creating table MatchResult

CREATE TABLE MatchResult
(ResultID INT IDENTITY(1,1) PRIMARY KEY,
 MatchID INT,
 WinningTeam INT,
 RecordedAt DATETIME2(6),
 FOREIGN KEY (MatchID) REFERENCES Matche(MatchID)
);

EXEC sp_help 'MatchResult';



--Create table LeaderboardEntry

CREATE TABLE LeaderboardEntry
(EntryID INT IDENTITY(1,1) PRIMARY KEY,
 PlayerID INT,
 SkillRating INT,
 UpdatedAt DATETIME2(6),
 FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID)
);
EXEC sp_help 'LeaderboardEntry';

--Table verification
Select Table_name from INFORMATION_SCHEMA.TABLES;