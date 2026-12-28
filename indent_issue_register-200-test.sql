


--pharma - create indent
--first doctor approved it
--then it goes to apm, apm approved it
--then it goes to co(city officer), co approved it and also approved the quantity how much should we give then the pharmacist can issue the medicine in I = fully issued and PI = partially issued 




select * from store_internal_indent_m siim where siim.demand_date ::date = '2026-12-03' ;                                                                                            

select * from store_internal_indent_t siit where siit.internal_id in (27138 , 27137) ; 



select * from users u where u.login_name = '6875656454' limit 100  ; 



select
	*,
	case
		when sim.status = 'R' then 'Received' 
		else sim.status
	end as status
from
	store_issue_m sim
where
	sim.id = 8009839 ;



select * from store_issue_t sit where sit.issue_by = 5176 limit 100 ; 


select * from mas_store_item item ; 


select 
	*,
	item.nomenclature 
from
	store_item_batch_stock sibs
	left join mas_store_item item on item.item_id = sibs.item_id 
where
	sibs.batch_no = 'ALX25004ES' ; 


select * from store_stock_taking_m sstm  ; 

select * from store_stock_taking_t sstt ; 
















select * from store_issue_m sim where sim.issue_date = '2023-12-04' and sim.status is not null  ;





/* Indent_Issue  */
-- select * from store_internal_indent_m limit 10
--status
-- N = Pending for Submission
-- Y = Pending for APM Approval
-- A = Pending For Doctor Approval
-- R = Rejected by APM
-- U = Pending For CO Approval
-- X = Rejected by Auditor
-- C = Pending for DO approval
-- Z = Rejected by CO
-- I = Pending for Receiving
-- O = Received
-- P = Partially Issued



-- indent_issue_register - 200 - test -- main - query


select
	sim.issue_no as issue_no,
	vendor.mmu_vendor_name ,
	district.district_name ,
	city.city_name ,
	mmu.mmu_name ,
	siim.demand_no as demand_no,
	siim.demand_date as demand_date,
	sit.issue_date as issue_date,
	sit.received_date as received_date,
	item.pvms_no as pvms_no,
	item.nomenclature as nomenclature,
	sit.batch_no as batch_no,
	unit.store_unit_name,
	supplier.supplier_name , 
	supp_type.supplier_type_name , 
	batch.manufacture_date ,
	sit.expiry_date as expiry_date,
	sit.qty_request as qty_request,
	sit.qty_issued as qty_issued,
	case
		when sim.status = 'R' then 'Received'
		else sim.status
	end as status ,
	sit.qty_received as qty_received,
	batch.mrp ,
	sit.total_cost as total_amount,
	u2.user_name as created_by ,
	u.user_name as issue_by ,
	mmu.poll_no
	--	sit.batch_stock_id ,
	--	batch.supplier_id ,
from
	store_issue_m sim
	inner join store_issue_t sit on sit.issue_m_id = sim.id
left join store_internal_indent_m siim on siim.id = sim.indent_m_id
inner join store_internal_indent_t stt ON sit.indent_t_id = stt.id
left join mas_store_item item
    on
	item.item_id = sit.item_id
left join mas_mmu mmu on
	mmu.mmu_id = siim.mmu_id
left join mas_city city on
	city.city_id = siim.city_id 
inner join mas_district district on
	district.district_id = mmu.district_id
inner join mas_mmu_vendor vendor on
	vendor.mmu_vendor_id = mmu.mmu_vendor_id
inner join mas_store_unit unit on
	unit.store_unit_id = item.item_unit_id
left join store_item_batch_stock batch on
	batch.stock_id = sit.batch_stock_id
left join mas_store_supplier supplier on
	supplier.supplier_id = batch.supplier_id
left join mas_store_supplier_type supp_type on
	supp_type.supplier_type_id = batch.supplier_type_id
inner join users u on
	u.user_id = sit.issue_by
inner join users u2 on
	u2.user_id = siim.created_by
where
	sim.indent_m_id is not null
	--	and mmu.mmu_name ilike '%jagdalpur%'
	--	and mmu.mmu_name ilike '%raipur%'  
--	and sit.issue_date::date = '2025-08-01'  
	and sit.issue_date between '2025-01-01' and '2026-12-21'
	and sim.status != 'I'
--	and mmu.mmu_id = 117 
order by
	mmu.mmu_name ; 












SELECT
	table_schema,
	table_name,
	column_name,
	data_type
FROM
	information_schema.columns
WHERE
	table_schema = 'public'
	AND column_name ILIKE '%supplier%'
ORDER BY
	table_name,
	column_name ;


















select
	item.pvms_no,
	item.nomenclature,
--	item.item_unit_id ,
	unit.item_class_name ,
	--	stock.supplier_id ,
	supplier.supplier_name ,
	manufacturer.manufacturer_name ,
	city.city_name
from
	mas_store_item item
left join store_item_batch_stock stock on
	stock.item_id = item.item_id
left join mas_store_supplier supplier on
	supplier.supplier_id = stock.supplier_id
left join mas_manufacturer manufacturer on
	manufacturer.manufacturer_id = stock.manufacturer_id
inner join mas_item_class unit on unit.item_class_id  = item.item_class_id 
left join mas_city city on city.city_id = stock.city_id 
where
	item.pvms_no = 'D200' and city.city_name ilike '%korba%' ; 


--select * from mas_store_supplier mss  where mss.supplier_name ilike '%anil%'; 

--select * from mas_manufacturer mm ;

select * from upss_manufacturer_mapping umm ; 


select * from mas_store_unit msu  order by msu.store_unit_name ; 

select * from mas_store_item msi limit 100 ; 

select * from mas_item_class mic limit 100 ;




select
	sbt.id ,
	manu.manufacturer_name
from
	store_balance_t sbt 
	left join mas_manufacturer  manu on manu.manufacturer_id  = sbt.manufacturer_id 



	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	select * from city_mmu_mapping cmm where cmm.mmu_id = 117 ;



select * from mas_city mc where mc.city_id = 17 order by city_name  ; 


select
	*
from
	mas_mmu mm
where
	mm.mmu_id = 117
order by
	mm.mmu_name ;



select * from mas_district md where md.district_id = 1


select
	*
from
	store_issue_t sim 
where
	 sim.issue_date  = '2026-08-01'
limit 100 ;


select
    count(distinct sim.issue_no) as total_issue_numbers ,
    mmu.mmu_name 
from
    store_issue_m sim
inner join store_internal_indent_m siim
    on siim.id = sim.indent_m_id
inner join store_issue_t sit
    on sit.issue_m_id = sim.id
left join mas_mmu mmu
    on mmu.mmu_id = sim.mmu_id
where
    sim.indent_m_id is not null
    and mmu.mmu_name ilike '%ambagarh%'
--    and sit.issue_date::date = '2025-08-01'
    and sit.issue_date between '2025-01-01' and '2026-12-21'
group by mmu.mmu_name ;































	
	
	
	
	
	
	
	
	
	
	
	
	
	
	









