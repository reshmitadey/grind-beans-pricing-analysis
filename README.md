# Grind Beans: Pricing and Margin Analysis

*Power BI and SQL pricing analysis identifying low-margin products and recommending price increases or discontinuation.*

## Business problem
Management reported a significant decline in profit margin, which they attributed
to rising cost of goods sold (COGS), tariffs and other factors. The brief had three tasks:
1. Identify all products with a Gross Margin % (GMP) below 30% in Q3 2025.
2. Build a dashboard showing year-over-year GMP and revenue by category, product and region.
3. Recommend which items need a price increase or discontinuation.

## Tools
SQL Server (SSMS) | Power BI | DAX

## Data
Order data for 2023 to 2025 (three yearly tables), plus customer and product tables.
[Add source, e.g. "Practice dataset provided as part of ..."]. Total revenue in the
dataset is 871K across about 11K units, covering 25 products in 5 categories and 4 regions.

## Approach
1. **Data preparation (SQL):** combined the three yearly order tables with `UNION ALL`,
   joined customer and product data, and imputed missing revenue as Price x Quantity.
   See [`sql/order_details_view.sql`](sql/order_details_view.sql).
2. **Modelling (Power BI):** star schema with a Dim_Date table, with customer and
   product dimensions related to the order view.
3. **Measures (DAX):** Gross Margin %, YoY change, COGS per unit, COGS per unit index,
   and the price increase required to reach 30% GMP.
4. **Analysis:** three report pages, one for each management task.

## Key findings
- **6 of 25 products fell below 30% GMP in Q3 2025**, representing 12.7% of Q3 revenue.
- **Overall GMP fell from 56.3% (Q3 2024) to 52.6% (Q3 2025), a drop of 3.7 percentage points.**
- **Margin fell in all five categories year-over-year.** Accessories (-1.4 pts) and
  Grinders & Brewers (-1.2 pts) fell most.
- **COGS per unit for the low-margin products is 10% above its 2023 level**
  (+5% in 2024 and +5% in 2025).
- The three weakest products (Minimalist Keychain, Chemex Filters, Logo Hoodie)
  have a GMP of about 12% and together make up only about 3.5% of Q3 revenue.

## Recommendations
| Product | Q3 2025 GMP | Price increase needed for 30% GMP | Action |
|---|---|---|---|
| Minimalist Keychain | 11.98% | 25.7% | Raise price significantly or discontinue |
| Chemex Filters (100 pack) | 12.00% | 25.7% | Raise price significantly or discontinue |
| Logo Hoodie (Black) | 12.03% | 25.7% | Raise price significantly or discontinue |
| Gooseneck Electric Kettle | 25.52% | 6.4% | Raise price |
| Branded Ceramic Mug (Large) | 27.99% | 2.9% | Raise price |
| Pour-Over Starter Kit | 28.97% | 1.5% | Raise price |

Required increase = COGS per unit / 0.70 / current price - 1.

For the three products needing about 26%, a rise that large may not be absorbed by
the market. If demand drops, they are the discontinuation candidates, and doing so
would put little revenue at risk.

## Dashboard preview
### Page 1: Products below 30% GMP (Q3 2025)
![Page 1](images/page1_low_margin_products.png)

### Page 2: Year-over-year GMP and revenue
![Page 2](images/page2_yoy_gmp_revenue.png)

### Page 3: Rising costs and pricing recommendations
![Page 3](images/page3_recommendations.png)

## Assumptions and limitations
- Recommendations assume no volume loss after a price change. Price elasticity
  cannot be estimated from this data.
- The data shows that unit costs rose, but not why, so tariffs cannot be
  confirmed as the cause.
- Recommendations are based on Q3 2025. A product needing a rise of about 26% is
  flagged as a discontinuation candidate. This is a judgment call, not a data rule.
- Average price and cost figures are affected by product mix, so product-level
  views are used for conclusions.

## Files
- `sql/order_details_view.sql`: view used as the Power BI source
- `images/`: dashboard screenshots
- `sql/order_details_view.sql`: view used as the Power BI source
- `images/`: dashboard screenshots
- `powerbi/`: report file [include only if you uploaded it]
