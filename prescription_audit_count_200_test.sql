




-- prescription - audit - count - 200 - test 

select
	mmu.mmu_name ,
	audit.exception_date::date ,
	u.user_name as auditor_name ,
	to_char(audit.last_chg_date , 'HH12:MI:SS AM') as audito_time , 
	count(audit.last_chg_date)
from
	audit_exception audit
left join mas_mmu mmu on
	mmu.mmu_id = audit.mmu_id
left join users u on
	audit.last_chg_by = u.user_id
where
	audit.exception_date = '2023-01-01'
group by
	mmu.mmu_name,
	audit.exception_date::date,
	u.user_name,
	to_char(audit.last_chg_date, 'HH12:MI:SS AM') ; 
	
	
	
	

select *
from
	audit_exception limit 10
