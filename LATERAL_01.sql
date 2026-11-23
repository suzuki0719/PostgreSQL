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
create table tbl_Hello(product text,price integer, amount integer);
do $$
declare
    i integer;
begin
    for i in 0..10 loop
        insert into tbl_Hello(product,price,amount)
        values(myRndString(3),floor(random()*1000),floor(random()*100));
    end loop;
end; $$ LANGUAGE plpgsql;

/*宿題:なぜcross joinか理解する → 結合するための列か不要だから */
select h.product,h.price,h.amount,calc.total,calc.tax
from tbl_hello as h
cross  join LATERAL(
    select 
        h.price * h.amount as total,
        h.price * h.amount * 1.1 as tax

) as calc;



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


