/* ============================================================================
   PROJECT: BRAZILIAN E-COMMERCE (OLIST) END-TO-END SQL ANALYSIS
   AUTHOR:  Alapaka Sandeep
   TOOL:    MySQL Workbench (Database: olist_ecommerce | ~1.55M Total Records)
   FILE:    06_executive_storytelling_and_recommendations.sql
   ============================================================================

   1. EXECUTIVE SUMMARY & DATASET OVERVIEW
   ----------------------------------------------------------------------------
   This analysis evaluates 99,441 marketplace orders across 9 relational tables 
   (customers, orders, order_items, order_payments, order_reviews, products, 
   sellers, geolocation, and category_translation). 

   Before analysis, data cleaning resolved 610 uncategorized products, mapped 
   missing Portuguese-to-English translations, deduplicated 1,000,163 raw 
   geolocation coordinates into 19,015 unique zip prefixes (geolocation_clean), 
   and isolated 96,470 valid delivered orders (vw_clean_delivered_orders).

   Key Headline Metrics:
   - Total Clean Delivered Orders : 96,470
   - Unique Customers             : 93,350
   - Total Product Revenue        : R$ 13,220,248.93
   - Total Freight Revenue        : R$ 2,198,145.90
   - Total Gross Merchandise Value: R$ 15,418,394.83
   - Average Order Value (AOV)    : R$ 159.83

   2. KEY BUSINESS INSIGHTS (DATA STORYTELLING)
   ----------------------------------------------------------------------------
   A. Strong Growth & Black Friday Seasonality
      - Monthly GMV scaled steadily throughout 2017, culminating in a massive 
        Black Friday peak in November 2017 (7,288 delivered orders generating 
        R$ 1,153,229.37 in GMV).

   B. Category Revenue vs. Logistics Cost Trade-Off
      - Health & Beauty is the #1 revenue driver (R$ 1,233,131.72 across 8,647 
        orders), followed by Watches & Gifts (R$ 1,165,898.98) and Bed, Bath & 
        Table (R$ 1,023,434.76; #1 in unit volume with 10,953 units sold).
      - High-margin, compact categories like Watches & Gifts maintain a freight-to-
        price ratio of just 8.4%, whereas bulky categories like Furniture & Decor 
        (23.7%) and Housewares (23.2%) carry nearly 3x the shipping burden.

   C. Credit Card Installments Power Conversion
      - Credit cards account for 78.46% of total paid volume (R$ 12.10M across 
        74,297 orders) with an average of 3.5 installments, demonstrating that 
        installment financing is critical for Brazilian e-commerce conversion.
      - Boleto (cash bank slips) represents the second-largest method at 17.96%.

   D. Delivery Delays Are the #1 Driver of 1-Star Reviews
      - While 93.34% of orders arrived on or before the estimated date with a 
        strong 4.29 average star rating, the 6.66% of late deliveries (6,381 
        orders) averaged 33.8 days in transit and collapsed to a 2.27 rating—
        with 53.7% receiving a 1-star review (vs. only 6.6% for on-time orders).
      - Geographically, Sao Paulo (SP) enjoys fast 8.7-day average delivery 
        (4.25 rating), while key markets like Rio de Janeiro (RJ: 12.1% late, 
        3.96 rating) and Bahia (BA: 19.3 avg days, 3.93 rating) face severe 
        carrier bottlenecks.

   E. Massive Untapped Customer Retention Opportunity
      - 97.00% of Olist buyers (90,549 customers) purchased only once.
      - However, the 3.00% repeat buyers (2,801 customers) generated nearly 2x 
        higher Customer Lifetime Value (R$ 308.53 vs. R$ 160.73), proving that 
        converting even a small fraction of one-time buyers drives outsized GMV.

   3. ACTIONABLE BUSINESS RECOMMENDATIONS
   ----------------------------------------------------------------------------
   1. Fix Regional Logistics Bottlenecks (RJ & Northeast States):
      Partner with regional 3PL carriers or incentivize seller fulfillment hubs 
      closer to Rio de Janeiro (RJ) and Bahia (BA) to cut late deliveries below 
      5% and recover sub-4.0 customer review scores.

   2. Launch Post-Purchase Retention Campaigns:
      Target the 90,549 one-time buyers with automated 30-day post-delivery 
      discount vouchers in high-repeat categories (Health & Beauty, Bed/Bath) 
      to lift repeat purchase rate from 3% toward 8–10%.

   3. Optimize Freight Subsidies on Bulky Categories:
      Introduce bundled shipping thresholds or seller freight co-op rates for 
      Furniture & Decor and Housewares (currently >23% freight ratio) to 
      prevent cart abandonment without eroding seller margins.

   4. Scale Inventory & Installment Campaigns Ahead of Q4 Peak:
      Pre-stage top seller inventory in SP/MG/PR hubs before October and promote 
      3x–6x interest-free credit card installments to maximize Black Friday GMV.
   ============================================================================ */