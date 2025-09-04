-- Cascading delete, slett en rad i category, hva skjer i category_nominations tabellen

DROP TABLE categories_nominations
DROP TABLE nominations
DROP TABLE categories


-- bruk categories fra forrige eksempel

CREATE TABLE nominations
  (
     id        BIGINT IDENTITY(1, 1) PRIMARY KEY,     
     nominee   VARCHAR(256) NOT NULL,
     nominator VARCHAR(256) NOT NULL,
     reason    VARCHAR(256) NOT NULL,
     nomdate   DATE NOT NULL,    
  )
  
-- Lag en mellomtabell for categories-nominations
-- Med fremmednøkkel til nominations og categories
--create table categories_nominations 
--(
--    Id  BIGINT IDENTITY(1, 1) PRIMARY KEY,
--    ttt BIGINT,
    ---
--    FOREIGN KEY (ttt) REFERENCES tt(xx) ON DELETE CASCADE,

--)

-- insert i category først

-- insert i nominations

-- så kan du inserte til slutt i categories_nominations


select top 100 * from categories
select top 100 * from nominations

SELECT top 100 c.*, n.* , cn.* 
FROM nominations n, categories c, categories_nominations cn 
where c.id = cn.category_id and  n.id = cn.nomination_id

-- så kan vi se hva som skjer pga cascading delete
SELECT top 100 * from categories_nominations
DELETE from categories where id = @PEACE_ID
SELECT top 100 * from categories_nominations