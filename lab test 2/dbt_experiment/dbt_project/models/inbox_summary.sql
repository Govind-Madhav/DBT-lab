
-- This model selects all messages from the inbox table
{{ config(materialized='table') }}

with source_data as (
    select
        id,
        name,
        ibx,
        sent
    from inbox
)

select *
from source_data
