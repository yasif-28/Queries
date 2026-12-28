



select
	distinct
    u.user_id,
	u.user_name,
	u.mobile_no,
	mut.user_type_name,
	case
		when u.user_flag = 2 then 'Inactive'
		else 'Active'
	end as user_status,
	case
		when u.level_of_user = 'M' then 'MMU USER'
		when u.level_of_user = 'S' then 'STATE USER'
		when u.level_of_user = 'C' then 'CITY USER'
		when u.level_of_user = 'D' then 'DISTRICT USER'
		else 'UNKNOWN'
	end as level_of_user,
	mmu.mmu_name as mmu_name,
	-- Employee short details
	e.employee_id,
	e.employee_name,
	e.date_of_birth ,
--	extract(year from age(CURRENT_DATE, e.date_of_birth)) as e_age ,
	e.address ,
	e.imei_number ,
	e.identification_type_no,
	sex.administrative_sex_name ,
	e.mobile_number as employee_mobile,
	e.email as employee_email,
	e.reg_no,
	e.employment_type,
	e.employment_startdt,
	e.employment_enddt,
	e.record_status,
	e.state_id,
	e.district_id,
	e.city_id,
	e.pincode,
	e.identification_type_no,
	d.qualification_name ,
	d.institution_name ,
	d.completion_year ,
	ed.document_name as required_document
from
	users u
left join mas_user_type mut
    on
	u.user_type_id = mut.user_type_id
left join mas_employee e
    on
	u.employee_id = e.employee_id
left join mas_mmu mmu
    on
	e.mmu_id = mmu.mmu_id
inner join mas_administrative_sex sex on
	sex.administrative_sex_id = e.administrative_sex_id
inner join employee_qualification d on d.employee_id = e.employee_id
inner join employee_document ed on ed.employee_id  = e.employee_id
where
	u.level_of_user = 'M'
order by
	mmu.mmu_name,
	mut.user_type_name,
	u.user_name;
