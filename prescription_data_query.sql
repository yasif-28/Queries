


select * from audit_opd ao ;






select * from patient_prescription_dt ppd limit 1000 ;

select * from patient_prescription_hd pph limit 1000 ;



select * from opd_patient_details opd limit 1000 ;



select * from mas_employee me limit 100 ;




--select * from user_mmu um ; empty not userfull




select * from mas_camp camp where camp_date::date = '2026-12-01' ;


select
	distinct
	camp.camp_id,
	vendor.mmu_vendor_name,
	mm.mmu_id ,
	mm.mmu_name,
	prescription.patient_id,
	patient.patient_name
from
	mas_mmu mm
inner join mas_camp camp on
	mm.mmu_id = camp.mmu_id
inner join mas_mmu_vendor vendor on
	vendor.mmu_vendor_id = mm.mmu_vendor_id
left join patient_prescription_hd prescription on
	prescription.mmu_id = mm.mmu_id
left join patient patient on
	patient.patient_id = prescription.patient_id
where
	camp.camp_id = '220178' and camp.camp_date = '2026-12-01'
	-- limit 10000  ;





select * from visit v where v.camp_id = '220178' ;

select * from patient patient where patient.patient_id = '5445626' ;

select
	v.visit_id,
	v.visit_date,
	v.visit_status,
	v.priority,
	v.department_id,
	v.doctor_id,
	v.patient_id,
	v.camp_id,
	v.mmu_id
from
	visit v where v.camp_id = '220178' ;






select
	*
from
	mas_store_item msi
	left join store_item_batch_stock sibs on sibs.item_id = msi.item_id  ;

select * from store_item_batch_stock sibs ;









select * from mas_user_type mut ;



-- prescription audit main query  --

with prescription_rows as (
select
	distinct
        prescription.visit_id,
	ppd.item_id,
	item.nomenclature,
	ppd.dosage,
	unit.store_unit_name,
	item_class.item_class_name,
	frequency.frequency_name,
	ppd.no_of_days,
	ppd.total,
	ppd.qty_issued
from
	patient_prescription_hd prescription
inner join patient_prescription_dt ppd
        on
	ppd.prescription_hd_id = prescription.prescription_hd_id
left join mas_store_item item
        on
	item.item_id = ppd.item_id
left join mas_store_unit unit
        on
	unit.store_unit_id = item.disp_unit_id
left join mas_item_class item_class
        on
	item_class.item_class_id = item.item_class_id
left join mas_frequency frequency
        on
	frequency.frequency_id = ppd.frequency_id
),
prescription_dates as (
select
	visit_id,
	string_agg(
            distinct prescription_date::text,
            ', ' order by prescription_date::text
        ) as prescription_date
from
	patient_prescription_hd
group by
	visit_id
),
prescription_agg as (
select
	pr.visit_id,
	pd.prescription_date,
	string_agg(
            pr.nomenclature, ','
            order by pr.item_id, pr.nomenclature
        ) as medicines,
	string_agg(
            pr.dosage, ','
            order by pr.item_id, pr.nomenclature
        ) as dosage,
	string_agg(
            pr.store_unit_name, ','
            order by pr.item_id, pr.nomenclature
        ) as unit_name,
	string_agg(
            pr.item_class_name, ', '
            order by pr.item_id, pr.nomenclature
        ) as item_class_name,
	string_agg(
            pr.frequency_name, ','
            order by pr.item_id, pr.nomenclature
        ) as frequency,
	string_agg(
            pr.no_of_days::text, ','
            order by pr.item_id, pr.nomenclature
        ) as no_of_days,
	string_agg(
            pr.total::text, ','
            order by pr.item_id, pr.nomenclature
        ) as total,
	string_agg(
            pr.qty_issued::text, ','
            order by pr.item_id, pr.nomenclature
        ) as qty_issued
from
	prescription_rows pr
left join prescription_dates pd
        on
	pd.visit_id = pr.visit_id
group by
	pr.visit_id,
	pd.prescription_date
),
exception as (
select
	visit_id,
	string_agg(
            distinct nullif(btrim(remarks), ''),
            E'\n'
        ) as remarks,
	max(exception_date) as exception_date
from
	audit_exception
group by
	visit_id
),
investigation as (
select
	audit.visit_id,
	string_agg(
            distinct investigation.investigation_name,
            ', '
        ) as investigation_name,
	string_agg(
            distinct u.user_name,
            ', '
        ) as user_name
from
	audit_opd audit
left join dg_mas_investigation investigation
        on
	investigation.investigation_id = audit.investigation_id
left join users u
        on
	u.user_id = audit.last_chg_by
group by
	audit.visit_id
)
select
	vendor.mmu_vendor_name,
	mmu.mmu_name,
	district.district_id,
	district.district_name,
	v.visit_id,
	patient.patient_name,
	sex.administrative_sex_name,
	patient.uhid_no,
	patient.patient_id,
	patient.age,
	patient.mobile_number,
	opd.height,
	opd.weight,
	opd.pulse,
	opd.temperature,
	opd.bmi,
	opd.rr,
	opd.spo2,
	concat(
        opd.bp_systolic,
        '/',
        opd.bp_diastolic
    ) as bp_reading,
	opd.ecg_remarks,
	opd.past_history,
	opd.icd_diagnosis,
	opd.patient_symptoms,
	opd.dispensary_flag,
	v.visit_date,
	prescription.prescription_date,
	prescription.medicines,
	prescription.dosage,
	prescription.unit_name,
	prescription.item_class_name,
	prescription.frequency,
	prescription.no_of_days,
	prescription.total,
	prescription.qty_issued,
	investigation.investigation_name,
	coalesce(
        btrim(
            regexp_replace(
                exception.remarks,
                '(^|[\r\n]+)\s*(Local or systemic examination not done|NO INSTRUCTION GIVEN FOR PRESCRIBED DRUGS)\s*([\r\n]+|$)',
                '\1',
                'gi'
            )
        ),
        ''
    ) as remarks,
	exception.exception_date as prescription_audit_date,
	investigation.user_name
from
	visit v
left join mas_mmu mmu
    on
	mmu.mmu_id = v.mmu_id
inner join mas_mmu_vendor vendor
    on
	vendor.mmu_vendor_id = mmu.mmu_vendor_id
inner join mas_district district
    on
	district.district_id = mmu.district_id
inner join patient patient
    on
	patient.patient_id = v.patient_id
inner join mas_administrative_sex sex
    on
	sex.administrative_sex_id = patient.administrative_sex_id
left join opd_patient_details opd
    on
	opd.visit_id = v.visit_id
inner join prescription_agg prescription
    on
	prescription.visit_id = v.visit_id
left join exception
    on
	exception.visit_id = v.visit_id
left join investigation
    on
	investigation.visit_id = v.visit_id
where
--	 v.visit_id = 2029208 and
	v.visit_date::date = '2023-03-15'
	and exception.exception_date is not null
	-- AND exception.remarks IS NOT NULL
--	and investigation.user_name is not null
order by
	v.visit_id ;




select * from mas_store_unit msu ;












select * from mas_item_class mic where mic.item_class_name ilike '%tab%' ;




select * from dg_mas_investigation dmi ;


select * from audit_exception ae where ae.visit_id = '2020272' limit 100 ;

select * from mas_audit ma  limit 100 ;


select
	remarks
from
	audit_exception
where
	visit_id = 2020292 ;



select
	*
from
	users u
where
	u.user_name ilike '%nitesh%' ;




select * from mas_audit ma   limit 1000 ;










--- prescription audit query with optimization --

	with exception as (
    select a.visit_id,
           string_agg(distinct nullif(btrim(a.remarks), ''), E'\n') as remarks,
           max(a.exception_date) as exception_date
    from visit v
    inner join audit_exception a on a.visit_id = v.visit_id
--    where v.visit_date >= date '2023-03-15'
--      and v.visit_date <  date '2023-03-16'
    where v.visit_date ::date = '2023-03-15'
    group by a.visit_id
    having max(a.exception_date) is not null
),
prescription_rows as (
    select distinct
        h.visit_id, d.item_id, i.nomenclature, d.dosage,
        u.store_unit_name, c.item_class_name, f.frequency_name,
        d.no_of_days, d.total, d.qty_issued
    from exception e
    inner join patient_prescription_hd h on h.visit_id = e.visit_id
    inner join patient_prescription_dt d on d.prescription_hd_id = h.prescription_hd_id
    left join mas_store_item i  on i.item_id = d.item_id
    left join mas_store_unit u  on u.store_unit_id = i.disp_unit_id
    left join mas_item_class c  on c.item_class_id = i.item_class_id
    left join mas_frequency f   on f.frequency_id = d.frequency_id
),
prescription_dates as (
    select h.visit_id,
           string_agg(distinct h.prescription_date::text, ', '
                      order by h.prescription_date::text) as prescription_date
    from exception e
    inner join patient_prescription_hd h on h.visit_id = e.visit_id
    group by h.visit_id
),
prescription_agg as (
    select
        visit_id,
        string_agg(nomenclature, ','          order by item_id, nomenclature) as medicines,
        string_agg(dosage, ','                order by item_id, nomenclature) as dosage,
        string_agg(store_unit_name, ','       order by item_id, nomenclature) as unit_name,
        string_agg(item_class_name, ', '      order by item_id, nomenclature) as item_class_name,
        string_agg(frequency_name, ','        order by item_id, nomenclature) as frequency,
        string_agg(no_of_days::text, ','      order by item_id, nomenclature) as no_of_days,
        string_agg(total::text, ','           order by item_id, nomenclature) as total,
        string_agg(qty_issued::text, ','      order by item_id, nomenclature) as qty_issued
    from prescription_rows
    group by visit_id
),
investigation as (
    select a.visit_id,
           string_agg(distinct m.investigation_name, ', ') as investigation_name,
           string_agg(distinct us.user_name, ', ') as user_name
    from exception e
    inner join audit_opd a on a.visit_id = e.visit_id
    left join dg_mas_investigation m on m.investigation_id = a.investigation_id
    left join users us on us.user_id = a.last_chg_by
    group by a.visit_id
)
select
    vendor.mmu_vendor_name, mmu.mmu_name,
    district.district_id, district.district_name,
    v.visit_id, patient.patient_name, sex.administrative_sex_name,
    patient.uhid_no, patient.patient_id, patient.age, patient.mobile_number,
    opd.height, opd.weight, opd.pulse, opd.temperature, opd.bmi, opd.rr, opd.spo2,
    concat(opd.bp_systolic, '/', opd.bp_diastolic) as bp_reading,
    opd.ecg_remarks, opd.past_history, opd.icd_diagnosis,
    opd.patient_symptoms, opd.dispensary_flag,
    v.visit_date,
    pd.prescription_date,
    p.medicines, p.dosage, p.unit_name, p.item_class_name,
    p.frequency, p.no_of_days, p.total, p.qty_issued,
    inv.investigation_name,
    coalesce(
        btrim(regexp_replace(
            e.remarks,
            '(^|[\r\n]+)\s*(Local or systemic examination not done|NO INSTRUCTION GIVEN FOR PRESCRIBED DRUGS)\s*([\r\n]+|$)',
            '\1',
            'gi'
        )),
        ''
    ) as remarks,
    e.exception_date as prescription_audit_date,
    inv.user_name
from exception e
inner join visit v                    on v.visit_id = e.visit_id
inner join mas_mmu mmu                on mmu.mmu_id = v.mmu_id
inner join mas_mmu_vendor vendor      on vendor.mmu_vendor_id = mmu.mmu_vendor_id
inner join mas_district district      on district.district_id = mmu.district_id
inner join patient                    on patient.patient_id = v.patient_id
inner join mas_administrative_sex sex on sex.administrative_sex_id = patient.administrative_sex_id
inner join prescription_agg p         on p.visit_id = v.visit_id
left join prescription_dates pd       on pd.visit_id = v.visit_id
left join opd_patient_details opd     on opd.visit_id = v.visit_id
left join investigation inv           on inv.visit_id = v.visit_id
order by v.visit_id ; 
















select * from visit v where v.visit_id in ( 2021142,2021834,2023377,2024172,2024936,2025745,2027436,2027460,2027674,2028612) ;
