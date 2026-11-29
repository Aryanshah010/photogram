CREATE TABLE IF NOT EXISTS users_registration (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS genre (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS user_profile (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users_registration(id) ON DELETE CASCADE,
    fullname TEXT NOT NULL DEFAULT 'Real Name',
    city TEXT NOT NULL DEFAULT 'city',
    country TEXT NOT NULL DEFAULT 'country',
    bio TEXT NOT NULL DEFAULT 'biography',
    image_path TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS post (
    post_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users_registration(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    description TEXT,
    genre_id INTEGER NOT NULL REFERENCES genre(id),
    location TEXT NOT NULL,
    image_path TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS likes (
    post_id INTEGER NOT NULL REFERENCES post(post_id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users_registration(id) ON DELETE CASCADE,
    liked_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (post_id, user_id)
);

INSERT INTO genre (name) VALUES
    ('Architecture'),
    ('Nature'),
    ('Portrait'),
    ('Street'),
    ('Travel'),
    ('Wildlife')
ON CONFLICT (name) DO NOTHING;
