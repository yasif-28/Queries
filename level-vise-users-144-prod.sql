






-- level vise user - 144 - prod

select
--	u.user_id,
--	mr.role_id,
--	u.user_level_id,
	mr.role_name,
	mr.status,
	u.email,
	u.mobile_number,
	u.username,
	u."password" ,
	level.userlevelname ,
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
) as entity_details ,
	type.user_type_name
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
--where
--	type.user_type_id = 50
--	type.user_type_name ilike '%pharma%'
--	and u.status = 'ACTIVE'
	--	mr.role_name ilike '%pharma%'  
	--	and region.assigned_date::date = '2026-12-01'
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







-- user leve vise corrected query 144-prod


select
	mmu.mmu_name,
	u.email ,
	u."password" ,
	mr.role_name ,
	u.created_at 
from
	Users u
left join user_region_mapping urm on urm.user_id = u.user_id
left join mas_user_levels ul on urm.user_level_id = ul.id
left join mas_mmu mmu on urm.entity_id = mmu.mmu_id
left join user_roles ur on ur.user_id = u.user_id
left join mas_role mr on mr.role_id = ur.role_id
where
	u.user_type_id = 9
	and ul.id = 4
	and u.status = 'ACTIVE' 
group by
	mmu.mmu_name ,
	u.email ,
	u."password" ,
	mr.role_name ,
	u.created_at order by mmu.mmu_name ;

--Select * from mas_user_levels  u











