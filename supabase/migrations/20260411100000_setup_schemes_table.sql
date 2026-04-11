-- Create schemes table if it doesn't exist
CREATE TABLE IF NOT EXISTS public.schemes (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  description TEXT,
  eligibility TEXT,
  benefits TEXT,
  documents TEXT,
  application_process TEXT,
  official_link TEXT,
  ministry TEXT,
  state_or_central TEXT,
  tags TEXT[],
  featured BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  CONSTRAINT schemes_name_unique UNIQUE (name)
);

-- Enable RLS
ALTER TABLE public.schemes ENABLE ROW LEVEL SECURITY;

-- Policies
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies WHERE tablename = 'schemes' AND policyname = 'Anyone can view schemes'
    ) THEN
        CREATE POLICY "Anyone can view schemes" ON public.schemes FOR SELECT USING (true);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_policies WHERE tablename = 'schemes' AND policyname = 'Authenticated users can manage schemes'
    ) THEN
        CREATE POLICY "Authenticated users can manage schemes" ON public.schemes FOR ALL TO authenticated USING (true);
    END IF;
END $$;

-- Trigger for updated_at
CREATE OR REPLACE TRIGGER update_schemes_updated_at
  BEFORE UPDATE ON public.schemes
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
