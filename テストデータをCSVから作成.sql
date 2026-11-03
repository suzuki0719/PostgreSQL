-- 1. 練習用テーブルの作成
CREATE TABLE regex_practice (
    id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    postal_code VARCHAR(10),
    text_comment TEXT
);

-- 2. CSVファイルのインポート (psqlクライアントの場合)
-- ※ファイルパスは実際の環境に合わせて変更してください
\copy regex_practice FROM 'C:\Users\suzuk\Downloads\regex_practice_data_100.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
