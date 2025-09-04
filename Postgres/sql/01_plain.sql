/* ================================================================
 * Merk: 
 *    Variabeldeklarasjoner i vanlig sql er ikke tillatt i vanlig
 *    sql, kun i functions og prosedyrer
 *  
 * ================================================================ 
 */

	
-- DROP TABLE IF EXISTS cars;
CREATE TABLE IF NOT EXISTS cars (
	-- id SERIAL PRIMARY KEY,
    -- ANSI SQL måten å gjøre det på
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
);

	
-- Få id ved insert, bruk denne i C# Dapper for å returnere id
--INSERT INTO cars (Name) VALUES ('Morris') RETURNING id;

select c.* from cars c;
