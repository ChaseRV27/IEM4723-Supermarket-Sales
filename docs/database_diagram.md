
# Database Relationship Diagram

The Supermarket Sales Analytics System uses two main relational tables: branches and sales.

```mermaid
erDiagram
    branches ||--o{ sales : contains

    branches {
        VARCHAR branch_id PK
        VARCHAR city
    }

    sales {
        VARCHAR invoice_id PK
        VARCHAR branch_id FK
        VARCHAR customer_type
        VARCHAR gender
        VARCHAR product_line
        NUMERIC unit_price
        INTEGER quantity
        NUMERIC tax_5_percent
        NUMERIC sales
        DATE sale_date
        TIME sale_time
        VARCHAR payment
        NUMERIC cogs
        NUMERIC gross_margin_percentage
        NUMERIC gross_income
        NUMERIC rating
    }
```

## Relationship Explanation

- The branches table stores the branch name and city.
- The sales table stores individual supermarket transactions.
- branch_id is the primary key in branches.
- invoice_id is the primary key in sales.
- sales.branch_id is a foreign key referencing branches.branch_id.
- One branch can have many sales transactions.
- Each sales transaction belongs to one branch.

The sales_import table is a staging table used to load
CSV data. It is not part of the main relational design.


## Database Normalization

Our main database design follows Third Normal Form (3NF)
for the branch and transaction information.

### First Normal Form (1NF)

Each table contains individual values in its columns.
Each sales transaction has a unique invoice_id, and
each branch has a unique branch_id.

### Second Normal Form (2NF)

Both main tables have a single-column primary key.

All non-key attributes depend on their table's
primary key, so there are no partial dependencies
on a composite primary key.

### Third Normal Form (3NF)

Branch information is stored separately from
individual sales transactions.

The branches table contains branch_id and city.
The sales table references the branches table
using branch_id as a foreign key.

This avoids repeatedly storing the branch's city
with every sales transaction.

### Design Decisions

The original CSV contains calculated financial fields,
including sales, tax, cost of goods sold, and gross income.

We retained these values in the sales table so the
dashboard can report the original transaction amounts.

These stored calculated values introduce some
redundancy, but they preserve the original dataset
and simplify reporting.

The sales_import table is used only for loading
the CSV and is not part of the main relational design.
