CREATE TABLE teams (
    year INT,
    lgID TEXT,
    tmID TEXT,
    franchID TEXT,
    confID TEXT,
    divID TEXT,
    rank INT,
    playoff TEXT,
    seeded TEXT,
    firstRound TEXT,
    semis TEXT,
    finals TEXT,
    name TEXT,
    o_fgm INT,
    o_fga INT,
    o_ftm INT,
    o_fta INT,
    o_3pm INT,
    o_3pa INT,
    o_oreb INT,
    o_dreb INT,
    o_reb INT,
    o_asts INT,
    o_pf INT,
    o_stl INT,
    o_to INT,
    o_blk INT,
    o_pts INT,
    d_fgm INT,
    d_fga INT,
    d_ftm INT,
    d_fta INT,
    d_3pm INT,
    d_3pa INT,
    d_oreb INT,
    d_dreb INT,
    d_reb INT,
    d_asts INT,
    d_pf INT,
    d_stl INT,
    d_to INT,
    d_blk INT,
    d_pts INT,
    tmORB INT,
    tmDRB INT,
    tmTRB INT,
    opptmORB INT,
    opptmDRB INT,
    opptmTRB INT,
    won INT,
    lost INT,
    GP INT,
    homeW INT,
    homeL INT,
    awayW INT,
    awayL INT,
    confW INT,
    confL INT,
    min INT,
    attend INT,
    arena TEXT,
    PRIMARY KEY (year, tmID)
);

-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/teams.csv' teams --skip 1

SELECT * FROM teams;
DELETE FROM teams;
DROP TABLE teams;








-- @block

CREATE TABLE players (
    bioID TEXT PRIMARY KEY,
    pos TEXT,
    firstseason INT,
    lastseason INT,
    height REAL,
    weight INT,
    college TEXT,
    collegeOther TEXT,
    birthDate TEXT,
    deathDate TEXT
);

-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/players.csv' players --skip 1

SELECT * FROM players;
DELETE FROM players;
DROP TABLE players;








-- @block

CREATE TABLE teams_post (
    year INT,
    tmID TEXT,
    lgID TEXT,
    W INT,
    L INT,
    FOREIGN KEY (year) REFERENCES teams(year),
    FOREIGN KEY (tmID) REFERENCES teams(tmID)
);

-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/teams_post.csv' teams_post --skip 1

SELECT * FROM teams_post;
DELETE FROM teams_post;
DROP TABLE teams_post;








-- @block

CREATE TABLE awards_players (
    playerID TEXT,
    award TEXT,
    year INT,
    lgID TEXT,
    FOREIGN KEY (playerID) REFERENCES players(bioID)
);

-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/awards_players.csv' awards_players --skip 1

SELECT * FROM awards_players;
DELETE FROM awards_players;
DROP TABLE awards_players;








-- @block

CREATE TABLE coaches (
    coachID TEXT,
    year INT,
    tmID TEXT,
    lgID TEXT,
    stint INT,
    won INT,
    lost INT,
    post_wins INT,
    post_losses INT,
    PRIMARY KEY (coachID, year, tmID, stint),
    FOREIGN KEY (year) REFERENCES teams(year),
    FOREIGN KEY (tmID) REFERENCES teams(tmID)
);

-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/coaches.csv' coaches --skip 1

SELECT * FROM coaches;
DELETE FROM coaches;
DROP TABLE coaches;








-- @block

CREATE TABLE series_post (
    year INT,
    round TEXT,
    series TEXT,
    tmIDWinner TEXT,
    lgIDWinner TEXT,
    tmIDLoser TEXT,
    lgIDLoser TEXT,
    W INT,
    L INT,
    FOREIGN KEY (year) REFERENCES teams(year),
    FOREIGN KEY (tmIDWinner) REFERENCES teams(tmID),
    FOREIGN KEY (tmIDLoser) REFERENCES teams(tmID)
);

-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/series_post.csv' series_post --skip 1

SELECT * FROM series_post;
DELETE FROM series_post;
DROP TABLE series_post;








-- @block

CREATE TABLE players_teams (
    playerID TEXT,
    year INT,
    stint INT,
    tmID TEXT,
    lgID TEXT,
    GP INT,
    GS INT,
    minutes INT,
    points INT,
    oRebounds INT,
    dRebounds INT,
    rebounds INT,
    assists INT,
    steals INT,
    blocks INT,
    turnovers INT,
    PF INT,
    fgAttempted INT,
    fgMade INT,
    ftAttempted INT,
    ftMade INT,
    threeAttempted INT,
    threeMade INT,
    dq INT,
    PostGP INT,
    PostGS INT,
    PostMinutes INT,
    PostPoints INT,
    PostoRebounds INT,
    PostdRebounds INT,
    PostRebounds INT,
    PostAssists INT,
    PostSteals INT,
    PostBlocks INT,
    PostTurnovers INT,
    PostPF INT,
    PostfgAttempted INT,
    PostfgMade INT,
    PostftAttempted INT,
    PostftMade INT,
    PostthreeAttempted INT,
    PostthreeMade INT,
    PostDQ INT,
    FOREIGN KEY (playerID) REFERENCES players(bioID),
    FOREIGN KEY (year) REFERENCES teams(year),
    FOREIGN KEY (tmID) REFERENCES teams(tmID)
);


-- @block

.mode csv
.import '/home/gonzallito/Documents/4_Ano/AC/AC_Project/Dataset/players_teams.csv' players_teams --skip 1

SELECT * FROM players_teams;
DELETE FROM players_teams;
DROP TABLE players_teams;