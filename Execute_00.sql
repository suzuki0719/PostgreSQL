drop table  if exists tbl_hello;

create table tbl_hello(id integer,class text,name text);
insert into tbl_hello(id,class,name)
values
(0,'A','hello'),
(1,'B','world');

do $$
declare
    id  integer;
    ss  text;
    cnt integer;
    tname text;
    r   tbl_hello%rowtype;
begin
    EXECUTE 'select count(*) from tbl_hello'
    into cnt;
    raise info '%',cnt;

    EXECUTE 'select name from tbl_hello where id = $1'
    into ss
    using 1;
    raise info '%',ss;

    tname := 'tbl_hello';
    EXECUTE format('select * from %s %s', tname, ' where id=$1')
    into r
    using 0;
    raise info '%', r;

    EXECUTE format('select * from %s %s', tname, ' where id=$1 and class=$2')
    into r
    using 1,'B';
    raise info '%',r;



end;$$ LANGUAGE plpgsql;

