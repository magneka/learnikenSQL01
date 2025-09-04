/* ================================================================
 * Merk: 
 *    Variabeldeklarasjoner i vanlig sql er ikke tillatt i vanlig
 *    sql, kun i functions og prosedyrer
 *  
 * ================================================================ 
 */

CREATE sequence if not EXISTS cars2_id START WITH 10 INCREMENT BY 10;
select relname sequence_name FROM pg_class where relkind = 'S';

-- Get the next value from the sequence in inserts
-- neste seq verdi: nextval('cars2_id')
INSERT INTO .. (.., ..) VALUES (nextval('..'), '..') RETURNING id;

--select c.* from cars2 c;
