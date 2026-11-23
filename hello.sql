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


CREATE TABLE tbl_hello (
    id SERIAL PRIMARY KEY,
    order_code VARCHAR(20),
    user_email VARCHAR(50),
    raw_message TEXT
);

INSERT INTO tbl_hello (order_code, user_email, raw_message) VALUES
('"hell"_ world','aaa','bbb'),
('ORD-202611-001', 'tanaka.taro@example.com', '[INFO] UserID:1042 logged in'),
('ORD-202611-002', 'suzuki_hanako@test.co.jp', '[WARN] UserID:889 retry connection'),
('ORD-202612-015', 'sato-ken@example.com', '[ERROR] UserID:5012 failed payment');


do $$
declare
    sql text;
begin


    /*
    EXECUTE select order_code from tbl_hello
    INTO ss
    USING code;
    */

    /*
    execute
    select order_code from tbl_hello
    into s
    where order_code = $1
    using code; 
    */

end;$$ LANGUAGE plpgsql;