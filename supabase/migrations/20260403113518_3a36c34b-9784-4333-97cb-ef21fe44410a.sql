-- Create newsletters table
CREATE TABLE public.newsletters (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT,
  letter_image_url TEXT,
  published_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

ALTER TABLE public.newsletters ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view newsletters"
  ON public.newsletters FOR SELECT
  USING (true);

CREATE POLICY "Authenticated users can insert newsletters"
  ON public.newsletters FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Authenticated users can update newsletters"
  ON public.newsletters FOR UPDATE
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated users can delete newsletters"
  ON public.newsletters FOR DELETE
  TO authenticated
  USING (true);

CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SET search_path = public;

CREATE TRIGGER update_newsletters_updated_at
  BEFORE UPDATE ON public.newsletters
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

INSERT INTO storage.buckets (id, name, public)
VALUES ('newsletter-letters', 'newsletter-letters', true);

CREATE POLICY "Letter images are publicly accessible"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'newsletter-letters');

CREATE POLICY "Authenticated users can upload letter images"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (bucket_id = 'newsletter-letters');

CREATE POLICY "Authenticated users can update letter images"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (bucket_id = 'newsletter-letters');

CREATE POLICY "Authenticated users can delete letter images"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (bucket_id = 'newsletter-letters');