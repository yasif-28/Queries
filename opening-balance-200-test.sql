






select * from mas_store_item item ;

select * from mas_store_unit sUnit ; 

select * from store_balance_m sbm ;

select * from store_balance_t sbt ;




-- opening balacne - 200 - test 


select
	case
		when sbm.mmu_id is not null
            then district_mmu.district_name
		when sbm.city_id is not null
            then district_city.district_name
	end as district_name,
	city.city_name,
	vendor.mmu_vendor_name,
	mm.mmu_name,
	supplier.supplier_name,
	supplier_type.supplier_type_name,
	department.department_name,
	item.pvms_no,
	item.nomenclature,
	unit.store_unit_name,
	sbt.batch_no,
	sbt.expiry_date,
	sbt.qty,
	sbt.unit_rate,
	sbt.total_amount,
	sbm.balance_date,
	u.user_name as submitted_by,
	u2.user_name as approved_by,
	sbm.remarks,
	case
		when sbm.status = 'A' then 'Approved'
		when sbm.status = 'R' then 'Rejected'
		when sbm.status = 'O' then 'Submitted'
	end as status
from
	store_balance_m sbm
inner join store_balance_t sbt
    on
	sbt.store_balance_m_id = sbm.id
left join mas_store_supplier supplier
    on
	supplier.supplier_id = sbt.supplier_id
left join mas_store_supplier_type supplier_type
    on
	supplier_type.supplier_type_id = sbt.supplier_type_id
left join users u
    on
	u.user_id = sbm.submitted_by
left join users u2
    on
	u2.user_id = sbm.approved_by
left join mas_store_item item
    on
	item.item_id = sbt.item_id
left join mas_department department
    on
	department.department_id = sbm.department_id
left join mas_mmu mm
    on
	mm.mmu_id = sbm.mmu_id
left join mas_city city
    on
	city.city_id = sbm.city_id
left join mas_district district_city
    on
	district_city.district_id = city.district_id
left join mas_district district_mmu
    on
	district_mmu.district_id = mm.district_id
left join mas_store_unit unit
    on
	unit.store_unit_id = item.item_unit_id
left join mas_mmu_vendor vendor
    on
	vendor.mmu_vendor_id = mm.mmu_vendor_id
where
	sbm.balance_date::date = '2023-01-01'
order by
	mm.mmu_name ;









select
	table_name ,
	column_name,
	data_type
from
	information_schema.columns
where
--	table_schema = 'public'
--	or table_name ilike '%unit%' 
	 column_name ilike '%status%'
order by
	ordinal_position ;


select * from store_item_batch_stock sibs  limit 100 ;

select * from mas_store_unit msu ;



--when submitting opening balance entry the status change into O, 
--but when opening balance approved list when approved the status go = A ,also the remark goes to approved
--but when opening balance approved list when reject the status go = R , also the remark goes to approved


select * from store_balance_m sbm where sbm.balance_date ::date = '2026-12-10' ; 





