drop table if exists tbl_hello;
drop sequence if exists seq_hello;

create sequence seq_hello;

create table tbl_hello(
    id integer default nextval('seq_hello'),
    range int4range
);

--■値の指定方法　------------------------------------------------
--コンストラクタで範囲を指定
insert into tbl_hello(range) values(int4range(1,10,'[]'));
insert into tbl_hello(range) values(int4range(1,20,'[]'));

--ハードコードで範囲を指定
insert into tbl_hello(range) values('[100,200]');
insert into tbl_hello(range) values('[200,300]');
insert into tbl_hello(range) values('[300,400]');

select * from tbl_hello;


--■例 ---------------------------------------------------------
--含有
select * from tbl_hello where range @> 15;

--重なり
select * from tbl_hello where range  && int4range(250,350,'[]');

--上限の取得
select id,range,upper(range) from tbl_hello;

-- 共通部分の計算
select range * int4range(250,350) from tbl_hello;



