



-- stock status city - vice - summary - 200 - test


select
	item.pvms_no,
	item.nomenclature,
	unit.store_unit_name  as "A/U" ,
	sum(sibs.closing_stock) as stock_qty
from
	store_item_batch_stock sibs
inner join mas_city city
    on
	city.city_id = sibs.city_id
left join mas_district district
    on
	district.district_id = city.district_id
left join mas_store_item item
    on
	item.item_id = sibs.item_id
left join mas_store_unit unit
    on
	unit.store_unit_id = item.item_unit_id
left join mas_store_supplier supplier
    on
	supplier.supplier_id = sibs.supplier_id
left join mas_store_supplier_type supp_type
    on
	supp_type.supplier_type_id = sibs.supplier_type_id
where
	sibs.closing_stock > 0 
	and sibs.expiry_date >= CURRENT_DATE 
	and city.city_name ilike '%raipur%'
group by
	item.pvms_no,
	item.nomenclature ,
	unit.store_unit_name

