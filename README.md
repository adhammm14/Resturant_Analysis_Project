# Restaurant Menu & Sales Analysis

**SQL · BigQuery · Exploratory Data Analysis**

Analysis of a restaurant's menu and order data in BigQuery to answer how the menu is priced,
what customers actually order, and which items drive the most revenue.

---

## The Question

A restaurant has a menu of items across several cuisine categories and a log of every order
placed. The operator wants to know: which items are worth keeping, which categories are
priced correctly, and what a typical order looks like.

---

## Data Model

Two tables joined on item ID:

| Table | Grain | Key columns |
|---|---|---|
| `menu_items` | One row per menu item | `menu_item_id`, `item_name`, `category`, `price` |
| `order_details` | One row per item within an order | `order_details_id`, `order_id`, `item_id`, `order_date` |

The join uses `SAFE_CAST(item_id AS INT64)` because `item_id` arrives as a string in the
order table — `SAFE_CAST` returns `NULL` instead of failing on malformed values, so a few
bad rows don't kill the whole query.

---

## Analysis Files

| File | What it answers |
|---|---|
| `Menu Discover.sql` | Menu size, cheapest and most expensive items overall and within a category, and average price by category |
| `Orders Discover.sql` | Date range covered, total orders, total items sold, items per order, and unusually large orders (>12 items) |
| `Insights From Menu & Orders.sql` | Joins both tables — most-ordered items by category, highest-spend orders, and order counts per item |

---

## Key Findings

> **Fill this in.** These queries produce the numbers; the README needs to state the answers.
> A recruiter reading a portfolio project wants the conclusion, not the query. Aim for four
> lines in this shape:

1. **Most-ordered item is [item] with N orders** — while [category] has the highest average
   price at $X, it accounts for only Y% of orders.
2. **Average order contains N items and totals $X** — orders above 12 items are rare
   (N of total) but represent $X in revenue.
3. **[Category] is over/under-priced relative to demand** — average price $X but only N orders
   across the period, versus [category] at $Y and N orders.
4. **The dataset covers [date range]** — N orders and N items sold in total.

---

## Tools & Stack

| Layer | Tool |
|---|---|
| Data Warehouse | Google BigQuery |
| Analysis | SQL — CTEs, joins, subqueries, aggregation, `SAFE_CAST` |

---

## How to Reproduce

1. Load `menu_items` and `order_details` into a BigQuery dataset.
2. Update the table references at the top of each `.sql` file to point at your project.
3. Run in order: `Menu Discover` → `Orders Discover` → `Insights From Menu & Orders`.

---

## About

Built as a portfolio project to demonstrate exploratory SQL analysis — profiling an unfamiliar
dataset, joining across tables with imperfect types, and turning raw order logs into
menu-level business questions.
