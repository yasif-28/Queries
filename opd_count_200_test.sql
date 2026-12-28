




select * from city_mmu_mapping cmm ;


select
	district.district_name,
	mmu.mmu_name,
	city.city_name,
	to_char(v.visit_date, 'Month YYYY') as visit_month,
	count(distinct v.patient_id) as opd_count
from
	visit v
left join patient p
    on
	p.patient_id = v.patient_id
inner join mas_administrative_sex sex
    on
	sex.administrative_sex_id = p.administrative_sex_id
left join mas_mmu mmu
    on
	mmu.mmu_id = v.mmu_id
left join mas_district district
    on
	district.district_id = mmu.district_id
left join (
	select
		mmu_id,
		min(city_id) as city_id
	from
		mas_camp
	where
		camp_date = date '2023-01-01'
	group by
		mmu_id
	having
		count(distinct city_id) = 1
) camp_city
    on
	camp_city.mmu_id = v.mmu_id
left join mas_city city
    on
	city.city_id = camp_city.city_id
where
	v.visit_status = 'c'
	and v.visit_date::date = date '2023-01-01'
group by
	district.district_name,
	mmu.mmu_name,
	city.city_name,
	to_char(v.visit_date, 'Month YYYY'),
	date_trunc('month', v.visit_date)
order by
	district.district_name,
	mmu.mmu_name,
	date_trunc('month', v.visit_date);
