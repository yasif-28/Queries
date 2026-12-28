--
--select * from mas_store_item limit 10
--select * from mas_store_group limit 10
--select * from mas_item_class limit 10
--select * from mas_item_type limit 10
--select * from mas_store_section limit 10
--select * from mas_store_unit limit 10




-- server 200 - edl report mas_store_item

SELECT
    si.*,

    -- Store Group
    sg.group_id,
    sg.group_name,

    -- Item Class
    ic.item_class_id,
    ic.item_class_name,

    -- Item Type
    it.item_type_id,
    it.item_type_name,

    -- Store Section
    ss.section_id,
    ss.section_name,

    -- Store Unit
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

ORDER BY si.item_id;