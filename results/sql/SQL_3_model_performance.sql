
        SELECT
            model,
            variant,
            AVG(macro_f1) AS macro_f1
        FROM gold_metrics
        WHERE split = 'test'
        GROUP BY model, variant
        ORDER BY model, variant
    