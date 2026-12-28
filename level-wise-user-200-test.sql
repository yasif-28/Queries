



-- level - wise - user - 200 - test

select
	u.user_id,
	u.role_id,
	u.user_flag ,
	u.email_address,
	u.mobile_no,
	u.user_name,
	case
		when u.level_of_user = 'M' then 'MMU'
		when u.level_of_user = 'S' then 'STATE'
		when u.level_of_user = 'C' then 'CITY'
		when u.level_of_user = 'D' then 'DISTRICT'
		when u.level_of_user = 'V' then 'VENDOR'
	end as level_of_user ,
	u.mmu_id ,
	coalesce(
        json_agg(distinct mm.mmu_name)
            filter (where mm.mmu_name is not null),
        '[]'::json
    ) as mmu_assign,
	mr.role_name
from
	users u
inner join mas_role mr
    on
	mr.role_id = nullif(
        regexp_replace(u.role_id, '[^0-9]', '', 'g'), ''
    )::bigint
left join lateral
    unnest(string_to_array(u.mmu_id, ',')) as assigned(mmu_id)
    on
	true
left join mas_mmu mm
    on
	mm.mmu_id = nullif(TRIM(assigned.mmu_id), '')::bigint
group by
	u.user_id,
	u.role_id,
	mr.status,
	u.email_address,
	u.mobile_no,
	u.user_name,
	u.level_of_user,
	mr.role_name;




select * from mas_role mr order by mr.role_id  ; 


select * from mas_user_type mut ; 




select
	table_schema,
	table_name,
	column_name,
	data_type
from
	information_schema.columns
where
	table_schema = 'public'
	and column_name ilike '%admin%'
order by
	table_name,
	column_name ;






select
	distinct 
	u.level_of_user 
from
	users u
limit 100 ;
