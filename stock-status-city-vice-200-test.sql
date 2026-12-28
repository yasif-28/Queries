



-- Stock -status city - vise - 200 - test

select
	distinct 
--	sibs.stock_id ,
	district.district_name,
	city.city_name ,
	sum(sibs.closing_stock) stock_qty ,
	sibs.batch_no ,
	sibs.manufacture_date ,
	sibs.expiry_date ,
	item.pvms_no ,
	supplier.supplier_name ,
	supp_type.supplier_type_name ,
	item.nomenclature ,
	unit.store_unit_name ,
	sibs.mrp
from
	store_item_batch_stock sibs
inner join mas_city city on
	city.city_id = sibs.city_id
left join mas_district district on
	district.district_id = city.district_id
left join mas_store_item item on
	item.item_id = sibs.item_id
left join mas_store_unit unit on
	unit.store_unit_id = item.item_unit_id
left join mas_store_supplier supplier on
	supplier.supplier_id = sibs.supplier_id
left join mas_store_supplier_type supp_type on
	supp_type.supplier_type_id = sibs.supplier_type_id
where
	--	sibs.batch_no = '04008214'
	sibs.closing_stock > 0  
--	and
--		and city.city_name ilike '%raipur%' 
		and 
	sibs.expiry_date > current_date
group by
	item.pvms_no ,
--	sibs.stock_id ,
	district.district_name,
	city.city_name ,
	sibs.batch_no ,
	sibs.manufacture_date ,
	sibs.expiry_date ,
	supplier.supplier_name ,
	supp_type.supplier_type_name ,
	item.nomenclature ,
	unit.store_unit_name ,
	sibs.mrp
order by
	item.pvms_no 

	
	
select * from mas_store_unit unit ;


select * from store_item_batch_stock sibs limit 100 ; 
