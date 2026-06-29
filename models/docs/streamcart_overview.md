{% docs streamcart_pipeline %}

# StreamCart dbt Pipeline

This project builds an end-to-end analytics pipeline for the StreamCart e-commerce platform using dbt Core and Snowflake.

## Layers

### Sources
Raw JSON data is ingested into Snowflake from the StreamCart application.

### Staging
The staging layer cleans, standardizes and validates raw data while applying business rules.

### Intermediate
Intermediate models join and enrich datasets to prepare reusable business entities.

### Marts
Fact and dimension tables are created for reporting and analytics.

## Owner

Data Engineering Team

{% enddocs %}