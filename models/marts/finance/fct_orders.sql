WITH payment AS (
    SELECT * FROM {{ ref("stg_stripe__payment")}}
),

orders AS (
    SELECT * FROM {{ ref("stg_jaffle_shop__orders")}}
),

payment_orders AS (
    SELECT order_id,
           SUM(CASE WHEN payment_status = 'success' THEN payment_amount END) AS amount

    FROM payment
    GROUP BY order_id
),

final AS (
    SELECT orders.order_id,
           orders.customer_id,
           orders.order_date,
           payment_orders.amount

    FROM payment_orders
    INNER JOIN orders
    ON payment_orders.order_id = orders.order_id
)

SELECT * FROM final