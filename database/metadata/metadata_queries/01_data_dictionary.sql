SELECT
    t.name AS TableName,
    c.column_id AS OrdinalPosition,
    c.name AS ColumnName,
    ty.name AS DataType,
    c.max_length AS MaxLength,
    c.precision,
    c.scale,
    c.is_nullable,
    c.is_identity,
    dc.name AS DefaultConstraint,
    OBJECT_DEFINITION(dc.object_id) AS DefaultValue
FROM sys.tables t
INNER JOIN sys.columns c
    ON t.object_id = c.object_id
INNER JOIN sys.types ty
    ON c.user_type_id = ty.user_type_id
LEFT JOIN sys.default_constraints dc
    ON c.default_object_id = dc.object_id
ORDER BY
    t.name,
    c.column_id;
