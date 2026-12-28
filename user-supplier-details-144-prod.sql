








-- user supplier details

select
	c.city_name ,
	u.username ,
	u.email ,
	u."password" , 
	u.email 
from
	users u 
left join 
user_region_mapping region 
    on
	u.user_id =region.user_id 
inner join mas_city c
    on
	region.entity_id = c.city_id
where
	u.user_type_id = 50
	and u.status ilike '%active%'
	
	
	select * from user_region_mapping urm 
	
	
	

select * from mas_user_type mut 
