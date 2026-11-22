SELECT
    DATE_TRUNC('month', search_date) AS month,
    search_term,
    COUNT(*) AS jobs_count
FROM {{ ref('job_postings') }}
GROUP BY  DATE_TRUNC('month', search_date), search_term
ORDER BY month, search_term