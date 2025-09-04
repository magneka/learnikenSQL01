-- bruk tabellen fra forrige eksempel, men opprett id med
-- UNIQUEIDENTIFIER DEFAULT (NEWSEQUENTIALID())

-- INSERT INTO tabell (Name) VALUES ('...')

-- INSERT INTO tabell (Id, Name) VALUES (NEWID(), '....')

-- bruk en variable deklarer med 
-- declare @idnavn table (idnavn UNIQUEIDENTIFIER)
-- insert into tabellnavn(felter (unntatt id)) output inserted.idfeltnavn into @idnavn values (verdier)
--                                                    ^^^^^^^^^                ^^^^^^^
-- få tak i tabellverdien med:
-- DECLARE @NewUUID AS VARCHAR(133) = (select id from @ID)

