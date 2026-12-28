# olist-ecommerce-analysis

Data Cleaning and Preparation
Data preparation was performed using Power Query in Power BI.

Headers: The first row of product_category_name_translation was promoted to headers.
Duplicate checks: Potential duplicates were checked across all tables.
Review analysis: Repeated review_id values associated with different order_id values were identified in olist_order_reviews_dataset. These records were preserved to avoid deleting potentially relevant information.
Payment correction: The payment_value column was imported without its decimal places. A calculated column, payment_value_corrigido, was created by dividing the original values by 100 and setting the data type to Decimal Number.
Validation: The corrected total was compared with the SQL query result, reaching approximately R$ 16,008,872.12.
