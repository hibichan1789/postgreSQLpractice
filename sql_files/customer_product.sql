-- customerテーブルの作成
CREATE TABLE IF NOT EXISTS customers(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE
);
-- UNIQUE は一意制限だけであるためNULLもはいる

-- productsテーブルの作成
CREATE TABLE IF NOT EXISTS products(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name TEXT NOT NULL,
    price INTEGER,
    customer_id INTEGER REFERENCES customers(id)
);