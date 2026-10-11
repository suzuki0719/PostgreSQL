drop table if exists tbl_hello;
drop table if exists tbl_world;

drop sequence if exists seq_hello;
drop sequence if exists seq_world;

create sequence seq_hello;
create sequence seq_world;

create table tbl_hello(
    id  integer default nextval('seq_hello'),
    comment text,
    term daterange
);

create table tbl_world(
    id integer default nextval('seq_world'),
    rend_id integer references tbl_hello.id
);

do $$
declare 
    i integer;
begin
    for i in 0..10 loop
        insert into tbl_hello(comment,term)
        values(
            myRndString(10),
            
        )
    end loop;
end; $$ LANGUAGE plpgsql;