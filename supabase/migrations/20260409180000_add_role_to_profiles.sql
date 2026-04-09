-- Add role column to profiles table
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS role TEXT DEFAULT 'user' CHECK (role IN ('admin', 'user'));

-- Update any existing null roles to 'user'
UPDATE public.profiles SET role = 'user' WHERE role IS NULL;
