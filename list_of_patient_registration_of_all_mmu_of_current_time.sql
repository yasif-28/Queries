





-- list of patient visit in all mmu of current time 144 - prod


select
	mm.mmu_id ,
	mm.mmu_name ,
	v.visit_status ,
	count(v.visit_id) as total_patient_visit
from
	visit v
left join mas_mmu mm on
	mm.mmu_id = v.mmu_id
where
	v.visit_date ::date = current_date
group by
	mm.mmu_name ,
	mm.mmu_id ,
	v.visit_status
order by
	mm.mmu_name ; 
