select
T1.*,
T2.contacts_queued,
T2.answer_wait_time_day,
T2.AMZN_Contacts_abandoned_in_30_seconds,
T2.calls_abandoned_day_AMZN,
T2.service_level_calls_day,
T2.calls_answered_day,
T2.calls_abandoned_day,
T3.M5STARRESPONSECOUNT,
T3.M5STARSCALERESPONSETOTAL,
T4.Total_Transfers,
T4.AGENTINBOUNDCALLSANSWERED
from
(SELECT
a19.vendor_nm as Vendor_name ,
a11.session_start_dt,
sum(a11.cc_units_sold_cnt) AS GROSS_REPAIR_CREATES, 
sum(a11.sys_hw_sold_cnt) AS GROSS_SYSTEMS_HW_ENROLLMENTS,     
sum(a11.wh_hw_sold_cnt) AS GROSS_WH_HW_ENROLLMENTS,
sum(a11.app_hv_hw_sold_cnt) AS GROSS_APPLIANCE_HVAC_HW_ENROLLMENTS,
sum(a11.hv_hw_sold_cnt) as  GROSS_HVAC_HW_ENROLLMENTS,
sum(a11.app_hw_sold_cnt) as  GROSS_APPLIANCE_HW_ENROLLMENTS,
sum(a11.sales_telephony_contact_volume) AS REPAIR_SALES_TELEPHONY_CONTACT_VOLUME 
FROM 
    `l2_mso_reporting_v`.`agg_repair_sales_day` AS a11
JOIN
    `l1_reference_v`.`ref_daily_agent_hierarchy` AS a12
    ON (a11.crt_agent_emp_id = a12.agent_emp_id AND 
        a11.crt_agent_vendor_id = a12.agent_vendor_id AND 
        a11.session_start_dt = a12.hier_dt)
JOIN
    `l1_reference_v`.`lu_work_type` AS a13
    ON (a12.work_type_id = a13.work_type_id)
JOIN
    `l1_reference_v`.`lu_calendar` AS a15
    ON (a11.session_start_dt = a15.fiscal_dt)
JOIN
    `l1_reference_v`.`lu_lob` AS a16
    ON (a13.lob_id = a16.lob_id)
-- JOIN
--     `l1_reference_v`.`lu_fiscal_wk` AS a17
--     ON (a15.fiscal_wk_nbr = a17.fiscal_wk_nbr)
-- JOIN
--     `l1_reference_v`.`lu_fiscal_mth` AS a18
--     ON (a15.fiscal_mth_nbr = a18.fiscal_mth_nbr)
JOIN
    `l1_reference_v`.`lu_vendor` AS a19
    ON (a12.agent_vendor_id = a19.vendor_id)
WHERE
    (a13.lob_id IN (62)
and a11.session_start_dt >='2025-06-14')
group by 1,2

union


SELECT
'Total' as Vendor_name,
a11.session_start_dt,
sum(a11.cc_units_sold_cnt) AS GROSS_REPAIR_CREATES, 
sum(a11.sys_hw_sold_cnt) AS GROSS_SYSTEMS_HW_ENROLLMENTS,     
sum(a11.wh_hw_sold_cnt) AS GROSS_WH_HW_ENROLLMENTS,
sum(a11.app_hv_hw_sold_cnt) AS GROSS_APPLIANCE_HVAC_HW_ENROLLMENTS,
sum(a11.hv_hw_sold_cnt) as  GROSS_HVAC_HW_ENROLLMENTS,
sum(a11.app_hw_sold_cnt) as  GROSS_APPLIANCE_HW_ENROLLMENTS,
sum(a11.sales_telephony_contact_volume) AS REPAIR_SALES_TELEPHONY_CONTACT_VOLUME 
FROM
    `l2_mso_reporting_v`.`agg_repair_sales_day` AS a11
JOIN
    `l1_reference_v`.`ref_daily_agent_hierarchy` AS a12
    ON (a11.crt_agent_emp_id = a12.agent_emp_id AND 
        a11.crt_agent_vendor_id = a12.agent_vendor_id AND 
        a11.session_start_dt = a12.hier_dt)
JOIN
    `l1_reference_v`.`lu_work_type` AS a13
    ON (a12.work_type_id = a13.work_type_id)
JOIN
    `l1_reference_v`.`lu_calendar` AS a15
    ON (a11.session_start_dt = a15.fiscal_dt)
JOIN
    `l1_reference_v`.`lu_lob` AS a16
    ON (a13.lob_id = a16.lob_id)
-- JOIN
--     `l1_reference_v`.`lu_fiscal_wk` AS a17
--     ON (a15.fiscal_wk_nbr = a17.fiscal_wk_nbr)
-- JOIN
--     `l1_reference_v`.`lu_fiscal_mth` AS a18
--     ON (a15.fiscal_mth_nbr = a18.fiscal_mth_nbr)
JOIN
    `l1_reference_v`.`lu_vendor` AS a19
    ON (a12.agent_vendor_id = a19.vendor_id)
WHERE
    (a13.lob_id IN (62)
and a11.session_start_dt >='2025-06-14')
group by 1,2
) as T1
left join
(
SELECT
    a16.vendor_nm as Vendor_name,
    a11.central_dt,
    sum(a11.contacts_queued) as contacts_queued,
    sum(a11.answer_wait_time_day) as answer_wait_time_day,
    sum(a11.AMZN_Contacts_abandoned_in_30_seconds) as AMZN_Contacts_abandoned_in_30_seconds,
    sum(a11.calls_abandoned_day_AMZN) as calls_abandoned_day_AMZN,
    sum(a11.service_level_calls_day) as service_level_calls_day,
    sum(a11.calls_answered_day) as calls_answered_day,
    sum(a11.calls_abandoned_day) as calls_abandoned_day
FROM
    `l1_mso_reporting_v`.`fact_combined_call_type_day` AS a11
JOIN
    `l1_reference_v`.`lu_call_type` AS a12
    ON (a11.call_type_key = a12.call_type_key)
JOIN
    `l1_reference_v`.`lu_call_type_group` AS a13
    ON (a12.curr_call_type_group_key = a13.call_type_group_key)
JOIN
    `l1_reference_v`.`lu_work_type` AS a14
    ON (a13.curr_work_type_id = a14.work_type_id)
JOIN
    `l1_reference_v`.`lu_calendar` AS a15
    ON (a11.central_dt = a15.fiscal_dt)
JOIN
    `l1_reference_v`.`lu_vendor` AS a16
    ON (a12.vendor_id = a16.vendor_id)
WHERE a14.lob_id IN (62)
    AND a11.central_dt >='2025-06-14'
    AND a16.vendor_nm <> 'Unknown'
group by 1,2

union

SELECT
    'Total' as Vendor_name,
    a11.central_dt,
    sum(a11.contacts_queued) as contacts_queued,
    sum(a11.answer_wait_time_day) as answer_wait_time_day,
    sum(a11.AMZN_Contacts_abandoned_in_30_seconds) as AMZN_Contacts_abandoned_in_30_seconds,
    sum(a11.calls_abandoned_day_AMZN) as calls_abandoned_day_AMZN,
    sum(a11.service_level_calls_day) as service_level_calls_day,
    sum(a11.calls_answered_day) as calls_answered_day,
    sum(a11.calls_abandoned_day) as calls_abandoned_day
FROM
    `l1_mso_reporting_v`.`fact_combined_call_type_day` AS a11
JOIN
    `l1_reference_v`.`lu_call_type` AS a12
    ON (a11.call_type_key = a12.call_type_key)
JOIN
    `l1_reference_v`.`lu_call_type_group` AS a13
    ON (a12.curr_call_type_group_key = a13.call_type_group_key)
JOIN
    `l1_reference_v`.`lu_work_type` AS a14
    ON (a13.curr_work_type_id = a14.work_type_id)
JOIN
    `l1_reference_v`.`lu_calendar` AS a15
    ON (a11.central_dt = a15.fiscal_dt)
JOIN
    `l1_reference_v`.`lu_vendor` AS a16
    ON (a12.vendor_id = a16.vendor_id)
WHERE a14.lob_id IN (62)
    AND a11.central_dt >='2025-06-14'
    AND a16.vendor_nm <> 'Unknown'
group by 1,2
) as T2 on T1.Vendor_name = T2.Vendor_name and T1.session_start_dt = T2.central_dt 
left join
(
select
a18.vendor_nm as Vendor_name,
a11.srvy_response_dt,
sum(`a11`.`5_star_scale_rtng_cnt`)  M5STARRESPONSECOUNT,
sum(`a11`.`5_star_scale_rtng_total`)  M5STARSCALERESPONSETOTAL
from`l2_mso_reporting_v`.`agg_msat_agent_scores_by_response_dt`a11
join`l1_reference_v`.`ref_daily_agent_hierarchy`a12
  on (a11.agent_emp_id = a12.agent_emp_id and 
a11.agent_vendor_id = a12.agent_vendor_id and 
a11.srvy_response_dt = a12.hier_dt)
join`l1_reference_v`.`lu_work_type`a13
  on (a12.work_type_id = a13.work_type_id)
join`l1_reference_v`.`lu_calendar`a14
  on (a11.srvy_response_dt = a14.fiscal_dt)
join`l1_reference_v`.`lu_lob`a15
  on (a13.lob_id = a15.lob_id)
join`l1_reference_v`.`lu_site`a16
  on (a12.site_id = a16.site_id)
join`l1_reference_v`.`lu_mso_emp`a17
  on (a12.agent_emp_id = a17.emp_id and 
a12.agent_vendor_id = a17.vendor_id)
join`l1_reference_v`.`lu_vendor`a18
  on (a16.vendor_id = a18.vendor_id)
where(a11.srvy_response_dt >='2025-06-14'
 AND a13.lob_id in (62))
 group by 1,2
 
 union
 
 select
'Total' as Vendor_name,
a11.srvy_response_dt,
sum(`a11`.`5_star_scale_rtng_cnt`)  M5STARRESPONSECOUNT,
sum(`a11`.`5_star_scale_rtng_total`)  M5STARSCALERESPONSETOTAL
from`l2_mso_reporting_v`.`agg_msat_agent_scores_by_response_dt`a11
join`l1_reference_v`.`ref_daily_agent_hierarchy`a12
  on (a11.agent_emp_id = a12.agent_emp_id and 
a11.agent_vendor_id = a12.agent_vendor_id and 
a11.srvy_response_dt = a12.hier_dt)
join`l1_reference_v`.`lu_work_type`a13
  on (a12.work_type_id = a13.work_type_id)
join`l1_reference_v`.`lu_calendar`a14
  on (a11.srvy_response_dt = a14.fiscal_dt)
join`l1_reference_v`.`lu_lob`a15
  on (a13.lob_id = a15.lob_id)
join`l1_reference_v`.`lu_site`a16
  on (a12.site_id = a16.site_id)
join`l1_reference_v`.`lu_mso_emp`a17
  on (a12.agent_emp_id = a17.emp_id and 
a12.agent_vendor_id = a17.vendor_id)
join`l1_reference_v`.`lu_vendor`a18
  on (a16.vendor_id = a18.vendor_id)
where(a11.srvy_response_dt >='2025-06-14'
 AND a13.lob_id in (62))
 group by 1,2
 ) as T3 on T1.Vendor_name = T3.Vendor_name and T1.session_start_dt = T3.srvy_response_dt
 left join
 
(
select
T4_1.central_dt,
T4_1.vendor_nm as Vendor_name,
sum(T4_1.AGENTINBOUNDCALLSANSWERED) as AGENTINBOUNDCALLSANSWERED,
sum(T4_1.Total_Transfers) as Total_Transfers
from
(
select	
	a11.central_dt,
	a18.vendor_nm,
	a17.curr_ldap_id ,
	a11.calls_answered_day AGENTINBOUNDCALLSANSWERED,
	sum((((a16.cold_transfer_cnt + a16.warm_transfer_cnt) + a16.network_blind_transfer_cnt) + a16.offnet_transfer_cnt))  Total_Transfers
from	`l1_mso_reporting_v`.`fact_agent_day`	a11
	join	`l1_reference_v`.`ref_daily_agent_hierarchy`	a12
	  on 	(a11.agent_emp_id = a12.agent_emp_id and 
	a11.central_dt = a12.hier_dt and 
	a11.vendor_id = a12.agent_vendor_id)
	join	`l1_reference_v`.`lu_work_type`	a13
	  on 	(a12.work_type_id = a13.work_type_id)
	join	`l1_reference_v`.`lu_site`	a14
	  on 	(a12.site_id = a14.site_id)
	join	`l1_reference_v`.`lu_calendar`	a15
	  on 	(a11.central_dt = a15.fiscal_dt)
	join	`l1_reference_v`.`lu_mso_emp`	a17
	  on 	(a12.agent_emp_id = a17.emp_id and a12.agent_vendor_id = a17.vendor_id)
	join	`l1_reference_v`.`lu_vendor`	a18
	  on 	(a14.vendor_id = a18.vendor_id)
	left join `l2_mso_reporting_v`.`agg_transfer_call_day`	a16
	 on (a16.contact_dt = a12.hier_dt and 
	a16.from_agent_emp_id = a12.agent_emp_id and 
	a16.from_agent_vendor_id = a12.agent_vendor_id)
where	a13.lob_id = 62
 	and a11.central_dt >='2025-06-14'
group by	
1,2,3,4
) as T4_1
group by 1,2

union
select
T4_2.central_dt,
'Total' as Vendor_name,
sum(T4_2.AGENTINBOUNDCALLSANSWERED) as AGENTINBOUNDCALLSANSWERED,
sum(T4_2.Total_Transfers) as Total_Transfers
from
(
select	
	a11.central_dt,
	a18.vendor_nm,
	a17.curr_ldap_id ,
	a11.calls_answered_day AGENTINBOUNDCALLSANSWERED,
	sum((((a16.cold_transfer_cnt + a16.warm_transfer_cnt) + a16.network_blind_transfer_cnt) + a16.offnet_transfer_cnt))  Total_Transfers
from	`l1_mso_reporting_v`.`fact_agent_day`	a11
	join	`l1_reference_v`.`ref_daily_agent_hierarchy`	a12
	  on 	(a11.agent_emp_id = a12.agent_emp_id and 
	a11.central_dt = a12.hier_dt and 
	a11.vendor_id = a12.agent_vendor_id)
	join	`l1_reference_v`.`lu_work_type`	a13
	  on 	(a12.work_type_id = a13.work_type_id)
	join	`l1_reference_v`.`lu_site`	a14
	  on 	(a12.site_id = a14.site_id)
	join	`l1_reference_v`.`lu_calendar`	a15
	  on 	(a11.central_dt = a15.fiscal_dt)
	join	`l1_reference_v`.`lu_mso_emp`	a17
	  on 	(a12.agent_emp_id = a17.emp_id and a12.agent_vendor_id = a17.vendor_id)
	join	`l1_reference_v`.`lu_vendor`	a18
	  on 	(a14.vendor_id = a18.vendor_id)
	left join `l2_mso_reporting_v`.`agg_transfer_call_day`	a16
	 on (a16.contact_dt = a12.hier_dt and 
	a16.from_agent_emp_id = a12.agent_emp_id and 
	a16.from_agent_vendor_id = a12.agent_vendor_id)
where	a13.lob_id = 62
 	and a11.central_dt >='2025-06-14'
group by
1,2,3,4
) as T4_2
group by 1,2
) as T4 on T1.Vendor_name = T4.Vendor_name and T1.session_start_dt = T4.central_dt
 