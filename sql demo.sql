
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'client', -- 'client' или 'admin'
    phone VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE membership_types (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100), -- 'Годовой Безлимит', '12 занятий'
    duration_days INTEGER,
    price DECIMAL(10, 2)
);
CREATE TABLE user_subscriptions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    type_id INTEGER REFERENCES membership_types(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE schedule (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100), -- 'Йога', 'Кроссфит'
    instructor_name VARCHAR(100),
    start_time TIMESTAMP,
    max_capacity INTEGER DEFAULT 20
);
CREATE TABLE attendance (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    schedule_id INTEGER REFERENCES schedule(id), -- К какому занятию пришел
    check_in_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

