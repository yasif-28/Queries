






-- stock status mmu vice - 200 - test


select
	vendor.mmu_vendor_name ,
	district.district_name ,
	mmu.mmu_name ,
	city.city_name ,
	supp_type.supplier_type_name  ,
	supplier.supplier_name  ,
	department.department_name  ,
	sibs.batch_no ,
	sibs.expiry_date  ,
	sibs.manufacture_date ,
	item.pvms_no ,
	item.nomenclature ,
	unit.store_unit_name ,
	sibs.closing_stock as balance_qty ,
	sibs.mrp ,
	item.edl 
from
	store_item_batch_stock sibs
inner join mas_mmu mmu on
	mmu.mmu_id  = sibs.mmu_id 
	left join mas_store_item item on
	item.item_id = sibs.item_id
left join mas_store_unit unit on
	unit.store_unit_id = item.item_unit_id
left join mas_store_supplier supplier on
	supplier.supplier_id = sibs.supplier_id
left join mas_store_supplier_type supp_type on
	supp_type.supplier_type_id = sibs.supplier_type_id
	left join mas_mmu_vendor vendor on vendor.mmu_vendor_id = mmu.mmu_vendor_id 
	left join mas_district district on
	district.district_id = mmu.district_id 
	left join mas_city city on city.city_id = mmu.city_id 
	left join mas_department  department on department.department_id = sibs.department_id 
where
--	sibs.batch_no = '04008214'
sibs.closing_stock > 0  and  
-- city.status is not null and city.camp_id  
sibs.expiry_date > current_date order by mmu.mmu_name 
