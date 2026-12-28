







-- medicine issue register - 144 - prod


-- medicine issue register - 144 - prod


select
	--	mmu.mmu_id,
	vendor.mmu_vendor_name,
	district.district_name,
	city.city_name,
	patient.patient_id,
	patient.patient_name,
	patient.uhid_no,
	patient.mobile_number,
	visit.visit_date,
	store_t.issue_date,
	mas_store.pvms_no,
	mas_store.nomenclature as drug_name,
	frequency.frequency_name,
	prescription_dt.total, 
	prescription_dt.qty_issued,
	prescription_dt.dosage,
	prescription_dt.no_of_days,
	store_t.batch_no,
	item_class.item_class_name,
	store_t.expiry_date as DOE,
	usr2.username as issue_by,  
	usr.username as Prescribed_by 
from
	patient_prescription_hd prescription_hd
inner join patient_prescription_dt prescription_dt on
	prescription_hd.prescription_hd_id = prescription_dt.prescription_hd_id
left join patient patient on
	patient.patient_id = prescription_hd.patient_id
left join mas_store_item mas_store on
	mas_store.item_id = prescription_dt.item_id
left join users usr on
prescription_hd.created_by = usr.user_id
	--	usr.user_id = prescription_hd.doctor_id 
left join users usr2 on
	usr2.user_id = prescription_dt.issued_by
inner join store_issue_t store_t on
	store_t.prescription_dt_id = prescription_dt.prescription_dt_id
left join visit visit on
	visit.visit_id = prescription_hd.visit_id
left join mas_frequency frequency on
	frequency.frequency_id = prescription_dt.frequency_id
left join mas_item_class item_class on
	item_class.item_class_id = mas_store.item_class_id
left join mas_mmu mmu on
	mmu.mmu_id = prescription_hd.mmu_id
left join mas_mmu_vendor vendor on
	vendor.mmu_vendor_id = mmu.mmu_vendor_id
	left join camp_plan camp on camp.camp_id = visit.camp_id 
left join mas_district district on
	district.district_id  = camp.district_id 
left join mas_city city on 
	city.city_id = camp.city_id 
--where 
--patient.uhid_no = '874562858501' 
	--		prescription_hd.mmu_id = 1
	--	and
--	store_t.issue_date = '2023-01-01' 
group by
	vendor.mmu_vendor_name,
	district.district_name,
	city.city_name,
	patient.patient_id,
	patient.patient_name,
	patient.uhid_no,
	patient.mobile_number,
	visit.visit_date,
	store_t.issue_date,
	mas_store.pvms_no,
	mas_store.nomenclature ,
	frequency.frequency_name,
	prescription_dt.total, 
	prescription_dt.qty_issued,
	prescription_dt.dosage,
	prescription_dt.no_of_days, 
	store_t.batch_no,
	item_class.item_class_name,
	store_t.expiry_date ,
	usr2.username ,  
	usr.username
