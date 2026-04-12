import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';
import { supabase } from '@/integrations/supabase/client';
import type { Database } from '@/integrations/supabase/types';

export type Scheme = {
  id: string;
  name: string;
  category: string;
  description: string;
  eligibility: string;
  benefits: string;
  documents: string;
  applicationProcess: string;
  officialLink: string;
  ministry: string;
  stateOrCentral: string;
  tags: string[];
  featured?: boolean;
};

type DbScheme = Database['public']['Tables']['schemes']['Row'];

// Helper to convert DB format to App format
const fromDb = (db: DbScheme): Scheme => ({
  id: db.id,
  name: db.name,
  category: db.category,
  description: db.description || '',
  eligibility: db.eligibility || '',
  benefits: db.benefits || '',
  documents: db.documents || '',
  applicationProcess: db.application_process || '',
  officialLink: db.official_link || '',
  ministry: db.ministry || '',
  stateOrCentral: db.state_or_central || '',
  tags: db.tags || [],
  featured: db.featured || false,
});

// Helper to convert App format to DB format
const toDb = (scheme: Partial<Scheme>): Partial<Database['public']['Tables']['schemes']['Insert']> => ({
  name: scheme.name,
  category: scheme.category,
  description: scheme.description,
  eligibility: scheme.eligibility,
  benefits: scheme.benefits,
  documents: scheme.documents,
  application_process: scheme.applicationProcess,
  official_link: scheme.officialLink,
  ministry: scheme.ministry,
  state_or_central: scheme.stateOrCentral,
  tags: scheme.tags,
  featured: scheme.featured,
});

export const CATEGORIES = [
  { id: 'agriculture', name: 'Agriculture, Rural & Environment', icon: '🌾' },
  { id: 'social-development', name: 'Benefit & Social Development', icon: '🤝' },
  { id: 'business', name: 'Business & Self-Employed', icon: '💼' },
  { id: 'transport', name: 'Driving & Transport', icon: '🚗' },
  { id: 'education', name: 'Education & Learning', icon: '📚' },
  { id: 'governance', name: 'Governance & Planning', icon: '🏛️' },
  { id: 'housing', name: 'Housing & Local Services', icon: '🏠' },
  { id: 'health', name: 'Health & Wellness', icon: '🏥' },
  { id: 'jobs', name: 'Jobs & Employment', icon: '👷' },
  { id: 'legal', name: 'Justice, Law & Grievances', icon: '⚖️' },
  { id: 'finance', name: 'Money & Taxes', icon: '💰' },
  { id: 'science-it', name: 'Science, IT & Communication', icon: '💻' },
  { id: 'women', name: 'Women Empowerment', icon: '👩' },
];

export const STATES = [
  'All India (Central)', 'Andhra Pradesh', 'Bihar', 'Delhi', 'Goa', 'Gujarat', 'Haryana',
  'Karnataka', 'Kerala', 'Madhya Pradesh', 'Maharashtra', 'Punjab', 'Rajasthan',
  'Tamil Nadu', 'Telangana', 'Uttar Pradesh', 'West Bengal'
];

export const BENEFICIARY_TYPES = [
  'All', 'Farmer', 'Student', 'Women', 'Senior Citizen', 'SC/ST/OBC', 'BPL Family',
  'Entrepreneur', 'Disabled', 'Transgender', 'Youth', 'Children'
];



export const useSchemes = () => {
  const queryClient = useQueryClient();

  const { data: dbSchemes, isLoading, isError } = useQuery({
    queryKey: ['schemes'],
    queryFn: async () => {
      console.log('[Database] Fetching schemes...');
      const { data, error } = await supabase.from('schemes').select('*').order('created_at', { ascending: false });
      if (error) {
        console.error('[Database] Fetch error:', error);
        throw error;
      }
      console.log(`[Database] Successfully fetched ${data.length} schemes from cloud.`);
      return data.map(fromDb);
    },
  });

  const getStoredSchemes = (): Scheme[] => {
    // Source of truth is Supabase DB
    if (isLoading) {
      console.log('[Schemes] DB is still loading...');
      return [];
    }

    if (!dbSchemes || dbSchemes.length === 0) {
      console.log('[Schemes] No schemes found in database.');
      return [];
    }

    console.log(`[Schemes] Loaded ${dbSchemes.length} schemes from cloud.`);
    return dbSchemes;
  };

  const upsertMutation = useMutation({
    mutationFn: async (scheme: Partial<Scheme> & { id?: string }) => {
      const dbData = toDb(scheme);
      
      // If we have a UUID (Supabase ID), we update
      if (scheme.id && scheme.id.includes('-')) {
        const { data, error } = await supabase
          .from('schemes')
          .update(dbData)
          .eq('id', scheme.id)
          .select()
          .single();
        if (error) throw error;
        return data;
      } 
      
      // Otherwise (New Scheme OR Legacy Numeric ID), we insert as a new Cloud record
      const { data, error } = await supabase
        .from('schemes')
        .insert(dbData)
        .select()
        .single();
        
      if (error) throw error;
      return data;
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['schemes'] });
    },
  });

  const deleteMutation = useMutation({
    mutationFn: async (id: string) => {
      // Only delete from Supabase if it's a UUID
      if (id.includes('-')) {
        const { error } = await supabase.from('schemes').delete().eq('id', id);
        if (error) throw error;
      }
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['schemes'] });
    },
  });

  const syncToCloud = async (schemes: Scheme[]) => {
    // Convert all to DB format and remove IDs to let Supabase generate UUIDs
    const dbData = schemes.map(s => toDb(s));
    
    // Use upsert on name to prevent duplicates if user clicks sync multiple times
    const { error } = await supabase
      .from('schemes')
      .upsert(dbData, { onConflict: 'name' });
      
    if (error) throw error;
    queryClient.invalidateQueries({ queryKey: ['schemes'] });
  };

  return {
    getStoredSchemes,
    isLoading,
    isError,
    upsertScheme: upsertMutation.mutateAsync,
    deleteScheme: deleteMutation.mutateAsync,
    syncToCloud,
  };
};
