drop table if exists tbl_hello;
drop sequence if exists seq_hello;

drop table if exists tbl_world;
drop sequence if exists seq_world;

create table tbl_hello(
    ts_0 TIMESTAMP,
    ts_1 TIMESTAMP,
    txt_0 text,
    txt_1 text
);


begin;
    do $$
    declare
        i integer;
        ts text;
    begin
        ts = to_char(clock_timestamp(),'YYYY-MM-DD hh:mm:ss');


    end $$ LANGUAGE plpgsql;

    select interval '1hour' / double precision '1.0';
    select interval '1hour' / double precision '1.2';
    select interval '1hour' / double precision '1.3';
    select interval '1hour' / double precision '1.4';
    select interval '1hour' / double precision '1.5';
    select interval '1hour' / double precision '2.0';
commit;

