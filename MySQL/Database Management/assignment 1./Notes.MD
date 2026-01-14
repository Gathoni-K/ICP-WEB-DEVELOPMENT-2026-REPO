# ER DIAGRAMS.

## Cardinality.

-Is important as it is how we determine how to structure our database, specifically where to put the foreign keys.

    CREATE TABLE Author(
        author_id INT PRIMARY KEY,
        name VARCHAR(50),
    );

    CREATE TABLE Book(
        book_id INT PRIMARY KEY,
        title VARCHAR(100),
        author_id INT,
        FOREIGN KEY(author_id) REFERENCES Author(author_id)
    );

-Prevents data redundancy.

-Ensures data integrity.

-Affects how we write our queries.

-In a one - many relationship, the foreign keys goes in the table on the 'many' side.

    One department having MANY doctors
    MANY doctors belonging to ONE department.

-Foreign keys goes in the Doctor table.

1.One - one;

-An entity in A associated with utmost one entity in B.

2.One - many.

-An entity in A associated with any numbe rof entities in B while an entity in B associated with at most one entity in A.

3.Many - many.

-An entity in A associated with ant numbers of entities in B and any entity in B is associated with any number of entities in A.


**Basic Pattern for 'CREATE TABLE'**

    CREATE TABLE TableName(
        //command above declares that we are making a new table.
        //for tableName use singular: Patient not Patients.
        columnName1 data_type constraints,
        //what we call our column, the data it holds, the rules for the column
        columnName2 data_type constraints,
        CONSTRAINT definitions
    );

-Common data types include:
    
    INT
    VARCHAR(50)
    CHAR(10)
    DATE
    TIME
    DATETIME
    DECIMAL(10,2)
    BOOLEAN
    TEXT

-Common constraints include:

    PRIMARY KEY
    //is the unique identifier for the row.
    NOT NULL
    //declares that the fiels must have a value
    UNIQUE
    //no 2 rows can have the same value.
    DEFAULT value
    //sets a default if nothing is provided.
    AUTO_INCREMENT
    //automatically increases (for IDs)
    FOREIGN KEY
    //links to another table

-General pattern for foreign key syntax:

    FOREIGN KEY(column_name) REFERENCES ParentTable(parent_column_name)
    //column_name - is the foreign key in the column of current table.
    ParentTable - the table we are to link to / the parent.
    parent_column_name - the column in the parent table, usually its primary key.

-The parent table must always be created before the child table.
-It needs to exist for it to be referenced.
