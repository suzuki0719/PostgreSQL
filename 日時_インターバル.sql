drop function if exists func_hello;
drop table if exists tbl_hello;
drop sequence if exists seq_hello;

create sequence seq_hello
start with 1
increment 1
maxvalue 10000
cycle;

create table tbl_hello(
    interval_year interval YEAR,
    interval_month interval MONTH,
    interval_day interval DAY,
    interval_hour interval HOUR
);

do $$
declare
    i integer;
begin
    for i in 0..10 loop
        insert into tbl_hello(
            interval_year,
            interval_month,
            interval_day,
            interval_hour
        )
        values(
            concat(i::text,' year')::interval,
            concat(i::text,' month')::interval,
            concat(i::text,' day')::interval,
            concat(i::text,' hour'):: interval
        );
    end loop;

end; $$language plpgsql;