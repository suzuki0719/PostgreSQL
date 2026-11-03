drop function if exists func_hello;
drop table if exists tbl_hello;
drop sequence if exists seq_hello;

create sequence seq_hello
start with 1
increment 1
maxvalue 10000
cycle;

create 
