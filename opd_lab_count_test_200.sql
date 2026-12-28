





with base as (
select
	v.visit_date::date as visit_date,
	district.district_name,
	mm.mmu_id,
	mm.mmu_name,
	count(distinct v.patient_id) as opd_count,
	count(opd.lab_flag) as lab_prescribed,
	count(dsch.collection_date) as total_collections
from
	visit v
left join patient p on
	p.patient_id = v.patient_id
inner join mas_administrative_sex sex on
	sex.administrative_sex_id = p.administrative_sex_id
left join mas_mmu mm on
	mm.mmu_id = v.mmu_id
left join mas_district district on
	district.district_id = mm.district_id
left join opd_patient_details opd on
	opd.visit_id = v.visit_id
	and opd.lab_flag ilike '%Y%'
left join dg_sample_collection_hd dsch on
	dsch.visit_id = v.visit_id
where
	v.visit_status = 'c'
	and v.visit_date::date = date '2023-01-01'
group by
	v.visit_date::date,
	district.district_name,
	mm.mmu_id,
	mm.mmu_name
),
test_rows as (
select
	distinct
    v.mmu_id,
	h.visit_id,
	dt.investigation_id,
	(coalesce(i.external_flag, '') = 'E'
		or (i.external_flag is null
			and (coalesce(i.sub_chargecode_id, 0) in (4, 5)
				or dt.investigation_id = 627))) as is_out
from
	visit v
join dg_sample_collection_hd h on
	h.visit_id = v.visit_id
join dg_sample_collection_dt dt on
	dt.sample_collection_hd_id = h.sample_collection_hd_id
left join dg_mas_investigation i on
	i.investigation_id = dt.investigation_id
where
	v.visit_status = 'c'
	and v.visit_date::date = date '2023-01-01'
),
tests as (
select
	mmu_id,
	count(*) filter (
	where not is_out) as in_lab_tests,
	count(*) filter (
	where is_out) as out_lab_tests
from
	test_rows
group by
	mmu_id
),
result_rows as (
select
	distinct
    rh.mmu_id,
	rh.visit_id,
	rdt.investigation_id,
	(coalesce(i.external_flag, '') = 'E'
		or (i.external_flag is null
			and (coalesce(i.sub_chargecode_id, 0) in (4, 5)
				or rdt.investigation_id = 627))) as is_out
from
	dg_result_entry_hd rh
join dg_result_entry_dt rdt on
	rdt.result_entry_hd_id = rh.result_entry_hd_id
left join dg_mas_investigation i on
	i.investigation_id = rdt.investigation_id
where
	rh.result_date::date = date '2023-01-01'
	and rh.main_chargecode_id = 2
	and rh.verified = 'V'
	and rh.result_status = 'C'
	and rdt.validated = 'V'
	and rdt.result_detail_status = 'C'
	and rdt.result is not null
),
results as (
select
	mmu_id,
	count(*) filter (
	where not is_out) as in_lab_result_count,
	count(*) filter (
	where is_out) as out_lab_result_count
from
	result_rows
group by
	mmu_id
)
select
	b.visit_date as "Visit Date",
	b.district_name as "District",
	b.mmu_name as "MMU",
	b.opd_count as "OPD Count",
	b.lab_prescribed as "OPD Lab Prescribed",
	b.total_collections as "Total Collections",
	coalesce(t.in_lab_tests, 0) as "In Lab Tests",
	coalesce(t.out_lab_tests, 0) as "Out Lab Tests",
	coalesce(t.in_lab_tests, 0) + coalesce(t.out_lab_tests, 0) as "Total Tests",
	coalesce(r.in_lab_result_count, 0) as "In Lab Result Count",
	coalesce(r.out_lab_result_count, 0) as "Out Lab Result Count",
	coalesce(r.in_lab_result_count, 0) + coalesce(r.out_lab_result_count, 0) as "Result Lab Register Count"
from
	base b
left join tests t on
	t.mmu_id = b.mmu_id
left join results r on
	r.mmu_id = b.mmu_id
order by
	b.mmu_name,
	b.district_name ; 








