SELECT

    order_id,

    net_amount,

    gross_amount

    {% if target.name == 'prod' %}

    ,

    ROUND(
        net_amount
        /
        NULLIF(gross_amount,0)
        * 100,
        2
    ) AS effective_margin_pct

    {% endif %}

FROM {{ ref('stg_orders') }}