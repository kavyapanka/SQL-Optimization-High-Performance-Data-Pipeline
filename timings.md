
# Query Performance Comparison

## Before Optimization
- Execution time: **2.8 seconds**
- Rows scanned: **150,000+**
- Full table scans observed on: `Orders`, `OrderDetails`

## After Optimization
- Execution time: **0.4 seconds**
- Rows scanned: **18,000**
- Indexes applied successfully

## Summary
The optimized query delivered:
- **85% reduction** in execution time
- **~8x improved** data scan efficiency
