/* ===========================================================
   Constraint Inventory
   Includes:
   - CHECK Constraints
   - DEFAULT Constraints
   - UNIQUE Constraints
=========================================================== */

------------------------------------------------------------
-- CHECK CONSTRAINTS
------------------------------------------------------------
SELECT
    'CHECK' AS ConstraintType,
    s.name AS SchemaName,
    t.name AS TableName,
    cc.name AS ConstraintName,
    cc.definition AS Definition
FROM sys.check_constraints cc
JOIN sys.tables t
    ON cc.parent_object_id = t.object_id
JOIN sys.schemas s
    ON t.schema_id = s.schema_id

UNION ALL

------------------------------------------------------------
-- DEFAULT CONSTRAINTS
------------------------------------------------------------
SELECT
    'DEFAULT',
    s.name,
    t.name,
    dc.name,
    dc.definition
FROM sys.default_constraints dc
JOIN sys.tables t
    ON dc.parent_object_id = t.object_id
JOIN sys.schemas s
    ON t.schema_id = s.schema_id

UNION ALL

------------------------------------------------------------
-- UNIQUE CONSTRAINTS
------------------------------------------------------------
SELECT
    'UNIQUE',
    s.name,
    t.name,
    kc.name,
    'Unique Constraint'
FROM sys.key_constraints kc
JOIN sys.tables t
    ON kc.parent_object_id = t.object_id
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE kc.type = 'UQ'

ORDER BY
    ConstraintType,
    TableName;
