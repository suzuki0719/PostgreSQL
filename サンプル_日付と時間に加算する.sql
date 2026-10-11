drop table if exists tbl_hello;
drop sequence if exists seq_hello;

create sequence seq_hello
start with 10
increment 5
maxvalue 200
cycle;

create table tbl_hello(
    dt DATE,
    ts TIMESTAMP,
    dt2 date
);

do $$
declare 
    i integer;
begin
    for i in 0..100 loop
        insert into tbl_hello(dt,ts,dt2) values(
            CURRENT_DATE + interval '1day' * i,
            CURRENT_TIMESTAMP + interval '1hour' * i,

            CURRENT_DATE + cast( concat(i,' day') as interval)
        );
   end loop;
end; $$ language plpgsql;

select * from tbl_hello;