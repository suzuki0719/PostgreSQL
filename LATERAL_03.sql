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

drop sequence if exists seq_hello;
create sequence seq_hello start with 1;

drop sequence if exists seq_world;
create sequence seq_world;

create table tbl_hello(
    id integer default nextval('seq_hello'),
    name text,
    sales integer,
    date date
);

do $$
declare
    i integer;
    j integer;
    name text;
begin
    for i in 0..10 loop
        name = myRndString(5);
        for j in 0..10 loop
            insert into tbl_hello(name,sales,date)
            values(
                name,
                (floor(random()*10000)::integer),
                CURRENT_DATE - concat((floor(random()*10)::integer)::text,'days')::interval
            );
        end loop;
    end loop;
end; $$ LANGUAGE plpgsql;

select h.name,h.sales,calc.tax,calc.sales2,h.date 
from tbl_hello as h
cross join lateral(select sales  * 0.01 as tax) as step1
cross join lateral(select step1.tax,sales+step1.tax as sales2) as calc;


/*
select * from tbl_hello;
select * from tbl_world;

/*
create table tbl_world(
    id integer  FOREIGN KEY REFERENCES tbl_hello(id)
);


/*

例2：計算結果を使い回す（SQLをスッキリさせる）

「（単価 × 数量）に消費税を掛けた『税込金額』を計算し、さらにその『税込金額』をもとにポイントや割引額を計算したい」というケースです。
通常のSQLだと、同じ計算式（price * quantity * 1.1 など）を何度も書くハメになりますが、LATERAL を使えば計算結果に名前をつけて使い回せます。

SELECT 
    p.product_name,
    calc.subtotal,
    calc.tax_included,
    calc.tax_included * 0.05 AS point -- 💡 定義した tax_included を早速使い回す！
FROM purchase_log p
CROSS JOIN LATERAL (
    SELECT 
        p.price * p.quantity AS subtotal,
        (p.price * p.quantity * 1.1)::int AS tax_included
) calc;

*/

/*

例3：文字列をカンマで分割して、元の行と紐付ける

「apple,orange,banana」のように、1つのカラムにカンマ区切りで入ってしまっているデータを分解して、
元のレコードと一緒に並べたいケースです（今回の正規表現の例に一番近いです）。
SELECT 
    h.name, 
    item.hobby
FROM hobbies_table h
CROSS JOIN LATERAL string_to_table(h.hobbies, ',') AS item(hobby);
*/


/*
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
    */

