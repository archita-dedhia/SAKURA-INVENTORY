USE sakura_inventory;

-- Add category_id column to product tables if it doesn't exist.
-- MySQL 8+ supports ADD COLUMN IF NOT EXISTS; if your server is older, run the ALTER TABLE only for tables that don't have this column.

ALTER TABLE kiran_electronics_products ADD COLUMN IF NOT EXISTS category_id INT;
ALTER TABLE vaishali_s_kitchen_products ADD COLUMN IF NOT EXISTS category_id INT;
ALTER TABLE harshita_crochet_products ADD COLUMN IF NOT EXISTS category_id INT;

-- Add a non-unique index to speed up lookups (optional)
ALTER TABLE kiran_electronics_products ADD INDEX IF NOT EXISTS idx_catid (category_id);
ALTER TABLE vaishali_s_kitchen_products ADD INDEX IF NOT EXISTS idx_catid (category_id);
ALTER TABLE harshita_crochet_products ADD INDEX IF NOT EXISTS idx_catid (category_id);
