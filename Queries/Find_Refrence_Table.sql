

-- Which tables refrencing this table


SELECT
    fk.name AS ForeignKeyName,
    parent.name AS ReferencingTable,
    parent_col.name AS ReferencingColumn,
    referenced.name AS ReferencedTable,
    referenced_col.name AS ReferencedColumn
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id
INNER JOIN sys.tables parent
    ON fkc.parent_object_id = parent.object_id
INNER JOIN sys.columns parent_col
    ON fkc.parent_object_id = parent_col.object_id
    AND fkc.parent_column_id = parent_col.column_id
INNER JOIN sys.tables referenced
    ON fkc.referenced_object_id = referenced.object_id
INNER JOIN sys.columns referenced_col
    ON fkc.referenced_object_id = referenced_col.object_id
    AND fkc.referenced_column_id = referenced_col.column_id
WHERE referenced.name = 'UserRoles';



