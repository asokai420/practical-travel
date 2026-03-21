-- Allow public read on all tables (no auth needed to browse)
ALTER TABLE locations ENABLE ROW LEVEL SECURITY;
ALTER TABLE topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE city_content ENABLE ROW LEVEL SECURITY;
ALTER TABLE content_flags ENABLE ROW LEVEL SECURITY;

-- Locations: anyone can read
CREATE POLICY "public read locations" ON locations
  FOR SELECT USING (true);

-- Topics: anyone can read
CREATE POLICY "public read topics" ON topics
  FOR SELECT USING (true);

-- City content: anyone can read
CREATE POLICY "public read city_content" ON city_content
  FOR SELECT USING (true);

-- City content: only service role can insert/update (AI generation)
CREATE POLICY "service role write city_content" ON city_content
  FOR ALL USING (auth.role() = 'service_role');

-- Content flags: anyone can insert (community flagging)
CREATE POLICY "public insert content_flags" ON content_flags
  FOR INSERT WITH CHECK (true);
