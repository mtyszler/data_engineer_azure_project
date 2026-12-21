# Data Integration Pipelines for NYC Payroll Analytics

**Status:** Work in progress

This project is part of Udacity's *Data Engineering with Microsoft Azure* program. The goal is to build an Azure data pipeline that makes it easier to analyze how New York City agencies spend money on salaries and overtime.

## Planned workflow

1. Read employee master data and monthly agency payroll records from CSV files in Azure Data Lake Storage Gen2.
2. Use Azure Data Factory to ingest the source data and prepare views in Azure SQL Database.
3. Aggregate payroll data with Azure Data Factory mapping data flows and write the results back to the data lake.
4. Expose the summaries through an external table in Azure Synapse Analytics so they can be queried with SQL.

Setup and run instructions will be added as the pipeline takes shape.
