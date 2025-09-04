DROP TABLE nominations
CREATE TABLE nominations
  (
     id        BIGINT IDENTITY(1, 1) PRIMARY KEY,
     category  VARCHAR(256) NOT NULL,
     nominee   VARCHAR(256) NOT NULL,
     nominator VARCHAR(256) NOT NULL,
     reason    VARCHAR(256) NOT NULL,
     nomdate   DATE NOT NULL,
  )
  
DECLARE @json NVARCHAR(MAX);
SET @json = N'
[
    {"category": "Nobel Peace price", "nominee": "Bacrack Obama",   "nominator": "Torbjørn Jagland", "reason": "No particular", "nomdate": "2025-09-01"},
    {"category": "Nobel Peace price", "nominee": "Mother Theresa",  "nominator": "Na",               "reason": "Nice Woman",   "nomdate": "2025-09-01"},
    {"category": "Nobel Peace price", "nominee": "Nelsson Mandela", "nominator": "Na",               "reason": "Black Leader", "nomdate": "2025-09-01"},
    {"category": "Nobel Peace price", "nominee": "Desmond Tutu",    "nominator": "Na",               "reason": "Nice Bishop",  "nomdate": "2025-09-01"}        
]'

INSERT INTO nominations (category, nominee, nominator, reason, nomdate)
    SELECT category, nominee, nominator, reason, nomdate
    FROM OPENJSON(@json)
    WITH (
        category varchar(256) '$.category',
        nominee varchar(256) '$.nominee',
        nominator varchar(256) '$.nominator',
        reason varchar(256) '$.reason',
        nomdate DATE '$.nomdate',
        age INT '$.age'
    );

SELECT top 100 * FROM nominations 