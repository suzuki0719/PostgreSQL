drop function if exists func_hello;
drop table if exists tbl_hello;
drop sequence if exists seq_hello;

create sequence seq_hello
start with 1
increment 1
maxvalue 10000
cycle;

select 'epoch'::date + concat(5::text,' day')::interval;
select CURRENT_DATE + (5 * interval '1 day');
select CURRENT_DATE + make_interval(days=>5);
select CURRENT_DATE + make_interval(days=>3,months=>2);

