-- KUBRA CAKICI 
--Tasks for lab 2 (week 3 - week 6):
/*
    update / delete statements -> and, or, not <,<=,=,>=,<>, is null, in between, like
    union - or
    intersect - in
    except - not in
    inner/left/right/full join
    in, where
    exists where
    from
    group by having count sum avg min max
    in/ not in

    use all of them in the code
*/
USE fairy_db;
GO
drop table if EXISTS clan_members;
drop table if EXISTS fairy_spells;
drop table if EXISTS powers;
drop table if EXISTS weapons;
drop table if EXISTS quests;
drop table if EXISTS spells;
drop table if EXISTS fairies;
drop table if EXISTS elves;
drop table if EXISTS dragons;
drop table if EXISTS magical_forest;
GO
create table magical_forest
(
	forest_id int primary key identity(13,1),
	forest_name varchar(100)
);

create table fairies
(
	fairy_id int primary key,
	fairy_name varchar(100),
	birth_year date,
	wing_shape varchar(50),
	forest_id int foreign key references magical_forest(forest_id) -- a fairy may have no forest
);

create table elves
(
	elf_id int primary key,
	elf_name varchar(100),
	birth_year date,
	family_name varchar(100)
);

create table dragons
(
	dragon_id int primary key,
	dragon_name varchar(100),
	is_safe bit,
	friendship_year date,
	maximum_riders int
);

create table clan_members          -- many-to-many: fairies <-> dragons
(
	fairy_id int foreign key references fairies(fairy_id),
	dragon_id int foreign key references dragons(dragon_id),
	start_date date,
	end_date date,
	PRIMARY KEY (fairy_id, dragon_id)
);

create table powers
(
	power_id int primary key identity(130,5),
	power_name varchar(50),
	power_strength bigint,
	elf_id int foreign key references elves(elf_id)
);

create table spells
(
	spell_id int primary key identity(1,1),
	spell_name varchar(100),
	element_type varchar(50),
	mana_cost int
);

create table fairy_spells          -- many-to-many: fairies <-> spells
(
	fairy_id int foreign key references fairies(fairy_id),
	spell_id int foreign key references spells(spell_id),
	mastery_level varchar(50),
	PRIMARY KEY (fairy_id, spell_id)
);

create table weapons
(
	weapon_id int primary key identity(10,1),
	weapon_name varchar(100),
	damage_type varchar(50),
	elf_id int foreign key references elves(elf_id)
);

create table quests
(
	quest_id int primary key identity(100,10),
	quest_name varchar(150),
	difficulty_level int,
	forest_id int foreign key references magical_forest(forest_id)
);
GO
--we added data with insert and values
-- forest ids are generated as 13, 14, 15, 16
INSERT INTO magical_forest(forest_name)
VALUES ('Enchanted Woods'),     -- 13
       ('Whispering Pines'),    -- 14
       ('Crystal Grove'),       -- 15
       ('Shadow Thicket');      -- 16 (no fairies live here btw)

INSERT INTO fairies(fairy_id, fairy_name, birth_year, wing_shape, forest_id)
VALUES (1, 'Briar',    '1957-11-11', 'Butterfly', NULL),
       (2, 'Lapis',    '1947-08-05', 'Moth',      NULL),
       (3, 'Petal',    '1986-06-04', 'Nymph',     NULL),
       (4, 'Lake',     '1986-09-07', 'Droopy',    NULL),
       (5, 'Sapphire', '1856-02-08', 'Pointy',    13),
       (6, 'Lavender', '1990-03-15', 'Butterfly', 14),
       (7, 'Fern',     '1975-07-20', 'Leaf',      14),
       (8, 'Lilac',    '2001-12-01', 'Moth',      15);

INSERT INTO elves(elf_id, elf_name, birth_year, family_name)
VALUES (1, 'Thranduil',  '1500-03-03', 'Oropher'),
       (2, 'Legolas',    '1900-06-06', 'Greenleaf'),
       (3, 'Arwen',      '1980-09-09', 'Evenstar'),
       (4, 'Galadriel',  '1000-01-01', 'Galathil'),
       (5, 'Haldir',     '1700-04-04', 'Lorien');

INSERT INTO dragons(dragon_id, dragon_name, is_safe, friendship_year, maximum_riders)
VALUES (1, 'Saelly',    0, '1000-01-01', 2),
       (2, 'Osoralth',  1, '1010-01-01', 4),
       (3, 'Smaug',     0, '1500-05-05', 1),
       (4, 'Toothless', 1, '1600-06-06', 2),
       (5, 'Drogon',    0, '1700-07-07', 3);

INSERT INTO spells(spell_name, element_type, mana_cost)
VALUES ('Fireball',      'Fire',  50),
       ('Ice Shard',     'Water', 30),
       ('Gust',          'Air',   20),
       ('Stone Skin',    'Earth', 40),
       ('Healing Light', 'Light', 25),
       ('Flame Whip',    'Fire',  35);

INSERT INTO clan_members(fairy_id, dragon_id, start_date, end_date)
VALUES (1, 1, '1990-01-01', '2000-01-01'),
       (1, 2, '2001-01-01', NULL),
       (2, 3, '1980-05-05', NULL),
       (3, 2, '2010-02-02', '2015-02-02'),
       (3, 4, '2016-03-03', NULL),
       (5, 1, '1900-01-01', '1950-01-01'),
       (6, 2, '2015-06-06', NULL),
       (7, 4, '2005-07-07', '2012-07-07');

INSERT INTO fairy_spells(fairy_id, spell_id, mastery_level)
VALUES (1, 1, 'Expert'),
       (1, 2, 'Beginner'),
       (3, 1, 'Master'),
       (3, 3, 'Expert'),
       (5, 2, 'Master'),
       (5, 4, 'Beginner'),
       (6, 1, 'Beginner'),
       (6, 5, 'Expert'),
       (7, 3, 'Master'),
       (2, 5, 'Beginner');

INSERT INTO powers(power_name, power_strength, elf_id)
VALUES ('Telepathy',     800, 1),
       ('Archery',       950, 2),
       ('Healing',       700, 3),
       ('Foresight',     990, 4),
       ('Light Bending', 650, 4),
       ('Swiftness',     400, 5),
       ('Shadow Step',   500, NULL);

INSERT INTO weapons(weapon_name, damage_type, elf_id)
VALUES ('Longbow',        'Ranged',   2),
       ('Silver Dagger',  'Piercing', 2),
       ('Elven Sword',    'Slashing', 1),
       ('Crystal Staff',  'Magic',    4),
       ('Throwing Knives','Piercing', 5),
       ('Rusty Spear',    'Piercing', NULL);

INSERT INTO quests(quest_name, difficulty_level, forest_id)
VALUES ('Find the Moonstone', 3, 13),
       ('Defeat Smaug',       9, 14),
       ('Escort the Caravan', 4, 13),
       ('Purify the Spring',  5, 15),
       ('Map the Caves',      6, NULL),
       ('Hunt the Shadows',   8, 14);

-- referential integrity violation forest 999 does not exist so gives an error
BEGIN TRY
	INSERT INTO fairies(fairy_id, fairy_name, birth_year, wing_shape, forest_id)
	VALUES (99, 'Ghost', '2000-01-01', 'Butterfly', 999);
END TRY
BEGIN CATCH
	SELECT ERROR_MESSAGE() AS referential_integrity_error;
END CATCH;


--here we update the data 
-- u1: and, between and like used
--changes the wing shape of fairies named "P..." born in the 1980s
UPDATE fairies
SET wing_shape = 'Leaf'
WHERE birth_year BETWEEN '1980-01-01' AND '1990-12-31'
  AND fairy_name LIKE 'P%';

-- u2: is null, and, or, parentheses used
--gives homeless moth/butterfly fairies a forest
UPDATE fairies
SET forest_id = 13
WHERE forest_id IS NULL
  AND (wing_shape = 'Moth' OR wing_shape = 'Butterfly');

-- u3: not, >= used
-- adds 1 rider slot to safe dragons that carry fewer than 4
UPDATE dragons
SET maximum_riders = maximum_riders + 1
WHERE is_safe = 1
  AND NOT (maximum_riders >= 4);

-- u4: >=, and used
-- lowers the mana cost of expensive fire spells
UPDATE spells
SET mana_cost = mana_cost - 5
WHERE element_type = 'Fire'
  AND mana_cost >= 35;

-- u5: is not null, <> 
--raises diff of quests that have a forest except those at 9
UPDATE quests
SET difficulty_level = difficulty_level + 1
WHERE forest_id IS NOT NULL
  AND difficulty_level <> 9;


--here we use the delete function
-- d1: and & in used removes beginner records for fairies 2 and 7
DELETE FROM fairy_spells
WHERE mastery_level = 'Beginner'
  AND fairy_id IN (2, 7);

-- d2: is null, or, like used removes weapons with no owner or names  "Rusty..."
DELETE FROM weapons
WHERE elf_id IS NULL
   OR weapon_name LIKE 'Rusty%';

-- d3: is null, and, < removes easy quests with no forest
DELETE FROM quests
WHERE forest_id IS NULL
  AND difficulty_level < 7;


--now we have queries

--we will see the usage of union 

-- a1. union & or: forests that have moth/butterfly fairies OR hard quests
--removes duplicates
SELECT forest_id
FROM fairies
WHERE (wing_shape = 'Moth' OR wing_shape = 'Butterfly')
  AND forest_id IS NOT NULL
UNION
SELECT forest_id
FROM quests
WHERE difficulty_level >= 8 OR difficulty_level <= 4;

-- a2. union all + order by: all magical beings in one list
--keeps duplicates, to list fairies, elves and dragons in one list
SELECT fairy_name AS being_name, 'Fairy' AS being_type FROM fairies
UNION ALL
SELECT elf_name, 'Elf' FROM elves
UNION ALL
SELECT dragon_name, 'Dragon' FROM dragons
ORDER BY being_name;


--here we use intersect
-- b1. intersect: fairies that have a dragon AND know a spell
SELECT fairy_id FROM clan_members
INTERSECT
SELECT fairy_id FROM fairy_spells;

-- b2. in + distinct: same idea written with IN
SELECT DISTINCT fairy_name
FROM fairies
WHERE fairy_id IN (SELECT fairy_id FROM clan_members)
  AND fairy_id IN (SELECT fairy_id FROM fairy_spells);


--except
-- c1. except: forests where no fairy lives
SELECT forest_id FROM magical_forest
EXCEPT
SELECT forest_id FROM fairies WHERE forest_id IS NOT NULL;

-- c2. not in: dragons without any fairy rider
SELECT dragon_name
FROM dragons
WHERE dragon_id NOT IN (SELECT dragon_id FROM clan_members);


--joins
-- d1. inner join (3 tables) + arithmetic + ORDER BY
SELECT f.fairy_name,
       d.dragon_name,
       d.maximum_riders - 1 AS extra_seats
FROM fairies f
INNER JOIN clan_members cm ON f.fairy_id = cm.fairy_id
INNER JOIN dragons d ON cm.dragon_id = d.dragon_id
ORDER BY f.fairy_name;


-- d2. left join + top + order by: oldest 5 fairies, even homeless ones
SELECT TOP 5 f.fairy_name, f.birth_year, mf.forest_name
FROM fairies f
LEFT JOIN magical_forest mf ON f.forest_id = mf.forest_id
ORDER BY f.birth_year;


-- d3. right join + distinct: every forest, with the wing shapes living there
SELECT DISTINCT mf.forest_name, f.wing_shape
FROM fairies f
RIGHT JOIN magical_forest mf ON f.forest_id = mf.forest_id;

-- d4. full join joining TWO many-to-many relationships
--     (fairies-dragons via clan_members, fairies-spells via fairy_spells)
SELECT f.fairy_name, d.dragon_name, s.spell_name
FROM fairies f
FULL JOIN clan_members cm ON f.fairy_id = cm.fairy_id
FULL JOIN dragons d ON cm.dragon_id = d.dragon_id
FULL JOIN fairy_spells fs ON f.fairy_id = fs.fairy_id
FULL JOIN spells s ON fs.spell_id = s.spell_id;


--in with subquery
-- e1. IN + DISTINCT: wing shapes of fairies living in forests with quests of difficulty >= 5
SELECT DISTINCT wing_shape
FROM fairies
WHERE forest_id IN (SELECT forest_id
                    FROM quests
                    WHERE difficulty_level >= 5);

-- e2. nested in: fairies who know a cheap Fire/Light spell
SELECT fairy_name
FROM fairies
WHERE fairy_id IN (SELECT fairy_id
                   FROM fairy_spells
                   WHERE spell_id IN (SELECT spell_id
                                      FROM spells
                                      WHERE (element_type = 'Fire' OR element_type = 'Light')
                                        AND NOT mana_cost > 40));


--exists
-- f1. exists: dragons that currently have a rider (friendship not ended)
SELECT d.dragon_name
FROM dragons d
WHERE EXISTS (SELECT 1
              FROM clan_members cm
              WHERE cm.dragon_id = d.dragon_id
                AND cm.end_date IS NULL);

-- f2. exists: elves with a strong power and (family starting with G or born before 1800)
SELECT e.elf_name, e.family_name
FROM elves e
WHERE EXISTS (SELECT 1
              FROM powers p
              WHERE p.elf_id = e.elf_id
                AND p.power_strength >= 600)
  AND (e.family_name LIKE 'G%' OR e.birth_year < '1800-01-01');


--subquery -> from
-- g1. average mana cost per element, keep only the expensive elements
SELECT t.element_type, t.avg_mana
FROM (SELECT element_type, AVG(mana_cost) AS avg_mana
      FROM spells
      GROUP BY element_type) t
WHERE t.avg_mana > 25;

-- g2. top + order by: fairies with the most dragons
SELECT TOP 3 x.fairy_name, x.dragon_count
FROM (SELECT f.fairy_id, f.fairy_name, COUNT(cm.dragon_id) AS dragon_count
      FROM fairies f
      LEFT JOIN clan_members cm ON f.fairy_id = cm.fairy_id
      GROUP BY f.fairy_id, f.fairy_name) x
ORDER BY x.dragon_count DESC;


--group by + having etc

-- h1. group by only: fairies per forest with oldest/youngest birth date
SELECT forest_id,
       COUNT(*) AS fairy_count,
       MIN(birth_year) AS oldest_birth,
       MAX(birth_year) AS youngest_birth
FROM fairies
WHERE forest_id IS NOT NULL
GROUP BY forest_id;

-- h2. group by + having : elements with at least 2 spells
SELECT element_type,
       COUNT(*) AS spell_count,
       SUM(mana_cost) AS total_mana,
       MAX(mana_cost) AS max_mana
FROM spells
GROUP BY element_type
HAVING COUNT(*) >= 2;

-- h3. group by + having + subquery: forests with at least the average number of fairies
SELECT forest_id, COUNT(*) AS fairy_count
FROM fairies
WHERE forest_id IS NOT NULL
GROUP BY forest_id
HAVING COUNT(*) >= (SELECT AVG(c * 1.0)
                    FROM (SELECT COUNT(*) AS c
                          FROM fairies
                          WHERE forest_id IS NOT NULL
                          GROUP BY forest_id) t);

-- h4. group by + having + subquery: elves whose total power beats the average power
SELECT e.elf_name,
       SUM(p.power_strength) AS total_strength,
       AVG(p.power_strength) AS avg_strength
FROM elves e
INNER JOIN powers p ON e.elf_id = p.elf_id
GROUP BY e.elf_id, e.elf_name
HAVING SUM(p.power_strength) > (SELECT AVG(power_strength) FROM powers);


--any all
-- i1. > any  (+ arithmetic)  : spells costing more than ANY water spell
SELECT spell_name, mana_cost, mana_cost * 2 AS double_cost
FROM spells
WHERE mana_cost > ANY (SELECT mana_cost FROM spells WHERE element_type = 'Water');

-- i1 rewritten with an aggregation operator (MIN)
SELECT spell_name, mana_cost, mana_cost * 2 AS double_cost
FROM spells
WHERE mana_cost > (SELECT MIN(mana_cost) FROM spells WHERE element_type = 'Water');

-- i2. > all  (+ arithmetic)  : powers stronger than ALL of Legolas' powers
SELECT power_name, power_strength, power_strength / 10 AS strength_level
FROM powers
WHERE power_strength > ALL (SELECT power_strength FROM powers WHERE elf_id = 2);

-- i2 rewritten with an aggregation operator (MAX)
SELECT power_name, power_strength, power_strength / 10 AS strength_level
FROM powers
WHERE power_strength > (SELECT MAX(power_strength) FROM powers WHERE elf_id = 2);

-- i3. = ANY : fairies living in a forest that has a hard quest
SELECT fairy_name
FROM fairies
WHERE forest_id = ANY (SELECT forest_id FROM quests WHERE difficulty_level >= 5);

-- i3 rewritten with IN
SELECT fairy_name
FROM fairies
WHERE forest_id IN (SELECT forest_id FROM quests WHERE difficulty_level >= 5);

-- i4. <> ALL : dragons that have never been ridden
SELECT dragon_name
FROM dragons
WHERE dragon_id <> ALL (SELECT dragon_id FROM clan_members);

-- i4 rewritten with NOT IN
SELECT dragon_name
FROM dragons
WHERE dragon_id NOT IN (SELECT dragon_id FROM clan_members);

--notes for myself

--union removes duplicates but union all keeps them and is faster
--inner returns only matching rows, left keeps all left table rows, right keeps all right rows, full keeps all sides, unmatched ones null
--in compares against a list of values
--exists only checks whether the subquery returns at least one row