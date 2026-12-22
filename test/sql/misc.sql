SELECT - '5'::int1;
SELECT - '127'::int1;
SELECT - '-128'::int1;

-- A negative signed value must sort below even zero, in both operand orders.
SELECT s < u, s <= u, s = u, s <> u, s >= u, s > u,
       btint8uint8cmp(s, u), btuint8int8cmp(u, s)
FROM (VALUES ('-1'::bigint, '0'::uint8),
             ('-1', '18446744073709551615'),
             ('0', '0'), ('1', '0')) AS v(s, u);

SELECT u < s, u <= s, u = s, u <> s, u >= s, u > s,
       btuint16int16cmp(u, s), btint16uint16cmp(s, u)
FROM (VALUES ('0'::uint16, '-170141183460469231731687303715884105728'::int16),
             ('340282366920938463463374607431768211455', '-1'),
             ('0', '0'), ('0', '1')) AS v(u, s);

SELECT '-1'::int2 < '0'::uint4, '0'::uint8 > '-1'::int4,
       '-1'::bigint < '0'::uint16, '18446744073709551615'::uint8 < '18446744073709551616'::int16;

CREATE TEMP TABLE uint_boundary (n uint8 PRIMARY KEY);
INSERT INTO uint_boundary VALUES ('0'), ('1'), ('18446744073709551615');
SET enable_seqscan = off;
SET enable_bitmapscan = off;
SELECT n FROM uint_boundary WHERE n > (-1)::bigint ORDER BY n;
RESET enable_bitmapscan;
RESET enable_seqscan;
DROP TABLE uint_boundary;
