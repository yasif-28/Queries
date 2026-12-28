select
	*
from
	camp_plan cp
where
	cp.camp_date ::date = current_date 

select * from mas_mmu mm where mm.mmu_id in (153,
154,
156,
155,
157,
158)
\

-- patient registration
select * from opd_patient_details opd where opd.opd_date ::date=current_date;

select * from patient p where p.patient_id ='71aa6448-aab8-43d0-bdd5-bbe9f3f6c34e';

select * from visit v where v.visit_id ='9527f219-822b-47bb-8b64-d870f76658f7' 


-- doctor treatment
select * from opd_patient_details opd where opd.created_at ::date=current_date;

select * from investigation;

select * from mas_treatment_instruction mti;


select * from referral_patient_details rpd ;

select * from opd_template_treatment ott ;

select * from patient_diagnosis pd where pd.created_at ::date=current_date;


-- presription list 
select * from patient_prescription_dt ppd where ppd.created_at ::date=current_date;
select * from patient_prescription_hd pph where pph.created_at ::date=current_date;

select * from child_module_page cmp; 

select * from dg_order_dt dod 


select * from mas_manufacturer mm;



------------------------------------------------------------------------------------------------------------------------

-- Camp create -> apm  between date range
--  getting the camp date located in mmu_id = 137
select * 
from camp_plan cp
where cp.camp_date::date=current_date
and cp.mmu_id =137;



-- between range 
select * 
from camp_plan cp
where cp.camp_date between '2026-07-27' and current_date;



-- patient registration and appointment --> anm 
-- patient register in patient table
select *
from patient p 
where p.created_at ::date=current_date;


-- patient details register in opd_patient_details
select * 
from opd_patient_details opd 
left join patient p on opd.patient_id = p.patient_id
where p.created_at::date=current_date;

-- patient visit date 
select * 
from  visit
left join patient p on p.patient_id = visit.patient_id
where p.created_at ::date=current_date;


--opd waiting list  Doctor - treatment 
-- opd - symptoms-clinical_examination
-- opd - diagnosis
select p.patient_name,opd.icd_diagnosis, opd.clinical_examination 
from patient p 
left join opd_patient_details opd on opd.patient_id =p.patient_id
where p.created_at ::date=current_date;


--opd - investigation
select *
from investigation i;

--opd - treatment 
select *
from opd_template_treatment ott; 

select *
from mas_treatment_instruction mti;


--opd - refferal 
select p.patient_name, rpd.hospital_id,rpd.referral_note,rpd.doctor_note 
from patient p 
left join referral_patient_details rpd on rpd.patient_id =p.patient_id 
where p.created_at ::date=current_date ;

-- opd - follow-up
select opd.follow_up_date ,opd.follow_up_days ,opd.follow_up_flag 
from opd_patient_details opd
where opd.created_at ::date=current_date;


-- opd - remark
select p.patient_name,opd.remark from patient p  
left join opd_patient_details opd on opd.patient_id = p.patient_id 
where opd.created_at ::date= :date



--dispensary - pharmacist - prescription_list
select * from patient_prescription_dt ppd ;
select * from patient_prescription_hd pph;


--laboratory - lab module - sample collection
select *
from dg_sample_collection_hd dsch ;


-- laboratory - labtech - 
select p.patient_name,md.department_name,dscd.validated_by,u.username  from patient p 
left join dg_sample_collection_hd dscd on dscd.patient_id = p.patient_id
left join mas_department md on md.department_id = dscd.department_id
left join users u on u.user_id = dscd.validated_by 
where p.created_at::date=current_date;



--------------------------------------------------------------------------------------------------------------
-- 1: dispensary - stock report - medicine issue register 

select 
mm.mmu_name,
ea.mmu_id
,ea.mmu_location 
,eai.drug_code ,eai.drug_name 
,eai.status 
,eai.audited_physical_qty
,eai.remarks
from edl_audit_item eai
left join edl_audit ea on ea.id=eai.edl_audit_id 
left join mas_mmu mm on ea.mmu_id = mm.mmu_id ;  


select *
from edl_audit ea ;

select *
from pharma_medicine_request_t ;








































