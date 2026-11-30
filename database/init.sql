
-- Initialize the supermarket sales database

-- Create the branches and sales tables.
\i /project-database/schema.sql

-- Create the CSV import table.
\i /project-database/import.sql

-- Insert the three supermarket branches.
INSERT INTO branches (branch_id, city)
VALUES
    ('Alex', 'Yangon'),
    ('Cairo', 'Mandalay'),
    ('Giza', 'Naypyitaw');

-- Import the supermarket sales CSV file.
COPY sales_import
FROM '/project-data/SuperMarket Analysis.csv'
WITH (FORMAT csv, HEADER true);

-- Transfer the data into the sales table.
\i /project-database/load_sales.sql

-- Verify the number of sales transactions.
SELECT COUNT(*) AS total_transactions
FROM sales;
