WITH monthly_events AS (
    SELECT 
        DATE_TRUNC('month', event_date) AS month,
        user_id,
        event_type
    FROM events
),

counts AS (
    SELECT 
        month,
        COUNT(DISTINCT CASE WHEN event_type = 'visit' THEN user_id END) AS visits,
        COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) AS carts,
        COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS purchases
    FROM monthly_events
    GROUP BY month
)

SELECT 
    month,
    visits,
    carts,
    purchases,
    ROUND(purchases * 100.0 / visits, 2) AS conversion_rate,
    CASE 
        WHEN visits - carts > carts - purchases THEN 'visit_to_cart'
        ELSE 'cart_to_purchase'
    END AS biggest_dropoff
FROM counts;
