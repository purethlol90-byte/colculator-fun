DO $do$
BEGIN
  EXECUTE 'DROP TABLE IF EXISTS comments';
  EXECUTE 'DROP TABLE IF EXISTS likes';
  EXECUTE 'DROP TABLE IF EXISTS photos';
  EXECUTE 'DROP TABLE IF EXISTS users';

  EXECUTE $sql$
    CREATE TABLE users (
      id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
      name VARCHAR(100) NOT NULL,
      email VARCHAR(255) NOT NULL UNIQUE,
      avatar_initials VARCHAR(10) NOT NULL DEFAULT '',
      password_hash VARCHAR(255),
      created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
    )
  $sql$;

  EXECUTE $sql$
    CREATE TABLE photos (
      id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
      user_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
      title VARCHAR(200) NOT NULL,
      description TEXT,
      image_url VARCHAR(2048) NOT NULL,
      storage_provider VARCHAR(50) NOT NULL DEFAULT 'external',
      storage_key VARCHAR(2048),
      width INTEGER,
      height INTEGER,
      is_public BOOLEAN NOT NULL DEFAULT TRUE,
      created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
      updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
    )
  $sql$;

  EXECUTE 'CREATE INDEX photos_user_id_index ON photos(user_id)';
  EXECUTE 'CREATE INDEX photos_created_at_index ON photos(created_at)';

  EXECUTE $sql$
    CREATE TABLE likes (
      id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
      photo_id BIGINT NOT NULL REFERENCES photos(id) ON DELETE CASCADE,
      user_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
      guest_id UUID NOT NULL,
      created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
      UNIQUE (photo_id, user_id),
      UNIQUE (photo_id, guest_id)
    )
  $sql$;

  EXECUTE $sql$
    CREATE TABLE comments (
      id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
      photo_id BIGINT NOT NULL REFERENCES photos(id) ON DELETE CASCADE,
      user_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
      body TEXT NOT NULL,
      created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
    )
  $sql$;

  INSERT INTO users (name, email, avatar_initials) VALUES
    ('Mia Chen', 'mia@example.com', 'MC'),
    ('Leo Park', 'leo@example.com', 'LP'),
    ('Sofia Reed', 'sofia@example.com', 'SR'),
    ('Theo Miller', 'theo@example.com', 'TM');

  INSERT INTO photos
    (user_id, title, description, image_url, storage_provider, height)
  VALUES
    (1, 'Quiet morning', 'A quiet landscape under soft morning light.',
     'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85',
     'external', 520),
    (2, 'Ocean blue', 'A wide open view toward the ocean.',
     'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=900&q=85',
     'external', 680),
    (3, 'City in motion', 'A dynamic cityscape viewed from above.',
     'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?auto=format&fit=crop&w=900&q=85',
     'external', 450),
    (4, 'Green escape', 'Sunlight passing through a green forest.',
     'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=900&q=85',
     'external', 610),
    (1, 'Soft light', 'Warm sunlight over a calm landscape.',
     'https://images.unsplash.com/photo-1504198453319-5ce911bafcde?auto=format&fit=crop&w=900&q=85',
     'external', 470),
    (2, 'Desert road', 'An open road running through the desert.',
     'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=900&q=85',
     'external', 560),
    (3, 'Slow weekend', 'Green leaves and a peaceful afternoon.',
     'https://images.unsplash.com/photo-1497250681960-ef046c08a56e?auto=format&fit=crop&w=900&q=85',
     'external', 640),
    (4, 'Far horizon', 'Mountain peaks beneath an open sky.',
     'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=900&q=85',
     'external', 490);
END
$do$;
