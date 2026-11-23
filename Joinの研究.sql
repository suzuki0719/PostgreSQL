drop table if exists tbl_hello;
drop table if exists tbl_world;

create table tbl_hello(id1 integer, ss1 text);
create table tbl_world(id2 integer, ss2 text);

insert into tbl_hello(id1, ss1)
values
    (1,'A'),
    (2,'B'),
    (3,'C');

insert into tbl_world(id2,ss2)
values
    (10,'a'),
    (20,'b'),
    (30,'c');

--select * from tbl_hello cross join tbl_world;

--select * from tbl_hello inner join tbl_world on true;

select * from tbl_hello,tbl_world;