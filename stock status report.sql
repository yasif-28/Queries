


-- Stock status report MMU vise 

select
	distinct
	vendor.mmu_vendor_name,
	district.district_name,
	mm.mmu_name,
	city.city_name,
	sup.supplier_name, 
	type.supplier_type_name,
	department.department_name,
	store.batch_no,
	store.expiry_date as doe,
	store.manufacture_date as dom,
	item.pvms_no mas_store_item_pvms_no,
	item.nomenclature mas_store_item_nomenclature,
	unit.store_unit_name as store_unit_name,
	store.closing_stock balance_qty,
	store.mrp,
	item.edl 
from
	mas_mmu mm
full join store_item_batch_stock store on
	store.mmu_id = mm.mmu_id
full join mas_store_item item on
	item.item_id = store.item_id
full join mas_store_unit unit on
	unit.store_unit_id = item.item_unit_id
full join mas_store_supplier sup on sup.supplier_id = store.supplier_id 
full join mas_store_supplier_type type on store.supplier_type_id   = type.supplier_type_id
left join mas_mmu_vendor vendor on vendor.mmu_vendor_id = mm.mmu_vendor_id
left join mas_district district on district.district_id = mm.district_id
left join mas_city city on city.city_id = mm.city_id
left join mas_department department on department.department_id   = store.department_id   
where store.expiry_date > current_date
and store.closing_stock > 0
and store.mmu_id is not null
order by
mm.mmu_name, item.nomenclature ;




select * from mas_city mc order by mc.city_name  ;

select * from mmu_department md  ;

select * from mas_department_type mdt ;






