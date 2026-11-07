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

create table tbl_hello(userid integer primary key,username text);
create table tbl_world(userid integer references  tbl_hello(userid), item text);

insert into tbl_hello(userid,username)
values
(0,'Hello'),
(1,'World'),
(2,'Yama'),
(3,'Kawa');

do $$
declare
    i int;
begin
    for i in 0..100 loop
        insert into tbl_world(userid,item)
        values ( floor(random()*3),myRndString(5));
    end loop;

end; $$ LANGUAGE plpgsql;


/*
例1：各ユーザーの「最新の注文を2件ずつ」取得する（トップN件）

「全ユーザー」と「それぞれの最新2件の注文履歴」を結合したいケースです。
通常の LEFT JOIN だと全履歴が結合されてしまいますが、
LATERAL を使うとユーザー1人ごとに LIMIT 2 を適用できます。
*/
select username,item
from tbl_hello as h
inner join 
LATERAL(select * from tbl_world as w where w.userid = h.userid order by item asc limit 2 ) lw on true
where username = 'Hello'
order by item asc;


select username,item
from tbl_hello
inner join tbl_world using(userid)
where username = 'Hello'
order by item asc;

