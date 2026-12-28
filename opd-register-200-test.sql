
select
	district.district_name ,
	city.city_name ,
	vendor.mmu_vendor_name ,
	mm.mmu_name ,
	p.patient_name ,
	--	p.administrative_sex_id ,
	sex.administrative_sex_name as gender ,
	p.uhid_no ,
	p.mobile_number ,
	--	symp.symptoms_id ,
	--	ms.symptoms_name ,
	opd.patient_symptoms ,
	opd.lab_flag as lab_advice ,
	opd.dispensary_flag as treatement_advice , 
	opd.referral_flag as referral_advice ,
	u.user_name
from
	visit v
left join patient p on
	p.patient_id = v.patient_id
inner join mas_administrative_sex sex on
	sex.administrative_sex_id = p.administrative_sex_id
left join opd_patient_details opd on
	opd.visit_id = v.visit_id
left join users u on
	u.user_id = v.doctor_id
left join mas_mmu mm on
	mm.mmu_id = v.mmu_id
left join mas_mmu_vendor vendor on
	vendor.mmu_vendor_id = mm.mmu_vendor_id
left join mas_city city on
	city.city_id = mm.city_id
left join mas_district district on
	district.district_id = mm.district_id
where
	v.visit_status = 'c' and 
v.visit_date::date = '2023-12-01' 
order by
	mm.mmu_name,
	v.visit_date ; 
