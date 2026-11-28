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

create table tbl_hello(s text);

do $$
declare
    v text;
    s1 text;
    s2 text;
begin
    v :='Tom''s';
    s1:= format('%s', v);
    raise info 's1:%',s1;

    s2:= format('%L', v);
    raise info 's2:%',s2;

    insert into tbl_hello(s) values(s1);
    insert into tbl_hello(s) values(s2);


end; $$ LANGUAGE plpgsql;

select * from tbl_hello where s = format('%s', 'Tom''s');
select * from tbl_hello where s = format('%L', 'Tom''s');
select format('%L', 'Tom''s'); --前後を ' で囲み、安全な形で出力
select format('%s', 'Tom''s'); --エスケープして出力
