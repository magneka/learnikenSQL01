-- CREATE SEQUENCE navn AS datatype  START WITH start INCREMENT BY inc

-- bruk tabellen fra forrige eksempel, men opprett med
-- DEFAULT (NEXT VALUE FOR Cars2Sequence) i id

-- hent sequence verdi : SELECT NEXT VALUE FOR nnn

--INSERT INTO tabell (Name) VALUES ('...')

-- INSERT INTO tabell (Id, Name) VALUES (NEXT VALUE FOR seqname, '....')

-- Hva får du ut med SELECT SCOPE_IDENTITY() ?