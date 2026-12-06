USE TPCH;

CREATE TABLE Region_Cascade_Demo (
    regionkey INT NOT NULL,
    CONSTRAINT PK_Region_Cascade_Demo PRIMARY KEY (regionkey)
) ENGINE = InnoDB;
 
CREATE TABLE Nation_Cascade_Demo (
    nationkey INT NOT NULL,
    regionkey INT NOT NULL,
    CONSTRAINT PK_Nation_Cascade_Demo PRIMARY KEY (nationkey),
    CONSTRAINT FK_Nation_Cascade_Demo
        FOREIGN KEY (regionkey)
        REFERENCES Region_Cascade_Demo(regionkey)
        ON DELETE CASCADE
) ENGINE = InnoDB;
 
INSERT INTO Region_Cascade_Demo VALUES (901), (902);
INSERT INTO Nation_Cascade_Demo VALUES (911, 901), (912, 901), (913, 902);
 
SELECT 'before' AS phase, COUNT(*) AS linked_nations
FROM Nation_Cascade_Demo
WHERE regionkey = 901;
 
DELETE FROM Region_Cascade_Demo
WHERE regionkey = 901;
 
SELECT 'after' AS phase, COUNT(*) AS linked_nations
FROM Nation_Cascade_Demo
WHERE regionkey = 901;
 
SELECT nationkey, regionkey
FROM Nation_Cascade_Demo
ORDER BY nationkey;
 
DROP TABLE Nation_Cascade_Demo;
DROP TABLE Region_Cascade_Demo;