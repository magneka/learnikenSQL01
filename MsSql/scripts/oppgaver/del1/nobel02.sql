DROP TABLE nominations
DROP TABLE categories

-- lag tabell categories

CREATE TABLE nominations
  (
     id        BIGINT IDENTITY(1, 1) PRIMARY KEY,
     -- id for category
     nominee   VARCHAR(256) NOT NULL,
     nominator VARCHAR(256) NOT NULL,
     reason    VARCHAR(256) NOT NULL,
     nomdate   DATE NOT NULL,    
     -- constraint til categoru
  )

--insert en category, se på  04_output for hvordan man får tak i id

select top 100 * from categories
select top 100 * from nominations
  
INSERT INTO nominations
            (category_id, nominee, nominator, reason, nomdate)
VALUES      ( -- category id variabel her...,
             'Donald J. Trump', 'Crhistian Tybring Gjedde', 
             'Nobody has stopped more wars than Trump', '2025-09-01');

select top 100 * from nominations

-- oppgave lag en category til f.eks. litteratur
-- La Selma Lagerløf få den

SELECT top 100 c.*, n.* FROM nominations n, categories c where c.id = n.category_id