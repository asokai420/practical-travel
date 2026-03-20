-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Geographic hierarchy (continent > country > state/region > city)
CREATE TABLE locations (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name        text NOT NULL,
  slug        text NOT NULL,
  type        text NOT NULL CHECK (type IN ('continent', 'country', 'state', 'city')),
  parent_id   uuid REFERENCES locations(id),
  lat         numeric,
  lng         numeric,
  created_at  timestamptz NOT NULL DEFAULT now(),
  UNIQUE(slug, parent_id)
);

CREATE INDEX idx_locations_parent ON locations(parent_id);
CREATE INDEX idx_locations_type ON locations(type);
CREATE INDEX idx_locations_slug ON locations(slug);

-- Topic tree (the schema)
CREATE TABLE topics (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug          text NOT NULL UNIQUE,
  name          text NOT NULL,
  parent_id     uuid REFERENCES topics(id),
  display_order int NOT NULL DEFAULT 0,
  is_leaf       boolean NOT NULL DEFAULT false,
  ai_prompt     text,
  brevity_cap   int DEFAULT 10,
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX idx_topics_parent ON topics(parent_id);
CREATE INDEX idx_topics_slug ON topics(slug);

-- City content (city x topic)
CREATE TABLE city_content (
  id                uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  city_id           uuid NOT NULL REFERENCES locations(id),
  topic_id          uuid NOT NULL REFERENCES topics(id),
  content           text NOT NULL,
  generated_at      timestamptz NOT NULL DEFAULT now(),
  generation_source text NOT NULL DEFAULT 'ai',
  version           int NOT NULL DEFAULT 1,
  is_stale          boolean NOT NULL DEFAULT false,
  stale_reason      text,
  created_at        timestamptz NOT NULL DEFAULT now(),
  UNIQUE(city_id, topic_id)
);

CREATE INDEX idx_city_content_city ON city_content(city_id);
CREATE INDEX idx_city_content_topic ON city_content(topic_id);
CREATE INDEX idx_city_content_stale ON city_content(is_stale);

-- Content flags (community corrections)
CREATE TABLE content_flags (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  content_id  uuid NOT NULL REFERENCES city_content(id),
  reason      text NOT NULL CHECK (reason IN ('outdated', 'wrong', 'incomplete')),
  note        text,
  created_at  timestamptz NOT NULL DEFAULT now()
);
