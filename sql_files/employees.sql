-- テーブルの作成
CREATE TABLE IF NOT EXISTS employees(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT,
    department TEXT,
    salary INTEGER
);

-- データの挿入
INSERT INTO employees (name, department, salary) VALUES
('user1', 'sales', 10000),
('user2', 'sales', 15000),
('user3', 'sales', 20000),
('user4', 'dev', 10000),
('user5', 'staff', 5000),
('user5', 'dev', 20000);