# Grind Beans: Pricing and Margin Analysis
*Power BI and SQL pricing analysis identifying low-margin products and recommending price increases or discontinuation.*

## Business problem
Management reported a significant decline in profit margin driven by rising COGS
and tariffs. The task: identify products below 30% gross margin in Q3 2025,
build a YoY dashboard, and recommend price increases or discontinuations.

## Tools
SQL Server (SSMS) | Power BI | DAX

## Data
Orders 2023-2025 (3 tables), customers, products. [Source/description here]

## Approach
1. **Data preparation (SQL):** combined three yearly order tables with UNION ALL,
   joined customer and product data, and imputed NULL revenue as Price x Quantity.
2. **Modelling (Power BI):** star schema with a Dim_Date table; fact table plus
   customer and product dimensions.
3. **Measures (DAX):** Gross Margin %, YoY change, COGS per unit, required price
   increase to reach 30% GMP.
4. **Analysis:** three report pages mapped to the three management tasks.

## Key findings
- X of Y products fell below 30% GMP in Q3 2025
- GMP fell in every category YoY; [category] declined most
- COGS per unit rose Z% while realized prices were flat
(Replace with your actual numbers.)

## Recommendations
| Product | Q3 2025 GMP | Required price increase | Action |
|---|---|---|---|
| ... | ... | ... | Price increase / Discontinue |

## Dashboard preview
![Page 1](images/page1_low_margin_products.png)
![Page 2](images/page2_yoy_gmp_revenue.png)
![Page 3](images/page3_recommendations.png)

## Assumptions and limitations
- Revenue imputed for N rows (Price x Quantity)
- Recommendations assume no volume loss after price changes (elasticity not
  measurable from this data)
- 10% required-increase cutoff for "price increase" vs. "discontinue" is an assumption

## Files
- `sql/order_details_view.sql`: view used as the Power BI source
- `powerbi/`: report file
