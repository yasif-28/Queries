
-- city vise 

select
	distinct
	district.district_name,
	mc.city_name,
	item.pvms_no,
	item.nomenclature,
	store.manufacture_date as dom,
	store.batch_no,
	store.closing_stock,
	store.expiry_date as doe,
	sup.supplier_name,
	type.supplier_type_name,
	unit.store_unit_name,
	store.mrp 
from
	mas_mmu mm
full join store_item_batch_stock store on
	store.mmu_id = mm.mmu_id
full join mas_store_item item on
	item.item_id = store.item_id
full join mas_store_unit unit on
	unit.store_unit_id = item.item_unit_id
full join mas_store_supplier sup on
	sup.supplier_id = store.supplier_id
full join mas_store_supplier_type type on
	store.supplier_type_id = type.supplier_type_id
inner join mas_city mc on mc.city_id = store.city_id
inner join mas_district district on district.district_id = mc.district_id 
where
	store.expiry_date > current_date
	and store.closing_stock > 0
	and store.city_id is not null
order by
	item.nomenclature