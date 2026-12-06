# Vrinda Store Sales and Fulfillment

Used SQLite and Power BI to analyze 31,047 retail order lines and 28,471 distinct order IDs from Vrinda Store's 2022 workbook.

| Question | Finding |
| --- | --- |
| Which month had the strongest delivered sales? | March 2022, INR 1,825,897 |
| Which category sold the most delivered units? | Set, 11,820 units |
| How did Amazon perform on fulfillment? | 9,727 fully delivered order-channel pairs out of 10,607 (91.70%) |

Total delivered sales were INR 19,710,544. Sales and units use rows marked Delivered. For delivery rates, an order is fully delivered on a channel when every line for that order on that channel is marked Delivered. An order ID may occur on more than one sales channel.

## Explore the project

- [analysis.sql](analysis.sql) answers three questions about peak month, delivered units by category, and fully delivered orders by channel.
- [schema.sql](schema.sql) defines the order-line table. Run it in SQLite, import your copy of the order-line data matching this schema, and then run the analysis.
- [results.csv](results.csv) contains the published monthly sales, top five categories, and delivery figures by channel.
- [power-bi-measures.dax](power-bi-measures.dax) documents the measures behind the Power BI report. The original report has a Channel slicer and shows how sales and fulfillment change with that selection.
