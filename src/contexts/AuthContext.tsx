import { createContext, useContext, useEffect, useState } from 'react';
import { User } from '@supabase/supabase-js';
import { supabase } from '@/integrations/supabase/client';
import type { Tables } from '@/integrations/supabase/types';

type Profile = Tables<'profiles'>;

interface AuthContextType {
  user: User | null;
  profile: Profile | null;
  loading: boolean;
  isAdmin: boolean;
}

const AuthContext = createContext<AuthContextType>({ 
  user: null, 
  profile: null, 
  loading: true, 
  isAdmin: false 
});

export const AuthProvider = ({ children }: { children: React.ReactNode }) => {
  const [user, setUser] = useState<User | null>(null);
  const [profile, setProfile] = useState<Profile | null>(null);
  const [loading, setLoading] = useState(true);

  // Helper to fetch profile
  const fetchProfile = async (userId: string) => {
    try {
      console.log('Fetching profile for:', userId);
      // Add a 3-second timeout to the database query itself
      const promise = supabase
        .from('profiles')
        .select('*')
        .eq('id', userId)
        .maybeSingle();

      const timeoutPromise = new Promise((_, reject) => 
        setTimeout(() => reject(new Error('Profile fetch timeout')), 3000)
      );

      const { data, error } = await Promise.race([promise, timeoutPromise]) as any;
      
      if (error) {
        console.error('Error fetching profile:', error);
        return null;
      }
      console.log('Profile data received:', data);
      return data;
    } catch (err) {
      console.error('Profile fetch exception:', err);
      return null;
    }
  };

  useEffect(() => {
    let mounted = true;

    // Initial session check
    supabase.auth.getSession().then(({ data: { session } }) => {
      if (!mounted) return;
      console.log('Initial session:', session?.user?.email);
      setUser(session?.user ?? null);
      if (!session?.user) {
        setLoading(false);
      }
    });

    // Handle auth state changes
    const { data: { subscription } } = supabase.auth.onAuthStateChange(async (event, session) => {
      if (!mounted) return;
      console.log('Auth state change event:', event);
      
      setUser(session?.user ?? null);
      
      if (event === 'SIGNED_IN' && session?.user) {
        // Only insert profile if it doesn't exist to avoid overwriting role
        try {
          const { data: existing } = await supabase
            .from('profiles')
            .select('role')
            .eq('id', session.user.id)
            .maybeSingle();
            
          if (!existing) {
            await supabase.from('profiles').insert({
              id: session.user.id,
              email: session.user.email,
              full_name: session.user.user_metadata?.full_name || session.user.user_metadata?.name,
              avatar_url: session.user.user_metadata?.avatar_url,
              role: 'user'
            });
          }
        } catch (e) {
          console.error('Profile sync error:', e);
        }
      }

      if (event === 'SIGNED_OUT') {
        setProfile(null);
        setLoading(false);
      }
    });

    // Safety timeout: ensure loading clears within 5 seconds no matter what
    const timer = setTimeout(() => {
      if (mounted && loading) {
        console.warn('Auth loading safety timeout reached');
        setLoading(false);
      }
    }, 5000);

    return () => {
      mounted = false;
      subscription.unsubscribe();
      clearTimeout(timer);
    };
  }, []);

  // Fetch profile whenever user ID changes
  useEffect(() => {
    let mounted = true;

    const updateProfile = async () => {
      if (user?.id) {
        // Only show loading if we don't already have the profile for this user
        if (!profile || profile.id !== user.id) {
          setLoading(true);
        }
        
        const p = await fetchProfile(user.id);
        
        if (mounted) {
          setProfile(p);
          setLoading(false);
        }
      } else {
        setProfile(null);
        setLoading(false);
      }
    };

    updateProfile();

    return () => { mounted = false; };
  }, [user?.id]); // Only re-run if ID actually changes

  const isAdmin = profile?.role === 'admin';

  return (
    <AuthContext.Provider value={{ user, profile, loading, isAdmin }}>
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => useContext(AuthContext);
