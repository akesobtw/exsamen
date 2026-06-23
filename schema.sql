CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    created_at DATE
);

CREATE TABLE Posts (
    post_id SERIAL PRIMARY KEY,
    author_id INT REFERENCES Users(user_id),
    post_text TEXT,
    published_at TIMESTAMP
);

CREATE TABLE Activities (
    activity_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(user_id),
    action_type VARCHAR(20) CHECK (action_type IN ('like','comment','share','view')),
    post_id INT DEFAULT 0,
    timestamp TIMESTAMP
);

-- индекс для ускорения поиска
CREATE INDEX idx_user_action ON Activities(user_id, action_type);

-- comment_text тазалау (егер ETL болса)
UPDATE Activities
SET post_id = 0
WHERE post_id IS NULL;