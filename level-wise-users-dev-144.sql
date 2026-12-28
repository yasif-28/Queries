







select * from mas_mmu mm ;



select
	u.user_id,
	u.username,
	JSON_AGG(distinct mm.mmu_name order by mm.mmu_name) as mmu_names
from
	users u
left join mas_mmu mm
    on
	u.user_id = mm.created_by
where
	mm.mmu_name is not null
group by
	u.user_id,
	u.username
order by
	u.username;





select ur from user_roles ur ;


select * from role_permission rp ;

select * from mas_role mr ;








select * from mas_role mr ;

select u.user_level_id  from users u ;


select * from mas_user_levels mul ;




select
	u.user_id,
	mr.role_id,
	u.user_level_id,
	mr.role_name,
	mr.status,
	u.email,
	u.mobile_number,
	u.username,
	level.userlevelname,
	type.user_type_name,
	json_agg(distinct
    case
        when region.user_level_id = 1 then st.state_name
        when region.user_level_id = 2 then d.district_name
        when region.user_level_id = 3 then c.city_name
        when region.user_level_id = 4 then mmu.mmu_name
        when region.user_level_id = 5 then vendor.mmu_vendor_name
    end
) filter (
where
	region.entity_id is not null
) as entity_details
from
	users u
inner join mas_role mr
    on
	u.user_type_id = mr.role_id
inner join mas_user_levels level
    on
	u.user_level_id = level.id
left join mas_user_type type
    on
	u.user_type_id = type.user_type_id
left join user_region_mapping region
    on
	region.user_id = u.user_id
left join mas_state st
    on
	region.entity_id = st.state_id
	and region.user_level_id = 1
left join mas_district d
    on
	region.entity_id = d.district_id
	and region.user_level_id = 2
left join mas_city c
    on
	region.entity_id = c.city_id
	and region.user_level_id = 3
left join mas_mmu mmu
    on
	region.entity_id = mmu.mmu_id
	and region.user_level_id = 4
left join mas_mmu_vendor vendor
	on
	region.entity_id = vendor.mmu_vendor_id
	and region.user_level_id = 5
	--	where
	--		u.mobile_number = '6226547893'
group by
	u.user_id,
	mr.role_id,
	u.user_level_id,
	mr.role_name,
	mr.status,
	u.email,
	u.mobile_number,
	u.username,
	level.userlevelname,
	type.user_type_name ;






select * from mas_user_levels mul ;



select
	table_name,
	column_name
from
	information_schema.columns
where
	table_name in (
    'mas_state',
    'mas_district',
    'mas_city',
    'mas_mmu',
    'mas_vendor'
)
order by
	table_name,
	ordinal_position ;
