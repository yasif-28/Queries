






	select
	mmu.mmu_name ,
	mr.role_code ,
	mr.role_name ,
	u.status ,
	u.user_id ,
	u.dob ,
	u.email ,
	u.username ,
	u."password" ,
	u.password_change_count ,
	level.userlevelcode ,
	level.userlevelname
from 
	users u
left join user_region_mapping region on
	region.user_id = u.user_id
left join mas_user_levels level on
	level.id = region.user_level_id
left join mas_mmu mmu on
	mmu.mmu_id = region.entity_id
left join user_roles role on
	role.user_id = u.user_id
left join mas_role mr on
	mr.role_id = role.role_id
where
	mmu.mmu_id in (281,279,245,280,263,220,264,223) and 
	u.user_type_id in (9,8,10,29)
	and level.id = 4
	and u.status = 'ACTIVE'
order by
--	u.user_id ,
	mmu.mmu_name ; 
	
	
	
	
select * from mas_user_type mut ;
	
select * from mas_user_levels mul ;








