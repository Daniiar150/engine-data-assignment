-- Databricks notebook source
DROP TABLE IF EXISTS bronze_level;
create table bronze_level as 
select *
from source_data;
select * from bronze_level

-- COMMAND ----------

drop table if exists silver_level;
create table silver_level as
select oph as operating_hours,
    pist_m as piston_material,
    issue_type,
    bmep as brake_mean_effective_pressure,
    ng_imp as natural_gas_impurities,
    past_dmg as past_damage,
    resting_analysis_results,
    rpm_max as max_rotations_achieved,
    full_load_issues,
    number_up as number_unplanned_events,
    number_tc as number_turbochargers,
    op_set_1,
    op_set_3,
    high_breakdown_risk as breakdown
from bronze_level
    where (oph is not null 
    and pist_m is not null
    and issue_type is not null
    and bmep is not null
    and ng_imp is not null
    and past_dmg is not null
    and resting_analysis_results is not null
    and rpm_max is not null
    and full_load_issues is not null
    and number_up is not null
    and number_tc is not null
    and op_set_1 is not null
    and op_set_3 is not null
    and high_breakdown_risk is not null) 
    and issue_type in ('typical', 'atypical','non-related','non-symptomatic') 
    and past_dmg in (0,1)
    and resting_analysis_results in (0,1,2) 
    and full_load_issues in (0,1) and high_breakdown_risk in (0,1);
select * from silver_level

-- COMMAND ----------

drop table if exists gold_level;
create table gold_level as
select * from silver_level
  where operating_hours<=120000;
select * from gold_level

-- COMMAND ----------

SELECT breakdown, COUNT(*) 
FROM gold_level
GROUP BY breakdown;

-- COMMAND ----------

select issue_type, count(*)
from gold_level
group by issue_type