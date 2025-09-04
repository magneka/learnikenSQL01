-- NOTE: Tabellnavn er Case sensitivt
--       Enklere syntaks på drop og create
--       Print statement finnes ikke
--       Siste id er annerledes
--       Semikolon påkrevd
--       Du trenger ikke deklarere en variabel med type først
--  	 https://mariadb.org/always-use-the-right-uuid/


--	Id UUID NOT NULL PRIMARY KEY DEFAULT UUID(),

-- Virker denne ?
-- select LAST_INSERT_ID(); 

-- Om du trenger å vite UUID:
-- SET @NEWID = UUID();
-- SELECT @NEWID;
-- INSERT INTO cars2 (Id, Name) VALUES (@NEWID, 'XPeng');