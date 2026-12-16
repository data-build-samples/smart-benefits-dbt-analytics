with raw_txns as (
    select
        transaction_id,
        member_id,
        state_program_code,
        benefit_category,
        merchant_id,
        cast(transaction_amount as decimal(10, 2)) as transaction_amount,
        transaction_status,
        cast(transaction_ts as timestamp) as transaction_ts
    from {{ source('benefits_raw', 'card_transactions') }}
    where transaction_status = 'APPROVED'
)

select
    transaction_id,
    member_id,
    upper(trim(state_program_code)) as state_program_code,
    lower(trim(benefit_category)) as benefit_category,
    merchant_id,
    transaction_amount,
    date_trunc('month', transaction_ts) as benefit_month,
    transaction_ts
from raw_txns
