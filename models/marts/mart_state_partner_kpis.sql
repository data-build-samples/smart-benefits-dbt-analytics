with txns as (
    select * from {{ ref('stg_benefit_transactions') }}
),

allocations as (
    select
        member_id,
        state_program_code,
        benefit_month,
        sum(allocated_amount) as total_allocated_amount
    from {{ source('benefits_raw', 'member_allocations') }}
    group by 1, 2, 3
)

select
    a.state_program_code,
    a.benefit_month,
    count(distinct a.member_id) as enrolled_members,
    count(distinct t.member_id) as active_redeeming_members,
    round(count(distinct t.member_id) * 100.0 / nullif(count(distinct a.member_id), 0), 2) as utilization_rate_pct,
    sum(a.total_allocated_amount) as total_funds_allocated,
    coalesce(sum(t.transaction_amount), 0) as total_funds_redeemed,
    sum(a.total_allocated_amount) - coalesce(sum(t.transaction_amount), 0) as unspent_breakage_amount
from allocations a
left join txns t
    on a.member_id = t.member_id
    and a.state_program_code = t.state_program_code
    and a.benefit_month = t.benefit_month
group by 1, 2
