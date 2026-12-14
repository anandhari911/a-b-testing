create database ab_testing;
use ab_testing;
create table experiments
(
    user_id varchar(20),
    experiment_group varchar(20),
    page_version varchar(20),
    age int,
    device varchar(20),
    time_spent float,
    converted int
);
select experiment_group,count(*) as total_users from experiments group by experiment_group;
select experiment_group,sum(converted) as purchases from experiments group by experiment_group;
select experiment_group,round(avg(converted)*100,2) as conversion_rate from experiments group by experiment_group;
select experiment_group,device,round(avg(converted)*100,2) as conversion_rate from experiments group by experiment_group,device;