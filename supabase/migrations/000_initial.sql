-- Kanso / choimo template initial migration
-- This file sets up the basic RLS policies and helper functions

-- Enable Row Level Security
-- ALTER TABLE [your_table] ENABLE ROW LEVEL SECURITY;

-- Updated at trigger function
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Example RLS policy template:
-- CREATE POLICY "Users can manage own data"
--   ON [your_table] FOR ALL
--   USING (auth.uid() = user_id);

-- Example trigger template:
-- CREATE TRIGGER update_[table]_updated_at
--   BEFORE UPDATE ON [your_table]
--   FOR EACH ROW
--   EXECUTE FUNCTION update_updated_at();
