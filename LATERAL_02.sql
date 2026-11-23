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

with hello as(
    select * from regex_practice
)

select id,username,t.tag from hello h
cross join lateral regexp_split_to_table(h.username,'[-_]') t(tag)
--99,42,



SELECT 
    a.id,
    a.title,
    BTRIM(t.tag) AS cleaned_tag -- 前後の余計なスペースを削除
FROM 
    articles a
CROSS JOIN LATERAL 
    -- カンマまたはスペース（の1回以上の繰り返し）を区切り文字にして分割
    regexp_split_to_table(a.tag_string, '[\s,]+') AS t(tag)
WHERE 
    t.tag <> ''; -- 空文字を除外