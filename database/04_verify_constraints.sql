--Constraint Testing
--1.Unique Constraint
--Test A(valid record)
INSERT INTO Player (Username, Region, SkillRating)
VALUES ('TestPlayer', 'Chennai', 1200);
--Test B(Invalid)
INSERT INTO Player (Username, Region, SkillRating)
VALUES ('TestPlayer', 'Mumbai', 1400);-- testplayer already exist
SELECT * FROM Player
WHERE Username = 'TestPlayer';

--2.Check Constraint
--Valid
ALTER TABLE MatchParticipant
ADD CONSTRAINT CK_MatchParticipant_Team
CHECK (Team IN (1, 2));

INSERT INTO MatchParticipant (MatchID, PlayerID, Team)
VALUES (1, 1, 1);
--invalid
INSERT INTO MatchParticipant (MatchID, PlayerID, Team)
VALUES (1, 2, 3);-- team 3 does not exist
select * from MatchParticipant;


--3.Default Constraint

INSERT INTO Player (Username, Region, SkillRating)
VALUES ('DefaultTest', 'Chennai', 1250);

SELECT Username, Status
FROM Player
WHERE Username = 'DefaultTest';

--4.Foreign Key
--Valid data
INSERT INTO MatchmakingQueue
(PlayerID, Region, SkillRating, JoinedAt, Status)
VALUES
(1, 'Chennai', 1200, SYSDATETIME(), 'Waiting');

--Invalid data
INSERT INTO MatchmakingQueue
(PlayerID, Region, SkillRating, JoinedAt, Status)
VALUES
(999, 'Chennai', 1200, SYSDATETIME(), 'Waiting');

SELECT *
FROM MatchmakingQueue
WHERE PlayerID = 999;