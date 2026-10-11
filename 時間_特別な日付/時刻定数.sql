drop function if exists func_hello;
drop table if exists tbl_hello;
drop sequence if exists seq_hello;

create table tbl_hello(
    epoch date,
    infinity date,
    infinity2 date,
    now date,
    today date,
    tomorrow date,
    yesterday date,
    allballs time
);

insert into tbl_hello(
    epoch,
    infinity,
    infinity2,
    now,
    today,
    tomorrow,
    yesterday,
    allballs
)
values(
    date 'epoch',
    date 'infinity',
    date '-infinity',
    date 'now',
    date 'today',
    date 'tomorrow',
    date 'yesterday',
    time 'allballs'
);

select * from tbl_hello;