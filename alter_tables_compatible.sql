USE sakura_inventory;

-- Compatible script: add category_id column and index if missing for each business product table
-- Works on MySQL versions that don't support ALTER ... ADD COLUMN IF NOT EXISTS

DELIMITER $$
CREATE PROCEDURE add_column_if_missing(tbl VARCHAR(100), colname VARCHAR(100), coldef VARCHAR(255))
BEGIN
  DECLARE cnt INT DEFAULT 0;
  SELECT COUNT(*) INTO cnt FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = tbl AND COLUMN_NAME = colname;
  IF cnt = 0 THEN
    SET @s = CONCAT('ALTER TABLE `', tbl, '` ADD COLUMN ', coldef);
    PREPARE stmt FROM @s;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END$$

CREATE PROCEDURE add_index_if_missing(tbl VARCHAR(100), idxname VARCHAR(100), collist VARCHAR(255))
BEGIN
  DECLARE icnt INT DEFAULT 0;
  SELECT COUNT(*) INTO icnt FROM information_schema.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = tbl AND INDEX_NAME = idxname;
  IF icnt = 0 THEN
    SET @s = CONCAT('CREATE INDEX ', idxname, ' ON `', tbl, '` (', collist, ')');
    PREPARE stmt FROM @s;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END$$

DELIMITER ;

-- Run for each product table
CALL add_column_if_missing('kiran_electronics_products','category_id','`category_id` INT');
CALL add_index_if_missing('kiran_electronics_products','idx_catid','`category_id`');

CALL add_column_if_missing('vaishali_s_kitchen_products','category_id','`category_id` INT');
CALL add_index_if_missing('vaishali_s_kitchen_products','idx_catid','`category_id`');

CALL add_column_if_missing('harshita_crochet_products','category_id','`category_id` INT');
CALL add_index_if_missing('harshita_crochet_products','idx_catid','`category_id`');

-- Ensure optional user columns
CALL add_column_if_missing('users','website','`website` VARCHAR(255)');
CALL add_column_if_missing('users','contact','`contact` VARCHAR(100)');

-- Drop helper procedures (cleanup)
DROP PROCEDURE IF EXISTS add_column_if_missing;
DROP PROCEDURE IF EXISTS add_index_if_missing;

SELECT 'Done' AS status;
