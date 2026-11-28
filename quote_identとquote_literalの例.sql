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

create table tbl_hello(
    "select" text,
    ss text
);

insert into tbl_hello("select",ss)
values('hello','world');

do $$  
declare
    tbl text :='tbl_hello';
    col1 text :='select';
    col2 text :='ss';
    s1 text := 'good';
    s2 text := 'morning';
    "sql" text;
begin
"sql" := 'insert into ' 
|| quote_ident(tbl) 
|| '(' 
|| quote_ident(col1)
|| ',ss) '
|| 'values(''yama'',''kawa'')';
raise info '%',"sql";
execute "sql";

execute 'insert into ' 
|| quote_ident(tbl)
|| '(' || quote_ident(col1) || ',' || quote_ident(col2) || ')'
|| 'values(' || quote_literal(s1) || ',' || quote_literal(s2) || ')';


end $$ LANGUAGE plpgsql;

select * from tbl_hello;



