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
  { id: 'agriculture', name: 'Agriculture & Rural Development', icon: '🌾' },
  { id: 'banking', name: 'Banking & Financial Services', icon: '🏦' },
  { id: 'business', name: 'Business & Entrepreneurship', icon: '💼' },
  { id: 'education', name: 'Education & Learning', icon: '📚' },
  { id: 'health', name: 'Health & Wellness', icon: '🏥' },
  { id: 'housing', name: 'Housing & Shelter', icon: '🏠' },
  { id: 'safety', name: 'Public Safety & Law', icon: '🛡️' },
  { id: 'science', name: 'Science & IT', icon: '💻' },
  { id: 'skills', name: 'Skills & Employment', icon: '🔧' },
  { id: 'social', name: 'Social Welfare & Empowerment', icon: '🤝' },
  { id: 'women', name: 'Women & Child Development', icon: '👩‍👧' },
  { id: 'womens-empowerment', name: 'Womens Empowerment', icon: '💪' },
  { id: 'sports', name: 'Sports & Culture', icon: '🏅' },
  { id: 'transport', name: 'Transport & Infrastructure', icon: '🚆' },
  { id: 'travel', name: 'Travel & Tourism', icon: '✈️' },
  { id: 'utility', name: 'Utility & Sanitation', icon: '🚰' },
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

export const SAMPLE_SCHEMES: Scheme[] = [
  {
    id: '1', name: 'PM Kisan Samman Nidhi', category: 'agriculture',
    description: 'Pradhan Mantri Kisan Samman Nidhi is a Central Sector scheme which provides income support of ₹6,000 per year to all farmer families across the country in three equal installments of ₹2,000 each every four months.',
    eligibility: 'All land-holding farmer families with cultivable land. The family should have a valid Aadhaar card and bank account.',
    benefits: '₹6,000 per year directly transferred to the bank account in three installments of ₹2,000 each.',
    documents: 'Aadhaar Card, Land ownership documents, Bank account details, Mobile number',
    applicationProcess: '1. Visit the official PM-KISAN portal\n2. Click on New Farmer Registration\n3. Enter Aadhaar number and captcha\n4. Fill in personal and land details\n5. Submit application and note registration number',
    officialLink: 'https://pmkisan.gov.in/', ministry: 'Ministry of Agriculture', stateOrCentral: 'Central',
    tags: ['farmer', 'income support', 'agriculture'], featured: true
  },
  {
    id: '2', name: 'Beti Bachao Beti Padhao', category: 'women',
    description: 'A national campaign aimed at generating awareness and improving the efficiency of welfare services intended for girls. It addresses the declining child sex ratio and empowers the girl child through education.',
    eligibility: 'Girl children aged 0-10 years. Parents can open a Sukanya Samriddhi Account under this scheme.',
    benefits: 'Financial assistance for education, awareness campaigns, community mobilization, and support for girl child welfare programs.',
    documents: 'Birth Certificate, Aadhaar Card of parent/guardian, Address proof, Passport-size photographs',
    applicationProcess: '1. Visit nearest bank or post office\n2. Open Sukanya Samriddhi Account\n3. Submit required documents\n4. Make initial deposit\n5. Receive passbook',
    officialLink: 'https://wcd.nic.in/bbbp-schemes', ministry: 'Ministry of Women & Child Development', stateOrCentral: 'Central',
    tags: ['women', 'girl child', 'education'], featured: true
  },
  {
    id: '3', name: 'Ayushman Bharat - PMJAY', category: 'health',
    description: 'Pradhan Mantri Jan Arogya Yojana provides health insurance coverage of ₹5 lakh per family per year for secondary and tertiary care hospitalization to over 12 crore poor and vulnerable families.',
    eligibility: 'Families identified based on deprivation and occupational criteria as per SECC 2011 data.',
    benefits: 'Health insurance cover of ₹5 lakh per family per year. Covers pre and post hospitalization expenses. Cashless and paperless treatment at empanelled hospitals.',
    documents: 'Aadhaar Card, Ration Card, SECC data verification, Mobile number',
    applicationProcess: '1. Check eligibility at mera.pmjay.gov.in\n2. Visit nearest CSC or empanelled hospital\n3. Verify identity with Aadhaar\n4. Get Ayushman Card generated\n5. Avail free treatment at any empanelled hospital',
    officialLink: 'https://pmjay.gov.in/', ministry: 'Ministry of Health', stateOrCentral: 'Central',
    tags: ['health', 'insurance', 'hospital'], featured: true
  },
  {
    id: '4', name: 'PM Awas Yojana', category: 'housing',
    description: 'Pradhan Mantri Awas Yojana aims to provide affordable housing to the urban and rural poor by 2024. Financial assistance is provided for construction, enhancement, or purchase of houses.',
    eligibility: 'EWS/LIG/MIG families who do not own a pucca house. Annual household income criteria applies based on category.',
    benefits: 'Subsidy of ₹1.5 lakh to ₹2.67 lakh on home loan interest. Financial assistance up to ₹1.20 lakh for house construction in rural areas.',
    documents: 'Aadhaar Card, Income Certificate, Address Proof, Bank Account, Proof that beneficiary does not own pucca house',
    applicationProcess: '1. Visit official PMAY website\n2. Select "Citizen Assessment" option\n3. Enter Aadhaar number\n4. Fill in personal and income details\n5. Submit and track application',
    officialLink: 'https://pmaymis.gov.in/', ministry: 'Ministry of Housing', stateOrCentral: 'Central',
    tags: ['housing', 'subsidy', 'home loan'], featured: true
  },
  {
    id: '5', name: 'Startup India', category: 'business',
    description: 'Startup India initiative aims to build a strong ecosystem for nurturing innovation and startups in India. It provides tax benefits, funding support, and simplified regulations.',
    eligibility: 'Entity incorporated as Private Limited Company, Partnership Firm, or LLP. Working towards innovation and should not be formed by splitting up or reconstruction of existing business.',
    benefits: 'Tax exemption for 3 consecutive years, self-certification compliance, patent filing support, Fund of Funds support, faster exit for startups.',
    documents: 'Certificate of Incorporation, Business Plan, PAN Card, DPIIT Recognition Certificate',
    applicationProcess: '1. Register on Startup India portal\n2. Apply for DPIIT recognition\n3. Submit documents and business plan\n4. Get recognized as a Startup\n5. Avail benefits',
    officialLink: 'https://www.startupindia.gov.in/', ministry: 'DPIIT, Ministry of Commerce', stateOrCentral: 'Central',
    tags: ['business', 'startup', 'tax exemption', 'entrepreneur']
  },
  {
    id: '6', name: 'National Scholarship Portal', category: 'education',
    description: 'A one-stop solution for end-to-end scholarship process from submission of application, verification, sanction, and disbursal to students belonging to various categories.',
    eligibility: 'Students from SC/ST/OBC/Minority/EBC categories studying in recognized institutions. Family income criteria varies by scheme.',
    benefits: 'Financial assistance ranging from ₹5,000 to ₹2,00,000 per year depending on the scholarship type and course level.',
    documents: 'Aadhaar Card, Income Certificate, Caste Certificate, Previous year marksheet, Bank account, Fee receipt, Institution verification',
    applicationProcess: '1. Register on National Scholarship Portal\n2. Fill in application form\n3. Upload required documents\n4. Submit for institute verification\n5. Track application status',
    officialLink: 'https://scholarships.gov.in/', ministry: 'Ministry of Education', stateOrCentral: 'Central',
    tags: ['education', 'scholarship', 'student'], featured: true
  },
  {
    id: '7', name: 'Mudra Yojana', category: 'banking',
    description: 'Pradhan Mantri MUDRA Yojana provides loans up to ₹10 lakh to non-corporate, non-farm small/micro enterprises for income-generating activities.',
    eligibility: 'Any Indian citizen with a business plan for non-farm income generating activity. Micro and small enterprises.',
    benefits: 'Shishu: Loans up to ₹50,000. Kishore: Loans from ₹50,001 to ₹5 lakh. Tarun: Loans from ₹5,00,001 to ₹10 lakh. No collateral required.',
    documents: 'Identity Proof, Address Proof, Business plan, Proof of business existence, Passport-size photographs',
    applicationProcess: '1. Visit nearest bank, MFI, or NBFC\n2. Fill MUDRA loan application\n3. Submit business plan and documents\n4. Loan sanctioning and disbursement',
    officialLink: 'https://www.mudra.org.in/', ministry: 'Ministry of Finance', stateOrCentral: 'Central',
    tags: ['loan', 'business', 'micro enterprise', 'MUDRA']
  },
  {
    id: '8', name: 'Ujjwala Yojana', category: 'social',
    description: 'Pradhan Mantri Ujjwala Yojana provides free LPG connections to women from BPL households, reducing health hazards from cooking with fossil fuels.',
    eligibility: 'Women from BPL households aged 18 years and above. Must not have an existing LPG connection in the household.',
    benefits: 'Free LPG connection with financial assistance of ₹1,600 per connection. Includes cylinder, regulator, booklet, and hose.',
    documents: 'BPL Certificate/Ration Card, Aadhaar Card, Bank Account, Passport-size photograph, Address proof',
    applicationProcess: '1. Visit nearest LPG distributor\n2. Fill Ujjwala application form\n3. Submit KYC documents\n4. Verify BPL status\n5. Receive free LPG connection',
    officialLink: 'https://www.pmuy.gov.in/', ministry: 'Ministry of Petroleum', stateOrCentral: 'Central',
    tags: ['LPG', 'women', 'BPL', 'cooking gas']
  },
  {
    id: '9', name: 'Skill India Mission', category: 'skills',
    description: 'Pradhan Mantri Kaushal Vikas Yojana (PMKVY) aims to enable Indian youth to take up skill training to become employable and earn their livelihood.',
    eligibility: 'Indian nationals who are school/college dropouts or unemployed. Age group typically 15-45 years.',
    benefits: 'Free skill training, certification, monetary reward of ₹8,000 on successful certification, placement assistance.',
    documents: 'Aadhaar Card, Address proof, Educational certificates, Bank account details, Passport-size photographs',
    applicationProcess: '1. Visit PMKVY website or nearest training center\n2. Select desired skill course\n3. Enroll and attend training\n4. Complete assessment\n5. Receive certificate and monetary reward',
    officialLink: 'https://www.pmkvyofficial.org/', ministry: 'Ministry of Skill Development', stateOrCentral: 'Central',
    tags: ['skill', 'training', 'employment', 'youth']
  },
  {
    id: '10', name: 'Ladli Behna Yojana', category: 'womens-empowerment',
    description: 'Mukhyamantri Ladli Behna Yojana is a state scheme providing monthly financial assistance to women for their economic empowerment and well-being.',
    eligibility: 'Women aged 21-60 years belonging to the state. Family annual income should be less than ₹2.5 lakh.',
    benefits: 'Monthly financial assistance of ₹1,250 directly transferred to bank account. Amount to be increased to ₹3,000 per month.',
    documents: 'Aadhaar Card, Samagra ID, Bank account, Income certificate, Age proof, Residence proof',
    applicationProcess: '1. Visit nearest camp/gram panchayat\n2. Fill application form\n3. Submit documents for verification\n4. Application approved after verification\n5. Amount transferred monthly',
    officialLink: 'https://ladlibahna.mp.gov.in/', ministry: 'State Government', stateOrCentral: 'Maharashtra',
    tags: ['women', 'empowerment', 'financial assistance'], featured: true
  },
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
    // 1. Get sample and local storage schemes as baseline
    let baseSchemes: Scheme[] = [...SAMPLE_SCHEMES];
    const stored = localStorage.getItem('sahayta_schemes');
    if (stored) {
      try { 
        const local = JSON.parse(stored); 
        // Merge local storage if any (legacy support)
        local.forEach((ls: Scheme) => {
          if (!baseSchemes.find(bs => bs.name.toLowerCase() === ls.name.toLowerCase())) {
            baseSchemes.push(ls);
          }
        });
      } catch (e) { console.error('Local storage parse error', e); }
    }

    // 2. If DB schemes are still loading, return the base schemes for initial UI
    if (isLoading) {
      console.log('[Schemes] DB is still loading, showing base schemes.');
      return baseSchemes;
    }

    // 3. If DB fetch errored or returned nothing, return base
    if (!dbSchemes || dbSchemes.length === 0) {
      console.log('[Schemes] No DB schemes found or error, showing base schemes.');
      return baseSchemes;
    }

    // 4. Robust Merge Logic (Source of Truth is DB):
    console.log(`[Schemes] Merging ${dbSchemes.length} cloud schemes with base data.`);
    const merged = [...dbSchemes];
    const dbNames = new Set(dbSchemes.map(s => s.name.toLowerCase().trim()));

    // Merge in base schemes (samples/local) only if they don't exist in the DB (by name)
    baseSchemes.forEach(s => {
      const normalizedName = s.name.toLowerCase().trim();
      if (!dbNames.has(normalizedName)) {
        merged.push(s);
      }
    });

    return merged;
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
    SAMPLE_SCHEMES
  };
};
