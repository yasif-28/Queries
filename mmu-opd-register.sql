


--MMU opd register
--	table count match by visit table 
--	main table - opd_patient_details, mas_mmu, patient, users

-- doctore - prescribe two thing
-- medicine-prescribe and investigation-prescribe (prescription-flag and investigation-flag) as treatement_advice
-- pharma issue medicine - dispensary_flag y when treatement_advice is y


select
	mmu.mmu_name,
	visit.visit_date,
	patient.patient_name,
	sex.administrative_sex_name as gender,
	patient.age,
	patient.uhid_no,
	opd.patient_symptoms,
	opd.icd_diagnosis,
	opd.lab_flag as lab_advice,
	opd.dispensary_flag as treatment_advice,
	opd.referral_flag as referral_advice,
	usr.user_name as doctor_name
from
	visit visit
left join mas_mmu mmu on
mmu.mmu_id = visit.mmu_id
left join patient patient on 
patient.patient_id = visit.patient_id
inner join mas_administrative_sex sex on
sex.administrative_sex_id = patient.administrative_sex_id
left join opd_patient_details opd on
opd.visit_id = visit.visit_id
left join users usr on usr.user_id = visit.doctor_id 
where
--	mmu.mmu_id = 102 and 
--	mmu.mmu_name ilike '%surguja%' and
	  visit.visit_status = 'c'
and visit.visit_date ::date = '2025-10-01'
order by
mmu.mmu_name, visit.visit_date ; 











--select * from opd_patient_details opd where opd.referral_flag = 'Y' ;   
--
--select * from audit_exception ae ;
--
--select * from mas_mmu mm where mm.mmu_name ilike '%Surguja-MMU05%' limit 10
--
--SELECT *
--FROM opd_template_medical_advice




