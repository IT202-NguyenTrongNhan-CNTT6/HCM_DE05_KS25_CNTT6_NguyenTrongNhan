-- Phan 2 -- 

CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Teams (
   Team_id VARCHAR(10) PRIMARY KEY UNIQUE ,
   Team_name VARCHAR(100) NOT NULL ,
   Team_nation VARCHAR(100) NOT NULL ,
   Team_owner VARCHAR(100) , 
   Team_setupyear INT NOT NULL 
);

CREATE TABLE Player (
  Player_id VARCHAR(10) PRIMARY KEY UNIQUE ,
  Player_name VARCHAR(100) NOT NULL ,
  Player_Nickname VARCHAR(100) ,
  Player_role VARCHAR(100) NOT NULL,
  Player_salary INT DEFAULT 0 , 
  Team_id VARCHAR(10) ,
  FOREIGN KEY (Team_id) REFERENCES Teams(Team_id)  
);

CREATE TABLE  Matching ( 
  Match_id VARCHAR(20) PRIMARY KEY UNIQUE ,
  Match_time TIME NOT NULL ,
  Match_overall VARCHAR(20) NOT NULL 
);

CREATE TABLE Match_Statistic (
   Statistic_id VARCHAR(20) UNIQUE NOT NULL ,
   Kills INT NOT NULL ,
   Deaths INT NOT NULL , 
   Assists INT NOT NULL ,
   Match_id VARCHAR(20),  
   Player_id VARCHAR(10),
   PRIMARY KEY (Match_id, Player_id),
   FOREIGN KEY (Match_id) REFERENCES Matching(Match_id)  ,
   FOREIGN KEY (Player_id) REFERENCES Player(Player_id)  
);
-- Alter -- 
ALTER TABLE matching ADD COLUMN Match_reward INT NOT NULL ; 
ALTER TABLE Teams CHANGE COLUMN Team_nation Team_local VARCHAR(100) NOT NULL ; 
-- Drop -- 
DROP TABLE Matching ;
DROP TABLE Match_statistic ; 

-- Phan 3 -- 

INSERT INTO Teams VALUES 
('DT001','BestChicken','VietNam',NULL,2018),
('DT002','ChuBeTeLiet','Korean','T1',2016),
('DT003','Fosakken','Indo',NULL,2021),
('DT004','ToTetham','VietNam','Criste John',2024),
('DT005','SotMantest','America','Chisato Baush',2022);

INSERT INTO Player VALUES 
('P001','NguyenThanDang','Provip','Jungler',50000000,'DT001'),
('P002','NeChieuNum1','Faker','Mage',100000000,'DT002'),
('P003','Gumasa','Gumayashi','Markman',40000000,'DT003'),
('P004','Besst','John Chris','Top',160000000,'DT004'),
('P005','Sotest','Chest Beast','Supporter',200000000,'DT005');

INSERT INTO Matching VALUES 
('M001','10:00','3:2',1000000000),
('M002','13:30','2:3',2000000000),
('M003','15:30','4:1',15000000000),
('M004','18:30','2:3',300000000000),
('M005','21:30','0:5',25000000000);

INSERT INTO Match_Statistic VALUES 
('MS007',100,32,45,'M001','P001'),
('MS008',123,23,67,'M002','P002'),
('MS009',130,89,90,'M003','P003'),
('MS010',58,13,27,'M004','P004'),
('MS011',30,50,40,'M005','P005');

-- Update -- 
SET SQL_SAFE_UPDATES = 0;
UPDATE Player 
SET Player_salary = Player_salary * 1.2 
WHERE Player_role = 'Jungler' ;
-- Delete -- 
DELETE FROM Teams 
WHERE Team_owner IS NULL ;

-- Phan 4 -- 
SELECT *
FROM Player
WHERE Player_salary BETWEEN 50000000 AND 150000000 ;

SELECT *
FROM Match_Statistic 
WHERE  Statistic_id = 'MS007' ; 

SELECT Player_Nickname , Player_role 
FROM Player, Teams
WHERE Player.Team_id = Teams.Team_id 
AND Teams.Team_local = 'VietNam' ; 

