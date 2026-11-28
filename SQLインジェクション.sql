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

drop table if exists "select";
drop sequence if exists seq_hello;
create sequence seq_hello start with 1;

drop sequence if exists seq_world;
create sequence seq_world;

do $$
declare
    username text;
    s text;
    r record;
begin
    --正常
    username ='''user_125''';
    s:='select id,username from regex_practice where username=' || username || ' and id=1';
    for r in execute s loop
        raise info '00:%',r;
    end loop;

    --SQLインジェクション起きる(id=2 でマッチしないがコメント化されてしまうので通ってしまう)
    username ='''user_125'' and 1=1 --';
    s:='select id,username from regex_practice where username=' || username || ' and id=2'; 
    for r in execute s loop
        raise info '11:%',r;
    end loop;

    --SQLインジェクションを防ぐ usingを使用する
    username := 'user_125';  --正しいパラメータ
    username := 'user_125 and 1=1 --';  --悪意あるパラメータ
    s := 'select id, username from regex_practice where username = $1 and id = 1'; 
    for r in execute s USING username loop
        raise info '22:%',r;
    end loop;

    --SQLインジェクションを防ぐ quote_literalを使用する
    username := 'user_125';  --正しいパラメータ
    username := 'user_125 and 1=1 --';  --悪意あるパラメータ
    s := 'select id, username from regex_practice where username =  ' || quote_literal(username) || '  and id = 1'; 
    for r in execute s USING username loop
        raise info '22:%',r;
    end loop;



end $$ LANGUAGE plpgsql;
