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

do $$
declare
    id text;
    s  text;
    r  record;
begin
    id :='1';
    id :='1 or 1=1 --';
    id :='1';
    s := 'select id,username from regex_practice where id=' || id || ' and username=''user_125''';
    --s := 'select id,username from regex_practice where id=1 or 1=1';
    for r in EXECUTE s loop
        raise info '%',r;
    end loop;

end; $$ LANGUAGE plpgsql;
