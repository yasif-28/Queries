



-- arrival
-- main table fetch from mmu_audit_camptime and linked them with join with mas_mmu and mas_camp

select
	distinct
	camp.camp_date,
	camp."location",
	mac.camp_latitudes,
	mac.camp_longitudes,
	mac.mmu_latitudes,
	mac.mmu_longitudes,
	mac.distance,
	mm.mmu_name,
	case
		when distance < 100 then 'Accepted'
		else 'Exception'
	end as status
from
	mmu_audit_camptime mac
left join mas_mmu mm on
	mm.mmu_id = mac.mmu_id
left join mas_camp camp on
	camp.camp_id = mac.camp_id
where
--	mm.mmu_id = 46
--	and 
	camp.camp_date between '2025-10-15' and '2026-10-15'
order by
	mm.mmu_name, 
	camp.camp_date ;



	
	select * from mmu_audit_camptime mac ;



	
	






