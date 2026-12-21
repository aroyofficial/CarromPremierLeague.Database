-- Foreign Key for MatchId
SET @fk_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'tblMatchPlayers'
      AND CONSTRAINT_NAME = 'FK_tblMatchPlayers_tblMatches'
      AND CONSTRAINT_TYPE = 'FOREIGN KEY'
);

SET @sql = IF(@fk_exists = 0,
    'ALTER TABLE tblMatchPlayers ADD CONSTRAINT FK_tblMatchPlayers_tblMatches FOREIGN KEY (MatchId) REFERENCES tblMatches(Id);',
    'DO 0;'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Foreign Key for TeamId
SET @fk_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'tblMatchPlayers'
      AND CONSTRAINT_NAME = 'FK_tblMatchPlayers_tblTeams'
      AND CONSTRAINT_TYPE = 'FOREIGN KEY'
);

SET @sql = IF(@fk_exists = 0,
    'ALTER TABLE tblMatchPlayers ADD CONSTRAINT FK_tblMatchPlayers_tblTeams FOREIGN KEY (TeamId) REFERENCES tblTeams(Id);',
    'DO 0;'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Foreign Key for PlayerId
SET @fk_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'tblMatchPlayers'
      AND CONSTRAINT_NAME = 'FK_tblMatchPlayers_tblPlayers'
      AND CONSTRAINT_TYPE = 'FOREIGN KEY'
);

SET @sql = IF(@fk_exists = 0,
    'ALTER TABLE tblMatchPlayers ADD CONSTRAINT FK_tblMatchPlayers_tblPlayers FOREIGN KEY (PlayerId) REFERENCES tblPlayers(Id);',
    'DO 0;'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
