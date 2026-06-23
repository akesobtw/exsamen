SELECT 
    p.post_id,
    (COUNT(CASE WHEN a.action_type='like' THEN 1 END)
   + COUNT(CASE WHEN a.action_type='comment' THEN 1 END)
   + COUNT(CASE WHEN a.action_type='share' THEN 1 END))::float
   / NULLIF(COUNT(CASE WHEN a.action_type='view' THEN 1 END),0) 
   AS engagement_rate
FROM Posts p
LEFT JOIN Activities a ON p.post_id = a.post_id
GROUP BY p.post_id;

SELECT user_id, COUNT(*) AS actions
FROM Activities
GROUP BY user_id
ORDER BY actions DESC
LIMIT 5;

SELECT user_id,
       AVG(daily_comments) AS avg_comments_per_day
FROM (
    SELECT user_id, DATE(timestamp) AS day,
           COUNT(*) AS daily_comments
    FROM Activities
    WHERE action_type='comment'
    GROUP BY user_id, DATE(timestamp)
) t
GROUP BY user_id;

SELECT p.post_id
FROM Posts p
LEFT JOIN Activities a ON p.post_id = a.post_id
GROUP BY p.post_id, p.published_at
HAVING 
    MAX(p.published_at) < NOW() - INTERVAL '7 days'
    AND SUM(CASE WHEN a.action_type='view' THEN 1 ELSE 0 END)=0
    AND SUM(CASE WHEN a.action_type='like' THEN 1 ELSE 0 END)=0;

    SELECT DISTINCT user_id,
       MIN(timestamp) OVER (PARTITION BY user_id) AS first_activity,
       MAX(timestamp) OVER (PARTITION BY user_id) AS last_activity
FROM Activities;