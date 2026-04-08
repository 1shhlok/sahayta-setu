import { supabase } from '@/integrations/supabase/client';
import { Button } from '@/components/ui/button';

export const GoogleSignIn = () => {
  const handleSignIn = async () => {
    const { error } = await supabase.auth.signInWithOAuth({
      provider: 'google',
      options: {
        redirectTo: window.location.origin,
      },
    });
    if (error) console.error('Error signing in:', error);
  };

  return (
    <Button onClick={handleSignIn} variant="outline">
      Sign in with Google
    </Button>
  );
};