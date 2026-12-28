
select * from dg_mas_collection dmc ;

select * from mas_district md ;
select * from mas_district_0209 md2 ;

select * from dg_uom du ;

select * from dg_result_entry_hd dreh 

select * from mas_sample ;
select * from dg_sample_collection_dt dscd ;
select * from dg_sample_collection_hd dsch ;

select * from dg_mas_investigation dmi where dmi.investigation_name = 'HEMOGLOBIN';
select * from dg_sub_mas_investigation dsmi where dsmi.sub_investigation_name = 'HEMOGLOBIN' ;
select * from opd_template_investigation oti ;
select * from audit_opd_investigation aoi ;

select * from dg_uom du ;

select * from mas_range mr ;

select * from dg_result_entry_hd dreh ;
select * from dg_result_entry_dt dred ;




--
select * from dg_sample_collection_dt sample where sample.sample_coll_datetime ::date = '2026-08-01'; 
--
--
--select distinct entry_hd.result_date  , entry_hd.patient_id , entry_dt.investigation_id from
--dg_order_Dt dt 
--inner join dg_order_hd hd on hd.orderhd_id = dt.orderhd_id 
--inner join dg_sample_collection_dt collection_dt on collection_dt.orderdt_id = dt.orderdt_id  
--inner join dg_sample_collection_Hd collection_HD on collection_hd.sample_collection_hd_id  = collection_dt.sample_collection_hd_id 
--inner join dg_result_entry_dt entry_dt on entry_dt.sample_collection_dt_id = collection_dt.sample_collection_dt_id  
--inner join dg_result_entry_hd entry_hd on entry_hd.result_entry_hd_id  = entry_dt.result_entry_hd_id  
--where entry_hd.result_date 
--::date between '2026-01-01'and '2026-01-31'
--group by  entry_hd.result_date  , entry_hd.patient_id , entry_dt.investigation_id 
--







-- lab register -- 200 - test

with result_summary as (
select
	distinct
        result_entry_hd_id,
	investigation_id,
	case
		when is_m then 'Complete'
		else "result"::text
	end as result,
	case
		when is_m then null
		else uom_id
	end as uom_id,
	case
		when is_m then null
		else range_value
	end as range_value
from
	(
	select
		d.*,
		bool_or(coalesce(d.result_type = 'm', false))
                over (partition by d.result_entry_hd_id,
		d.investigation_id) as is_m
	from
		dg_result_entry_dt d
    ) x
)
select
	coalesce(camp_district.district_name, district.district_name) as District,
	coalesce(camp_city.city_name, city.city_name) as City,
	vendor.mmu_vendor_name as Vendor,
	mm.mmu_name as MMU,
	dreh.result_date as Result_Date,
	v.visit_date as Visit_Date,
	dsch.collection_date as Collection_Date,
	p.patient_name as Patient_Name,
	case
		when p.date_of_birth is null then null
		else extract(year from age(dreh.result_date::date, p.date_of_birth::date))::int
	end as Age,
	sex.administrative_sex_name as Gender,
	p.uhid_no as UHID,
	p.mobile_number as Mobile_Number,
	investigation.investigation_name as Investigation,
	entered_user.user_name as Entered_By,
	validated_user.user_name as Validated_By,
	rs.result as result,
	uom.uom_name as UOM,
	rs.range_value as range
from
	dg_result_entry_hd dreh
left join result_summary rs on
	rs.result_entry_hd_id = dreh.result_entry_hd_id
left join patient p on
	p.patient_id = dreh.patient_id
inner join mas_administrative_sex sex on
	sex.administrative_sex_id = p.administrative_sex_id
left join visit v on
	v.visit_id = dreh.visit_id
left join mas_mmu mm on
	mm.mmu_id = dreh.mmu_id
left join mas_mmu_vendor vendor on
	vendor.mmu_vendor_id = mm.mmu_vendor_id
left join dg_sample_collection_hd dsch on
	dsch.sample_collection_hd_id = dreh.sample_collection_hd_id
left join mas_camp camp on
	camp.camp_id = coalesce(dreh.camp_id, dsch.camp_id)
left join mas_city camp_city on
	camp_city.city_id = camp.city_id
left join mas_district camp_district on
	camp_district.district_id = camp.district_id
left join mas_city city on
	city.city_id = mm.city_id
left join mas_district district on
	district.district_id = mm.district_id
left join dg_mas_investigation investigation on
	investigation.investigation_id = rs.investigation_id
left join dg_uom uom on
	uom.uom_id = rs.uom_id
left join users entered_user on
	entered_user.user_id = dreh.created_by
left join users validated_user on
	validated_user.user_id = dreh.result_verified_by
where
--	dreh.result_date between '2026-06-01' and '2026-12-22'
--	and
	dreh.result_date::date = date '2023-01-01'
order by
	mm.mmu_name,
	dreh.result_date,
	dreh.result_entry_hd_id,
	rs.investigation_id ; 


	







	
	select * from dg_result_entry_dt dred limit 10 ;
	
	
	select * from dg_sub_mas_investigation dsmi where dsmi.sub_investigation_id = 135 ;
	

select * from dg_result_entry_dt dred  limit 100 ;  


select * from dg_sample_collection_hd dsch  limit 100 ; 


select * from dg_uom du ;

select * from mas_range mr ; 



select
	table_name,
	column_name,
	data_type
from
	information_schema.columns
where
	table_schema = 'public'
	and (
      table_name ilike '%sex%'
		or table_name ilike '%sex%' 
  )
order by
	table_name,
	ordinal_position ;








