



-- camp - report 200 - test 


select
--	camp.district_id ,
	district.district_name ,
	vendor.mmu_vendor_name ,
--	camp.mmu_id  ,
	mm.mmu_name ,
	camp.camp_date ,
	camp.start_time ,
	camp.end_time ,
	camp.weekly_off ,
	camp.camp_day ,
	camp.last_chg_date ,
	city.city_name ,
	camp."location" ,
	camp.landmark ,
	camp.longitudes ,
	camp.latitudes 
from
	mas_camp camp
	left join mas_mmu mm on mm.mmu_id = camp.mmu_id 
	left join mas_mmu_vendor vendor on vendor.mmu_vendor_id = mm.mmu_vendor_id  
	left join mas_district district on district.district_id = mm.district_id
	left join mas_city city on city.city_id = camp.city_id 
where
	camp.camp_date = '2023-01-01' 
	order by mm.mmu_name ;
