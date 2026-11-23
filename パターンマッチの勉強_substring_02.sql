--regex_practice
with hello as (
    select * from regex_practice
)


/*
SELECT id, array_agg(m.val[1]) 
FROM hello, 
LATERAL regexp_matches(username, '\d+', 'g') AS m(val)
GROUP BY id;

SELECT id, string_agg(m.val[1], ', ') AS numbers
FROM hello,
LATERAL regexp_matches(username, '\d+', 'g') AS m(val)
GROUP BY id;
*/
/*
パターン:   %  #"  is  "#  %
解釈:     [前方の余計な文字] [抽出スタート] is [抽出ストップ] [後方の余計な文字]
*/
/*
select id,username,array_agg(m.val[1])
from hello,LATERAL regexp_matches(username,'\d+','g') as m(val)
where id=1010
group by id,username;
select id,username,a.v[1]
from hello,LATERAL regexp_matches(username,'\d+','g') as a(v)
where id=1010
*/


select id,username,a.v
from hello h
cross join lateral (select regexp_matches(username,'\d+','g') as r from hello h2 where h2.id=h.id order by r desc limit 1) as a(v)
where id=1010;



