--regex_practice
with hello as (
    select * from regex_practice
)

/*
パターン:   %  #"  is  "#  %
解釈:     [前方の余計な文字] [抽出スタート] is [抽出ストップ] [後方の余計な文字]
*/
select 
username, 
substring(username FROM '%#"user#"%' FOR '#')
from hello
where substring(username from '%#"user#"%' for '#') is NOT NULL;