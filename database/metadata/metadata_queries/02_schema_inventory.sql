SELECT
    t.name AS TableName,
    s.name AS SchemaName,
    SUM(CASE WHEN c.column_id IS NOT NULL THEN 1 ELSE 0 END) AS TotalColumns,
    SUM(CASE WHEN pk.column_id IS NOT NULL THEN 1 ELSE 0 END) AS PrimaryKeyColumns
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
LEFT JOIN sys.columns c
    ON t.object_id = c.object_id
LEFT JOIN (
    SELECT
        ic.object_id,
        ic.column_id
    FROM sys.indexes i
    JOIN sys.index_columns ic
        ON i.object_id = ic.object_id
       AND i.index_id = ic.index_id
    WHERE i.is_primary_key = 1
) pk
    ON c.object_id = pk.object_id
   AND c.column_id = pk.column_id
GROUP BY
    t.name,
    s.name
ORDER BY
    t.name;

SELECT name
FROM sys.tables
ORDER BY name;

SELECT name
FROM sys.tables
ORDER BY name;
