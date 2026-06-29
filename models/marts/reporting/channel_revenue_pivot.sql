{{ 
    config(schema = 'STREAMCART_SCHEMA') 
}}

SELECT

    order_date,

    {{ dbt_utils.pivot(
        column='channel',
        values=['web','mobile_app','partner_api'],
        agg='sum',
        then_value='net_amount'
    ) }}

FROM {{ ref('fct_orders') }}

GROUP BY order_date