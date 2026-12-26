# Zippto Night Owl — Are Late-Night Orders Making Money or Losing It?

**India AI Open · Round 2 · Data Analyst (Gen AI), Build level**
**Mahesh Pensalwar**

Zippto launched midnight–4 AM delivery in 4 cities on 28 Sep 2026 and gave
free delivery to a random half of customers. I cleaned 16 weeks of order
data to check whether the night service makes money or loses it.

## My recommendation: reduce the night service, not end it

1. Night orders lose **Rs 24.36 per order**, while day orders earn
   **Rs 94.88**. The biggest loss is in Hyderabad (Rs 54.67 per order)
   and in the 3–4 AM hour (Rs 128 per order), because there are too few
   orders to cover the fixed store cost.
2. But **85.7%** of night customers order again, and the 12–1 AM hour
   already makes a small profit of **Rs 3.97 per order**. Ending the
   service will lose these loyal customers.
3. Free delivery increased night orders by **14.9%** overall, but the
   effect went down from 36.6% in week 1 to almost zero in week 8.
   So free delivery should be stopped.

**Plan:** Keep full night service in Bengaluru and Mumbai. In Hyderabad
and Gurugram, run fewer stores and only till 2 AM. Stop free delivery.
Check again after 4 weeks.

## Files in this repo

- `zippto.ipynb` — my Jupyter notebook: data cleaning, margin calculation,
  answers to the 12 questions, experiment analysis, charts and SQL check
- `Data/` — the dataset files used by the notebook
- `queries.sql` — SQL cross-check queries
- `dashboard/` — live dashboard (city and hour filters)
- `report.pdf` — full report with data quality, unit economics,
  experiment readout, CFO memo and AI judgment
- Chart images from the notebook analysis

## Key answers

| # | Answer |
|---|--------|
| Q1 | Clean delivered orders: **316,981** |
| Q2 | Net GMV: Bengaluru Rs 3.21 Cr > Mumbai Rs 2.92 Cr > Gurugram Rs 1.70 Cr > Hyderabad Rs 1.68 Cr |
| Q3 | Night share since launch: **16.89%** |
| Q4 | AOV night Rs 475.08, day Rs 575.30 |
| Q5 | On-time night 80.3%, day 66.6% |
| Q6 | Margin/order night **−Rs 24.36**, day **+Rs 94.88** |
| Q7 | Worst city: **Hyderabad** (−Rs 54.67) |
| Q8 | Night repeat rate: **85.7%** |
| Q9 | Refund rate night 2.72%, day 1.81% |
| Q10 | Duplicates removed: **3,702** |
| Q11 | UTC rows: **102,224** |
| Q12 | Free 0.7467 vs control 0.6501 orders/user, lift **+14.9%** |
