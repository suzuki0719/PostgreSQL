drop function if exists func_dbl(tbl_hello);
drop function if exists double_salary;

drop function if exists f;
drop function if exists p;
drop function if exists hello;
drop function if exists func_hello;
drop function if exists f_複合型;

drop table if exists tbl_hello;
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

drop table if exists "select";
drop sequence if exists seq_hello;
create sequence seq_hello start with 1;

drop sequence if exists seq_world;
create sequence seq_world;

create table "select"(
    id integer default nextval('seq_hello'),
    ss text
);

do $$
declare
    tbl text = 'select';
begin
    execute 'insert into '
    || quote_ident(tbl)
    || '(ss) '
    || 'values(''**'')';

end $$ LANGUAGE plpgsql;

select * from "select";
drop table if exists "select";


