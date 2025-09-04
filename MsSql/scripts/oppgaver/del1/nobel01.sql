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

INSERT INTO nominations 
            (category, nominee, nominator, reason, nomdate)
VALUES      ('Nobel Peace price',
             'Donald J. Trump',
             'Crhistian Tybring Gjedde',
             'Nobody has stopped more wars than Trump',
             '2025-09-01');
  
INSERT INTO nominations
            (category, nominee, nominator, reason, nomdate)
VALUES      ('Nobel Peace price',
             'Donald J. Trump',
             'Benjamin Netanyahu',
             'Nobody has stopped more wars than Trump',
             '2025-09-01');

SELECT top 100 * FROM nominations 