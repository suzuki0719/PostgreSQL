drop function if exists func_dbl(tbl_hello);
drop function if exists double_salary;

drop function if exists f;
drop function if exists p;
drop function if exists hello;
drop function if exists func_hello;
drop function if exists f_複合型;

drop table if exists tbl_world;
drop table if exists tbl_hello;
drop table if exists tbl_hell;
drop table if exists tbl_world;
drop table if exists tbl_配列テスト;
drop table if exists tbl_範囲テスト;
drop table if exists tbl_型テスト;
drop table if exists tbl_master;
drop table if exists tbl_type;
drop table if exists tbl_複合型;

drop type if exists type_hello;

drop sequence if exists seq_範囲テスト;
create sequence seq_範囲テスト;

drop sequence if exists seq_hello;
create sequence seq_hello start with 1;

drop sequence if exists seq_world;
create sequence seq_world;

create table tbl_hello(id integer default nextval('seq_hello'),date1 date,date2 date);

do $$
declare
    i integer;
begin
    for i in 0..10 loop
        insert into tbl_hello(date1,date2)
        values ( 
            current_date + concat(i::text ,' day')::interval,
            current_date + (i::text || ' day') ::interval
         );
    end loop;
end; $$ LANGUAGE plpgsql;


select * from tbl_hello;
