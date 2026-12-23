-- Index lookups on decimal and 4-byte float columns must convert the search
-- value to the column's own type, for quoted and unquoted literals, joins,
-- ranges, composite keys and expression indexes.
CREATE TABLE t20 { schema { int id int a decimal32 d32 float f } keys { "ID" = id dup "D32" = d32 dup "F" = f dup "AD" = a + d32 dup "E" = (decimal64)"cast(id as decimal)" } }$$
CREATE TABLE t20_u(i INT)$$
INSERT INTO t20 VALUES(1, 1, '0', 0.1), (2, 1, '1', 0.15), (3, 1, '1.5', 2.5), (4, 2, '2', 0.2);
INSERT INTO t20_u VALUES(1);
SELECT id FROM t20 WHERE d32 = '1';
SELECT id FROM t20 WHERE d32 = 1;
SELECT id FROM t20 WHERE d32 > '1' ORDER BY id;
SELECT id FROM t20 WHERE d32 BETWEEN '1' AND '2' ORDER BY id;
SELECT t20.id FROM t20_u CROSS JOIN t20 WHERE t20.d32 = t20_u.i;
SELECT id FROM t20 WHERE d32 IN ('1', '2') ORDER BY id;
SELECT id FROM t20 WHERE a = 1 AND d32 = '1';
SELECT id FROM t20 WHERE a = 1 AND d32 > '1' ORDER BY id;
SELECT id FROM t20 WHERE f = 0.1;
SELECT id FROM t20 WHERE f BETWEEN 0.1 AND 0.2 ORDER BY id;
SELECT id FROM t20 WHERE CAST(id AS DECIMAL) = '1';
DROP TABLE t20;
DROP TABLE t20_u;
