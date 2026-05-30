-- テーブルの作成
CREATE TABLE IF NOT EXISTS practice_table(
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- データの挿入
INSERT INTO practice_table (name) VALUES
('Test User 1'),
('Test User 2'),
('Test User 3');