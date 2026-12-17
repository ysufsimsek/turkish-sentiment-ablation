
        SELECT rating, COUNT(*) AS review_count
        FROM bronze_reviews
        GROUP BY rating
        ORDER BY rating
    