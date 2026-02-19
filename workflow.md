
# SQL Optimization Workflow

## 1. Problem Identification
- Reports were slow due to heavy joins and subqueries.
- Tables were performing full scans due to missing indexes.

## 2. Analysis Performed
- Reviewed EXPLAIN/Execution Plans.
- Identified hotspots such as:
  - Subqueries without indexing
  - Unoptimized joins
  - Repeated filters on non-indexed columns

## 3. Optimization Actions
- Replaced subqueries with join operations.
- Added selective indexing on date fields, high-cardinality columns, and frequently filtered attributes.
- Simplified logic and reduced unnecessary operations.
- Reordered filters to improve selectivity early.

## 4. Outcome
- Query became 85% faster.
- Reduced server load.
- Improved report refresh times.
