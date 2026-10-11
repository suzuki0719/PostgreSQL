
/*
　\COPY ＜table name＞ FROM 'location + file_name' DELIMITER ',' CSV HEADER;
*/

drop table if exists tbl_movies;
drop sequence if exists seq_movies;

drop table if exists tbl_companies;
drop  sequence if exists seq_companies;

create sequence seq_movies;
create table if not exists tbl_movies(
    id integer default nextval('seq_movies'),
    title text,
    director text
);

create sequence seq_companies;
create table tbl_companies(
    zip text,
    name text,
    prefcture text,
    town text,
    city text,
    city2 text
);



--　\COPY tbl_movies FROM 'C:\Users\suzuk\Downloads\movies_and_directors.csv' DELIMITER ',' CSV HEADER;
--\COPY tbl_companies FROM 'C:\Users\suzuk\Downloads\Companies.csv' DELIMITER ',' CSV HEADER;