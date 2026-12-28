Walmart Data Analysis Project

Project Overview

This project focuses on analyzing Walmart's historical sales data using a cloud-based data engineering pipeline and Python data analytics tools.

Three datasets were uploaded to an AWS S3 bucket and subsequently ingested into the Snowflake cloud data platform. The datasets were staged in Snowflake and then loaded into the **Raw Layer** using dbt (Data Build Tool).

From the Raw Layer, the data was further processed and transformed into the **Silver Layer**, where data cleaning, preparation, and transformations were performed based on the project's analytical requirements.

The transformed data was then extracted into a Python notebook, converted into Pandas DataFrames, and merged into a consolidated dataset. The resulting dataset was downloaded and further processed for exploratory data analysis and visualization.

Finally, using **Python, Pandas, Matplotlib, and Jupyter Notebook**, I developed a collection of charts and interactive-style dashboards locally to explore Walmart's weekly sales performance and identify trends and patterns across different business dimensions.

Tools and Technologies Used

AWS S3: Cloud storage for the source datasets.
Snowflake: Cloud-based data warehousing and data staging.
dbt: Data transformation and management across the Raw and Silver layers.
Python: Data extraction, processing, and analysis.
Pandas: Data cleaning, manipulation, and merging.
Matplotlib: Data visualization and dashboard development.
Jupyter Notebook: Local development and analytical environment.

Dashboards and Visualizations

The project includes the following dashboards and visualizations:

1. Walmart Weekly Sales Dashboard
2. Weekly Sales by Temperature and Year
3. Weekly Sales by Store Type and Month
4. Fuel Price Analysis by Year
5. Weekly Sales by Year, Month, and Day
6. Weekly Sales by CPI
7. Walmart Department-Wise Weekly Sales Dashboard
8. Markdown Sales by Year and Store Dashboard
9. Weekly Sales by Store Type
10. Weekly Sales by Store Size

Project Outcome

This project demonstrates an end-to-end data analytics workflow, starting with cloud-based data storage and ingestion, followed by data warehousing, transformation, extraction, and analysis.

The resulting visualizations provide insights into Walmart's sales performance across different stores, departments, time periods, economic indicators, and other business factors. They help identify sales trends, compare performance, and support data-driven business decisions.
