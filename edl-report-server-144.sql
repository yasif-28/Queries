

-- server 144 gloitel dev edl report

SELECT
    si.*,
    sg.group_id,
    sg.group_name,
    ic.item_class_id,
    ic.item_class_name,
    it.item_type_id,
    it.item_type_name,
    ss.section_id,
    ss.section_name,
    su.store_unit_id,
    su.store_unit_name
FROM mas_store_item si
LEFT JOIN mas_store_group sg
    ON sg.group_id = si.group_id
LEFT JOIN mas_item_class ic
    ON ic.item_class_id = si.item_class_id
LEFT JOIN mas_item_type it
    ON it.item_type_id = si.item_type_id
LEFT JOIN mas_store_section ss
    ON ss.section_id = si.section_id
LEFT JOIN mas_store_unit su
    ON su.store_unit_id = si.item_unit_id 
WHERE si.edl = 'y' 
and si.status = 'ACTIVE'
ORDER BY si.item_id;  


select * from mas_store_item mas_store ;  

select * from mas_store_group msg ;


select * from mas_item_class mic ; 

select * from mas_store_section mss ; 

select * from mas_store_unit msu ; 



