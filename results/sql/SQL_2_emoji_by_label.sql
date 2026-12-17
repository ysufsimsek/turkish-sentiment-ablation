
        SELECT
            label,
            AVG(emoji_count) AS avg_emoji_count
        FROM silver_features
        GROUP BY label
    