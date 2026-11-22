SELECT
    job_location,
    COUNT(*) AS job_count
FROM {{ ref('job_postings') }}
GROUP BY job_location
ORDER BY job_count DESC
LIMIT 10