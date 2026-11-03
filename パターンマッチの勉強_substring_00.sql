--regex_practice
with hello as (
    select * from regex_practice
)
--select username from hello where username similar to 'user_*';
--SELECT username FROM hello WHERE username SIMILAR TO 'user_*';

--SELECT username FROM hello WHERE username ~ 'use[a-z1-9]*_[1-9]*$';

/*
insert into regex_practice(id,username) values
(1002,'hello%world'),
(1003,'good%morning%yama%kawa');
*/

--select username from hello WHERE username LIKE 'hello\%world'
--select username from hello where username like 'hello\%%';

--select username from hello where username similar to '(user|guest)%'
--insert into regex_practice(id,username) values(1005,'yam**kawa**');
--select id,username,substring(username from '#*kawa#*' for '#' ) from hello order by id desc;

--SELECT id, username, substring(username FROM '%#"[*]kawa[*]#"%' FOR '#') 
--'This is "TOM"' にマッチしませんなぜですか?
--SELECT id, username, substring(username FROM 'is' for '#') 
--SELECT id, username, substring(username FROM '% #"OM"# %' for '#')
/*
パターン:   %  #"  is  "#  %
解釈:     [前方の余計な文字] [抽出スタート] is [抽出ストップ] [後方の余計な文字]
*/
SELECT 
    username,
    substring(username FROM '(kawa)'),
    substring(username FROM 'kawa'),
    substring(username FROM '%#"kawa#"%' FOR '#'),
    substring(username FROM '%#"[*]kawa[*]#"%' FOR '#')
from hello
order by id desc;





--invalid__user#name!