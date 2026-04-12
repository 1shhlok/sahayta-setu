-- Auto-generated from sharvariwasnik.xlsx on 2026-04-12
-- Seeds all 324 schemes from the xlsx into Supabase

-- Ensure unique constraint on name exists (required for ON CONFLICT)
-- First, remove duplicate/test rows (keep only the newest one per name)
DELETE FROM public.schemes a
  USING public.schemes b
  WHERE a.name = b.name
    AND a.created_at < b.created_at;

-- Also remove any obvious test entries
DELETE FROM public.schemes WHERE name IN ('Kunal');

ALTER TABLE public.schemes DROP CONSTRAINT IF EXISTS schemes_name_unique;
ALTER TABLE public.schemes ADD CONSTRAINT schemes_name_unique UNIQUE (name);

-- ============================================
-- Category: Agriculture, Rural & Environment (26 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Nanaji Deshmukh Krishi Sanjivani Yojana (PoCRA)',
  'agriculture',
  '📖 Climate-resilient agriculture project supported by World Bank
👥
Applicable: Farmers in Vidarbha & Marathwada
📄
Documents: Aadhaar
Land records
Bank details
🎯
Benefits: 75–100% subsidy
Water conservation
Soil improvement
🌐👉',
  'https://dbt.mahapocra.gov.in',
  ARRAY['agriculture', 'farmer'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'MahaDBT Farmer Scheme Portal',
  'agriculture',
  'Portal
📖 Central platform for all Maharashtra schemes
👥
Applicable: Farmers, students, citizens
📄
Documents: Aadhaar
Bank account
🎯
Benefits: Apply for multiple schemes
Direct Benefit Transfer (DBT)
Transparent system
🌐👉',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['agriculture', 'farmer', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Agriculture Department Portal',
  'agriculture',
  'Portal
📖 Official government department for all agriculture schemes
👥
Applicable: All farmers
🎯
Benefits: Scheme updates
Application services
Notifications
🌐👉',
  'https://krishi.maharashtra.gov.in',
  ARRAY['agriculture', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Agristack Maharashtra Farmer Registration',
  'agriculture',
  '📖 Digital farmer database system
👥
Applicable: Farmers in Maharashtra
📄
Documents: Aadhaar
Land details
🎯
Benefits: Unique Farmer ID
Easy access to 100+ schemes
Faster DBT delivery
🌐👉',
  'https://mhfr.agristack.gov.in',
  ARRAY['agriculture', 'farmer', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Punyashlok Ahilyadevi Holkar Shetkari Karjmafi Yojana',
  'agriculture',
  '📖 Loan waiver scheme for farmers
👥
Applicable: Farmers with crop loans
📄
Documents: Loan documents
Aadhaar
🎯
Benefits: Loan waiver
Financial relief
🌐 Official Info (via govt dept):
👉 Agriculture Department (same portal above)',
  '',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PMFBY (Crop Insurance Scheme)',
  'agriculture',
  '📖 Crop insurance for farmers
👥
Applicable: Farmers (loanee & non-loanee)
🎯
Benefits: Compensation for crop loss
🌐👉',
  'https://pmfby.gov.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Horticulture Mission (Maharashtra)',
  'agriculture',
  '📖 Promote horticulture crops
🎯
Benefits: Subsidy for fruits/vegetables
🌐👉',
  'https://nhm.gov.in',
  ARRAY['agriculture', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Krishi Sinchai Yojana',
  'agriculture',
  '📖 Irrigation scheme
🎯
Benefits: “Har Khet Ko Pani”
🌐👉',
  'https://pmksy.gov.in',
  ARRAY['agriculture', 'farmer'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Soil Health Card Scheme',
  'agriculture',
  '📖 Soil testing scheme
🎯
Benefits: Improve productivity
🌐👉',
  'https://soilhealth.dac.gov.in',
  ARRAY['agriculture', 'health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rashtriya Krishi Vikas Yojana (RKVY)',
  'agriculture',
  '📖 Agricultural development scheme
🎯
Benefits: Funding for agriculture projects
🌐👉',
  'https://rkvy.nic.in',
  ARRAY['agriculture', 'farmer'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Food Security Mission (NFSM)',
  'agriculture',
  '📖 Increase production of crops
🌐👉',
  'https://nfsm.gov.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Kisan Credit Card (KCC)',
  'agriculture',
  '📖 Loan facility for farmers
🌐👉',
  'https://pmkisan.gov.in',
  ARRAY['agriculture', 'farmer', 'loan'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Kisan Samman Nidhi',
  'agriculture',
  '📖 ₹6000/year income support
🌐👉',
  'https://pmkisan.gov.in',
  ARRAY['agriculture', 'farmer'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Dairy Entrepreneurship Development Scheme',
  'agriculture',
  '📖 Dairy farming support
🌐👉',
  'https://nabard.org',
  ARRAY['agriculture', 'entrepreneur'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Blue Revolution Scheme (Fisheries)',
  'agriculture',
  '📖 Fisheries development
🌐👉',
  'https://dof.gov.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Fasal Bima Yojana (PMFBY)',
  'agriculture',
  '📖 Crop insurance scheme
👥
Applicable: All farmers
📄
Documents: Aadhaar
Land records
🎯
Benefits: Compensation for crop loss
🌐',
  'https://pmfby.gov.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Kisan Samman Nidhi',
  'agriculture',
  '📖 Income support ₹6000/year
👥
Applicable: Small farmers
📄
Documents: Aadhaar
🎯
Benefits: Direct bank transfer
🌐',
  'https://pmkisan.gov.in',
  ARRAY['agriculture', 'farmer'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mukhyamantri Saur Krushi Vahini Yojana 2.0',
  'agriculture',
  'Solar feeders for agriculture power supply
🌐 
📝 Provides daytime electricity to farmers using solar power',
  'https://mahadiscom.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mukhyamantri Saur Krushi Pump Yojana',
  'agriculture',
  'Solar pump subsidy for farmers
🌐',
  'https://mahadiscom.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Magel Tyala Shettale Yojana',
  'agriculture',
  '📖 Farm pond scheme for water storage
👥
Applicable: Farmers in drought-prone areas
📄
Documents: Aadhaar
Land records
🎯
Benefits: Water conservation
Irrigation support
Improves crop yield
🌐👉',
  'https://krishi.maharashtra.gov.in',
  ARRAY['agriculture', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atal Bamboo Samruddhi Yojana',
  'agriculture',
  '📖 Promotion of bamboo cultivation
👥
Applicable: Farmers and rural entrepreneurs
📄
Documents: Aadhaar
Land documents
🎯
Benefits: Additional income source
Eco-friendly farming
Market linkage support
🌐👉',
  'https://krishi.maharashtra.gov.in',
  ARRAY['agriculture', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sub-Mission on Agricultural Mechanization (SMAM)',
  'agriculture',
  '📖 Subsidy on agricultural machinery
👥
Applicable: Farmers and FPOs
📄
Documents: Aadhaar
Land proof
🎯
Benefits: Modern equipment access
Reduced labor cost
Increased productivity
🌐👉',
  'https://agrimachinery.nic.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Paramparagat Krishi Vikas Yojana (PKVY)',
  'agriculture',
  '📖 Organic farming promotion scheme
👥
Applicable: Farmer groups/clusters
📄
Documents: Aadhaar
Land details
🎯
Benefits: Organic certification
Premium market prices
Reduced chemical use
🌐👉',
  'https://pgsindia-ncof.gov.in',
  ARRAY['agriculture', 'farmer'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Mission on Sustainable Agriculture (NMSA',
  'agriculture',
  '📖 Climate-resilient agriculture initiative
👥
Applicable: Farmers in climate-affected regions
📄
Documents: Aadhaar
Land records
🎯
Benefits: Water-use efficiency
Soil health management
Risk reduction
🌐👉',
  'https://nmsa.dac.gov.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Integrated Watershed Management Programme (IWMP)',
  'agriculture',
  '📖 Soil and water conservation program
👥
Applicable: Rural and semi-arid regions
📄
Documents: Aadhaar
Land details
🎯
Benefits: Groundwater recharge
Land productivity improvement
Drought mitigation
🌐👉',
  'https://dolr.gov.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Bamboo Mission',
  'agriculture',
  '📖 Bamboo sector development scheme
👥
Applicable: Farmers and entrepreneurs
📄
Documents: Aadhaar
Land proof
🎯
Benefits: Financial assistance
Skill development
Market support
🌐👉',
  'https://nbm.nic.in',
  ARRAY['agriculture'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Benefit & Social Development (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sanjay Gandhi Niradhar Anudan Yojana',
  'social-development',
  'Financial assistance for destitute persons',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Shravan Bal Seva Rajya Nivrutti Vetan Yojana',
  'social-development',
  'Pension scheme for senior citizens',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Indira Gandhi National Old Age Pension Scheme',
  'social-development',
  'Central pension scheme',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Indira Gandhi National Widow Pension Scheme',
  'social-development',
  'Pension for widows',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Indira Gandhi National Disability Pension Scheme',
  'social-development',
  'Pension for disabled persons',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Family Benefit Scheme',
  'social-development',
  'Aid on death of breadwinner',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Divyang Pension Scheme',
  'social-development',
  'Pension for disabled citizens',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mukhyamantri Vayoshri Yojana',
  'social-development',
  'Support for senior citizens',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Jan Dhan Yojana',
  'social-development',
  'Financial inclusion scheme',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atal Pension Yojana',
  'social-development',
  'Pension scheme for unorganized sector',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Jeevan Jyoti Bima Yojana',
  'social-development',
  'Life insurance scheme',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Suraksha Bima Yojana',
  'social-development',
  'Accident insurance',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sukanya Samriddhi Yojana',
  'social-development',
  'Savings scheme for girl child',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Beti Bachao Beti Padhao',
  'social-development',
  'Girl child welfare scheme',
  '',
  ARRAY['social-development', 'women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'One Stop Centre Scheme',
  'social-development',
  'Support for women facing violence',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ujjwala Yojana',
  'social-development',
  'Free LPG connection',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Social Assistance Programme',
  'social-development',
  'Social security scheme',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Annapurna Yojana',
  'social-development',
  'Food grains for elderly',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Garib Kalyan Anna Yojana',
  'social-development',
  'Free ration scheme',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Deendayal Antyodaya Yojana (DAY-NULM)',
  'social-development',
  'Urban livelihood mission',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra State Disability Welfare Scheme',
  'social-development',
  'Welfare for disabled',
  '',
  ARRAY['social-development', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Child Protection Scheme (ICPS)',
  'social-development',
  'Protection of children',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Creche Scheme',
  'social-development',
  'Daycare for children',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Integrated Child Development Services (ICDS)',
  'social-development',
  'Nutrition scheme',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM SVANidhi',
  'social-development',
  'Loan for street vendors',
  '',
  ARRAY['social-development'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Business & Self-Employed (23 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Prime Minister’s Employment Generation Programme (PMEGP)',
  'business',
  'Applicable for: Unemployed youth, entrepreneurs
Benefits: Subsidy: 15%–35% on project cost
Certificates Required:
Aadhaar Card
Project report
Educational qualification
Description:
Helps individuals start micro-enterprises in manufacturing/service sectors',
  'https://www.kviconline.gov.in',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Chief Minister Employment Generation Programme (CMEGP - Maharashtra)',
  'business',
  'Applicable for: Maharashtra youth (18–45 years)
Benefits: Subsidy up to ₹50 lakh project
Certificates Required:
Domicile certificate
Aadhaar
Description:
State-level scheme similar to PMEGP to promote self-employment',
  'https://maha-cmegp.gov.in',
  ARRAY['business', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mudra Loan Scheme (PMMY)',
  'business',
  'Applicable for: Small businesses, startups
Benefits: Loan up to ₹10 lakh (Shishu, Kishore, Tarun)
Certificates Required:
Aadhaar
Business plan
Description:
Financial support for non-corporate small businesses',
  'https://www.mudra.org.in',
  ARRAY['business', 'loan'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Stand-Up India Scheme',
  'business',
  'Applicable for: SC/ST & women entrepreneurs
Benefits: Loan ₹10 lakh – ₹1 crore
Certificates Required:
Caste certificate
Business proposal
Description:
Promotes entrepreneurship among underrepresented groups',
  'https://www.standupmitra.in',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Startup India Scheme',
  'business',
  'Applicable for: Startups
Benefits: Tax exemption, funding support
Certificates Required:
Startup registration
Description:
Encourages innovation and startups',
  'https://www.startupindia.gov.in',
  ARRAY['business', 'entrepreneur'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra State Innovation Society (MSInS)',
  'business',
  'Applicable for: Innovators, startups
Benefits: Funding & incubation support
Certificates Required:
Proposal submission
Description:
Supports innovative ideas in Maharashtra',
  'https://msins.in',
  ARRAY['business', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'District Industries Centre (DIC Scheme)',
  'business',
  'Applicable for: Small entrepreneurs
Benefits: Guidance + subsidies
Certificates Required:
Business registration
Description:
Provides assistance to set up small industries',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Udyam Registration (MSME)',
  'business',
  'Applicable for: Micro, Small, Medium Enterprises
Benefits: Easy loans, subsidies
Certificates Required:
Aadhaar
Description:
Official registration for MSMEs',
  'https://udyamregistration.gov.in',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Industrial Policy Scheme',
  'business',
  'Applicable for: Industrial businesses
Benefits: Tax incentives, subsidies
Certificates Required:
Business registration
Description:
Boosts industrial growth',
  '',
  ARRAY['business', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Self Employment Scheme for Minorities',
  'business',
  'Applicable for: Minority communities
Benefits: Loan + subsidy
Certificates Required:
Minority certificate
Description:
Promotes self-employment',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Small Industries Corporation (NSIC Scheme)',
  'business',
  'Applicable for: MSMEs
Benefits: Raw material assistance
Certificates Required:
MSME registration
Description:
Supports small industries',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Credit Guarantee Fund Scheme (CGTMSE)',
  'business',
  'Applicable for: MSMEs
Benefits: Collateral-free loans
Certificates Required:
Business documents
Description:
Reduces loan risk',
  '',
  ARRAY['business', 'loan'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Skill India Mission',
  'business',
  'Applicable for: Youth
Benefits: Free skill training
Certificates Required:
Aadhaar
Description:
Enhances employment skills',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Street Vendor’s AtmaNirbhar Nidhi (PM SVANidhi)',
  'business',
  'Applicable for: Street vendors
Benefits: Loan up to ₹50,000
Certificates Required:
Vendor ID
Description:
Supports small vendors',
  'https://pmsvanidhi.mohua.gov.in',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Women Entrepreneurship Scheme (Mahila Udyam Nidhi)',
  'business',
  'Applicable for: Women entrepreneurs
Benefits: Financial support
Certificates Required:
Aadhaar
Description:
Encourages women-owned businesses',
  '',
  ARRAY['business', 'women', 'entrepreneur'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Coir Udyami Yojana',
  'business',
  'Applicable for: Rural entrepreneurs
Benefits: Subsidy for coir units
Certificates Required:
Project report
Description:
Promotes coir industry',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Rural Livelihood Mission (NRLM)',
  'business',
  'Applicable for: Rural women SHGs
Benefits: Financial assistance
Certificates Required:
SHG membership
Description:
Promotes self-employment',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Kaushal Vikas Yojana (PMKVY)',
  'business',
  'Applicable for: Youth
Benefits: Skill certification
Certificates Required:
Aadhaar
Description:
Industry-based training',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Export Promotion Scheme (MSME)',
  'business',
  'Applicable for: Export businesses
Benefits: Financial assistance
Certificates Required:
Export license
Description:
Boosts exports',
  '',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Khadi & Village Industries Scheme',
  'business',
  'Applicable for: Rural entrepreneurs
Benefits: Subsidy + training
Certificates Required:
Aadhaar
Description:
Promotes village industries',
  '',
  ARRAY['business', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Digital MSME Scheme',
  'business',
  'Applicable for: MSMEs
Benefits: IT support subsidy
Certificates Required:
MSME registration
Description:
Encourages digital transformation',
  '',
  ARRAY['business', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Food Processing Scheme (PMFME)',
  'business',
  'Applicable for: Food entrepreneurs
Benefits: Subsidy up to 35%
Certificates Required:
FSSAI license
Description:
Promotes food businesses',
  'https://pmfme.mofpi.gov.in',
  ARRAY['business'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Startup Maharashtra Initiative',
  'business',
  'Applicable for: Startups
Benefits: Funding + mentorship
Certificates Required:
Startup registration
Description:
State-level startup support',
  '',
  ARRAY['business', 'entrepreneur', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Driving & Transport (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'FASTag Program',
  'transport',
  'Electronic toll collection system
Uses RFID technology
Reduces waiting time at toll plazas
Promotes cashless transactions',
  'https://fastag.ihmcl.com',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sarathi Parivahan (Driving License Services)',
  'transport',
  'Online platform for driving license services
Apply for new DL, renewal, duplicate DL
Book driving test appointments
Track application status',
  'https://sarathi.parivahan.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Vahan Parivahan (Vehicle Registration)',
  'transport',
  'Online vehicle registration services
RC issuance and transfer
Vehicle ownership details tracking
Integration with RTO offices',
  'https://vahan.parivahan.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Electric Vehicle Policy',
  'transport',
  'Promotes use of electric vehicles
Provides subsidies on EV purchase
Encourages charging infrastructure
Reduces pollution',
  'https://mahaevpolicy.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PM Gram Sadak Yojana (PMGSY)',
  'transport',
  'Development of rural roads
Connects villages to main roads
Improves transportation access
Boosts rural economy',
  'https://pmgsy.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mukhyamantri Gram Sadak Yojana',
  'transport',
  'State-level rural road development
Focus on remote village connectivity
Improves accessibility and transport',
  'https://maharashtra.gov.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'MSRTC Bus Pass Scheme',
  'transport',
  'Discounted bus passes for daily commuters
Special concessions for students and senior citizens
Makes public transport affordable',
  'https://msrtc.maharashtra.gov.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Public Transport Subsidy Scheme',
  'transport',
  'Reduced fares in government transport
Helps low-income groups
Encourages use of public transport',
  'https://msrtc.maharashtra.gov.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Smart Card Driving License',
  'transport',
  'Digital and secure driving license
Easy verification by authorities
Reduces fraud',
  'https://parivahan.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Permit Scheme',
  'transport',
  'Allows commercial vehicles to operate across India
Simplifies interstate transport
Reduces paperwork',
  'https://parivahan.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Vehicle Scrappage Policy',
  'transport',
  'Encourages scrapping of old vehicles
Provides incentives for new vehicles
Reduces pollution',
  'https://morth.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Green Tax Policy',
  'transport',
  'Tax on old and polluting vehicles
Encourages eco-friendly vehicles
Supports environmental protection',
  'https://morth.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'E-Challan System',
  'transport',
  'Digital traffic fine system
Transparent penalty tracking
Online payment facility',
  'https://echallan.parivahan.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Road Safety Awareness Program',
  'transport',
  'Promotes safe driving practices
Awareness campaigns for citizens
Reduces accidents',
  'https://morth.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Driving Training Schools Scheme',
  'transport',
  'Establishment of driver training centers
Skill development for drivers
Improves road safety',
  'https://morth.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Auto Rickshaw Permit Scheme',
  'transport',
  'Legal permits for auto drivers
Regulates transport services
Ensures passenger safety',
  'https://transport.maharashtra.gov.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Taxi Permit Scheme',
  'transport',
  'Permit system for taxi operators
Ensures regulated services
Legal operation of taxis',
  'https://transport.maharashtra.gov.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Highway Development Project (NHAI)',
  'transport',
  'Construction and maintenance of highways
Improves long-distance travel
Boosts logistics and economy',
  'https://nhai.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'EV Charging Infrastructure Scheme',
  'transport',
  'Installation of EV charging stations
Supports electric vehicle users
Promotes clean energy',
  'https://mahaevpolicy.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'DigiLocker Vehicle Documents',
  'transport',
  'Store RC and DL digitally
Paperless verification
Accepted by traffic police',
  'https://digilocker.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Inter-State Transport Scheme',
  'transport',
  'Regulates goods and passenger transport
Facilitates interstate travel
Ensures compliance',
  'https://parivahan.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Urban Mobility Scheme (Smart Cities Mission)',
  'transport',
  'Improves city transport systems
Promotes metro, buses, cycling
Reduces congestion',
  'https://smartcities.gov.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Fuel Efficiency Awareness Program',
  'transport',
  'Promotes fuel-saving techniques
Reduces fuel consumption
Saves cost for users',
  'https://petroleum.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Road Accident Victim Compensation Scheme',
  'transport',
  'Financial help to accident victims
Emergency medical support
Reduces financial burden',
  'https://morth.nic.in',
  ARRAY['transport'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Bus Transport Development Scheme',
  'transport',
  'Expansion of state bus services
Improves rural and urban connectivity
Affordable travel option',
  'https://msrtc.maharashtra.gov.in',
  ARRAY['transport', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Education & Learning (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Right to Education Act (RTE)',
  'education',
  'Free and compulsory education for children (6–14 years)
25% reservation for economically weaker sections in private schools
Ensures basic education rights',
  'https://rte25admission.maharashtra.gov.in',
  ARRAY['education', 'student', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sarva Shiksha Abhiyan (SSA)',
  'education',
  'Universal elementary education
Focus on enrollment and retention
Improves school infrastructure',
  'https://samagra.education.gov.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Samagra Shiksha Abhiyan',
  'education',
  'Covers school education from pre-primary to 12th
Focus on quality education
Includes digital and inclusive learning',
  'https://samagra.education.gov.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mid-Day Meal Scheme',
  'education',
  'Free meals to school students
Improves nutrition and attendance
Reduces dropout rates',
  'https://pmposhan.education.gov.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Post Matric Scholarship Scheme',
  'education',
  'Financial aid for higher education
For SC/ST/OBC students
Covers tuition and maintenance',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['education', 'student', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pre Matric Scholarship Scheme',
  'education',
  'Financial support for school students
Helps reduce dropout
Supports weaker sections',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['education', 'student', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rajarshi Shahu Maharaj Scholarship',
  'education',
  'Financial help for economically weaker students
Supports higher education
Direct benefit transfer',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['education', 'student', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Eklavya Model Residential Schools',
  'education',
  'Residential schools for tribal students
Free education, lodging, boarding
Focus on quality learning',
  'https://tribal.nic.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Means-cum-Merit Scholarship (NMMS)',
  'education',
  'Scholarship for meritorious students
Supports continuation of education
Reduces dropout after class 8',
  'https://scholarships.gov.in',
  ARRAY['education', 'student'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'INSPIRE Scholarship',
  'education',
  'Encourages students in science stream
Financial support for higher studies
Promotes research careers',
  'https://online-inspire.gov.in',
  ARRAY['education', 'student'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Beti Bachao Beti Padhao',
  'education',
  'Promotes education of girls
Improves gender ratio
Awareness campaigns',
  'https://wcd.nic.in',
  ARRAY['education', 'women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Savitribai Phule Scholarship Scheme',
  'education',
  'Financial aid for girls’ education
Reduces dropout rates
Encourages school attendance',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['education', 'student', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Free Bicycle Scheme',
  'education',
  'Provides bicycles to students
Helps rural students reach school
Improves attendance',
  'https://maharashtra.gov.in',
  ARRAY['education', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Digital India e-Learning Initiative',
  'education',
  'Online learning platforms
Access to digital content
Promotes e-education',
  'https://digitalindia.gov.in',
  ARRAY['education', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'SWAYAM Online Courses',
  'education',
  'Free online courses
Certification available
Covers school to university level',
  'https://swayam.gov.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Digital Library of India',
  'education',
  'Online library for students
Access to books and research papers
Free resources',
  'https://ndl.iitkgp.ac.in',
  ARRAY['education', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Skill India Mission',
  'education',
  'Skill-based training programs
Enhances employability
Industry-relevant courses',
  'https://skillindia.gov.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Kaushal Vikas Yojana (PMKVY)',
  'education',
  'Free skill training
Certification for employment
Industry-based training',
  'https://pmkvyofficial.org',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Udaan Scheme',
  'education',
  'Supports students in engineering entrance
Free coaching and resources
Focus on underprivileged students',
  'https://udaan.nta.ac.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Apprenticeship Promotion Scheme (NAPS)',
  'education',
  'On-the-job training
Industry exposure
Stipend support',
  'https://apprenticeshipindia.gov.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra State Open Schooling',
  'education',
  'Flexible education system
For dropouts and working students
Distance learning',
  'https://msos.ac.in',
  ARRAY['education', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Hostel Scheme for Students',
  'education',
  'Hostel facilities for students
Supports rural and tribal students
Reduces travel burden',
  'https://socialjustice.gov.in',
  ARRAY['education', 'student'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Scholarship for Minority Students',
  'education',
  'Financial support for minority students
Covers education expenses
Promotes inclusion',
  'https://scholarships.gov.in',
  ARRAY['education', 'student'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Talent Search Examination (NTSE)',
  'education',
  'Scholarship for talented students
National-level exam
Encourages academic excellence',
  'https://ncert.nic.in',
  ARRAY['education'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'AICTE Pragati Scholarship',
  'education',
  'Scholarship for girls in technical education
Financial assistance
Promotes STEM education',
  'https://www.aicte-pragati-saksham-gov.in',
  ARRAY['education', 'student'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Governance & Planning (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Digital India Mission',
  'governance',
  'Promotes digital governance and services
Online access to government services
Improves transparency and efficiency',
  'https://digitalindia.gov.in',
  ARRAY['governance', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Aadhaar Enabled Services',
  'governance',
  'Unique identity system for citizens
Used for DBT and authentication
Reduces fraud and duplication',
  'https://uidai.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Direct Benefit Transfer (DBT)',
  'governance',
  'Transfers subsidies directly to bank accounts
Eliminates middlemen
Ensures transparency',
  'https://dbtbharat.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'MahaDBT Portal',
  'governance',
  'Single portal for Maharashtra schemes
Online application and tracking
Scholarship and subsidy distribution',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['governance', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'RTI Act (Right to Information)',
  'governance',
  'Citizens can request government information
Promotes transparency
Reduces corruption',
  'https://rtionline.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'MyGov Platform',
  'governance',
  'Citizen engagement in governance
Participate in discussions and surveys
Contribute ideas for policy',
  'https://www.mygov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'e-District Maharashtra',
  'governance',
  'Online delivery of government certificates
Reduces need for physical visits
Faster service delivery',
  'https://aaplesarkar.mahaonline.gov.in',
  ARRAY['governance', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Aaple Sarkar Portal',
  'governance',
  'Access various government services online
Apply for certificates and licenses
Complaint redressal system',
  'https://aaplesarkar.mahaonline.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Smart Cities Mission',
  'governance',
  'Develop smart urban infrastructure
Improve urban living standards
Use technology for city management',
  'https://smartcities.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'AMRUT Mission',
  'governance',
  'Water supply and sewerage systems
Urban infrastructure development
Improves basic services',
  'https://amrut.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atal Innovation Mission',
  'governance',
  'Promotes innovation and entrepreneurship
Supports startups and incubators
Establishes Atal Tinkering Labs',
  'https://aim.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National e-Governance Plan (NeGP)',
  'governance',
  'Digitization of government services
Improves accessibility
Integrates various departments',
  'https://meity.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Public Grievance Redressal System (CPGRAMS)',
  'governance',
  'Online complaint system
Track grievance status
Ensures accountability',
  'https://pgportal.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Right to Public Services Act',
  'governance',
  'Time-bound delivery of services
Accountability of officials
Reduces delays',
  'https://maharashtra.gov.in',
  ARRAY['governance', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'GIS-Based Planning Scheme',
  'governance',
  'Uses geographic data for planning
Improves land use management
Supports infrastructure development',
  'https://dst.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Social Registry',
  'governance',
  'Centralized database of beneficiaries
Improves targeting of schemes
Reduces duplication',
  'https://niti.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'e-Panchayat Mission Mode Project',
  'governance',
  'Digitization of Panchayat services
Improves rural governance
Enhances transparency',
  'https://epanchayat.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'BharatNet Project',
  'governance',
  'High-speed internet in rural areas
Supports digital governance
Connects villages',
  'https://bharatnet.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Urban Livelihoods Mission (NULM)',
  'governance',
  'Skill training and employment
Support for urban poor
Self-employment assistance',
  'https://nulm.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'State Data Center Maharashtra',
  'governance',
  'Centralized data storage
Supports e-governance services
Ensures data security',
  'https://maharashtra.gov.in',
  ARRAY['governance', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Open Government Data Platform',
  'governance',
  'Public access to government data
Promotes transparency
Supports research and innovation',
  'https://data.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'e-Office Mission',
  'governance',
  'Paperless government offices
File tracking system
Improves efficiency',
  'https://eoffice.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Lokshahi Din Maharashtra',
  'governance',
  'Public grievance hearing day
Direct interaction with officials
Faster issue resolution',
  'https://maharashtra.gov.in',
  ARRAY['governance', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'PRAGATI Platform',
  'governance',
  'Reviews major government projects
Ensures timely completion
Uses digital tools',
  'https://pmindia.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'District Planning Committee Scheme',
  'governance',
  'Prepares district development plans
Integrates rural and urban planning
Ensures balanced development',
  'https://planningcommission.gov.in',
  ARRAY['governance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Housing & Local Services (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Awas Yojana (PMAY)',
  'housing',
  'Affordable housing for all
Subsidy on home loans (CLSS)
Separate components for urban & rural areas
Focus on EWS, LIG, MIG families',
  'https://pmaymis.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ramai Awas Yojana',
  'housing',
  'Housing scheme for SC/BPL families
Financial assistance for house construction
Improves living conditions',
  'https://maharashtra.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Shabari Awas Yojana',
  'housing',
  'Housing for tribal communities
Financial support for construction
Focus on remote areas',
  'https://maharashtra.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Indira Awas Yojana (now PMAY-G)',
  'housing',
  'Rural housing scheme
Financial aid for building houses
Targets poor households',
  'https://pmayg.nic.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Housing and Area Development Authority (MHADA) Lottery',
  'housing',
  'Affordable housing through lottery system
Houses for different income groups
Transparent allocation process',
  'https://www.mhada.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Slum Rehabilitation Authority (SRA) Scheme',
  'housing',
  'Redevelopment of slum areas
Free housing for eligible slum dwellers
Improves urban infrastructure',
  'https://sra.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Ujjwala Yojana',
  'housing',
  'Free LPG connections to poor households
Promotes clean cooking fuel
Reduces indoor pollution',
  'https://www.pmuy.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Swachh Bharat Mission (Urban & Rural)',
  'housing',
  'Construction of toilets
Cleanliness and waste management
Promotes hygiene',
  'https://swachhbharatmission.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Jal Jeevan Mission',
  'housing',
  'Tap water to every rural household
Safe drinking water supply
Improves health conditions',
  'https://jaljeevanmission.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'AMRUT Mission',
  'housing',
  'Water supply and sewerage systems
Urban infrastructure improvement
Green spaces development',
  'https://amrut.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Smart Cities Mission',
  'housing',
  'Development of smart infrastructure
Better urban services
Use of technology in governance',
  'https://smartcities.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Deendayal Antyodaya Yojana (DAY-NULM)',
  'housing',
  'Skill training for urban poor
Shelter for homeless
Self-employment support',
  'https://nulm.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Urban Housing Fund',
  'housing',
  'Funds housing projects
Supports affordable housing
Assists states in housing development',
  'https://mohua.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rajiv Gandhi Gramin Niwara Yojana',
  'housing',
  'Housing for rural poor
Financial support
Focus on basic living conditions',
  'https://maharashtra.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Garib Kalyan Anna Yojana',
  'housing',
  'Free food grains for poor families
Ensures food security
Supports low-income households',
  'https://dfpd.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Public Distribution System (PDS)',
  'housing',
  'Subsidized food grains
Available via ration cards
Supports essential needs',
  'https://nfsa.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Saubhagya Yojana',
  'housing',
  'Electricity connections to all households
Focus on rural areas
Improves quality of life',
  'https://saubhagya.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Integrated Housing & Slum Development Programme (IHSDP)',
  'housing',
  'Housing for urban poor
Slum improvement
Infrastructure development',
  'https://mohua.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atal Bhujal Yojana',
  'housing',
  'Groundwater management
Community participation
Sustainable water use',
  'https://ataljal.mowr.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Sewerage & Sanitation Scheme',
  'housing',
  'Improves drainage and sanitation
Urban cleanliness
Health benefits',
  'https://maharashtra.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Heritage City Development (HRIDAY)',
  'housing',
  'Development of heritage cities
Improves infrastructure
Boosts tourism',
  'https://mohua.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rainwater Harvesting Scheme',
  'housing',
  'Encourages water conservation
Reduces water scarcity
Promotes sustainable usage',
  'https://maharashtra.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Affordable Rental Housing Complexes (ARHC)',
  'housing',
  'Rental housing for migrants
Affordable accommodation
Urban housing support',
  'https://mohua.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Property Registration (IGR) Services',
  'housing',
  'Online property registration
Stamp duty payment
Transparent transactions',
  'https://igrmaharashtra.gov.in',
  ARRAY['housing', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Solid Waste Management Rules Implementation',
  'housing',
  'Proper waste collection and disposal
Promotes recycling
Cleaner cities',
  'https://swachhbharatmission.gov.in',
  ARRAY['housing'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Health & Wellness (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ayushman Bharat Pradhan Mantri Jan Arogya Yojana (PM-JAY)',
  'health',
  'Free health insurance up to ₹5 lakh per family
Covers hospitalization expenses
Targets poor and vulnerable families',
  'https://pmjay.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahatma Jyotiba Phule Jan Arogya Yojana (MJPJAY)',
  'health',
  'Free medical treatment in empanelled hospitals
Covers major surgeries and treatments
For low-income families in Maharashtra',
  'https://www.jeevandayee.gov.in',
  ARRAY['health', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Health Mission (NHM)',
  'health',
  'Strengthens public health systems
Focus on maternal and child health
Improves rural healthcare services',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Janani Suraksha Yojana (JSY)',
  'health',
  'Promotes institutional deliveries
Financial incentives for pregnant women
Reduces maternal and infant mortality',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Surakshit Matritva Abhiyan (PMSMA)',
  'health',
  'Free antenatal check-ups
Special care for high-risk pregnancies
Conducted on fixed days every month',
  'https://pmsma.nhp.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rashtriya Bal Swasthya Karyakram (RBSK)',
  'health',
  'Health screening for children
Early detection of diseases and disabilities
Free treatment support',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mission Indradhanush',
  'health',
  'Immunization for children and pregnant women
Covers life-threatening diseases
Improves vaccination coverage',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ayushman Bharat Health and Wellness Centres',
  'health',
  'Upgraded primary health centers
Free essential medicines and diagnostics
Focus on preventive care',
  'https://ab-hwc.nhp.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Mental Health Programme',
  'health',
  'Mental health services and awareness
Treatment and counseling support
Reduces stigma',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Bharatiya Janaushadhi Pariyojana',
  'health',
  'Provides low-cost generic medicines
Available through Jan Aushadhi Kendras
Reduces healthcare expenses',
  'https://janaushadhi.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National AIDS Control Programme',
  'health',
  'Prevention and treatment of HIV/AIDS
Awareness campaigns
Free testing and counseling',
  'https://naco.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Reproductive and Child Health Programme',
  'health',
  'Maternal and child healthcare services
Immunization and nutrition support
Improves survival rates',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Tuberculosis Elimination Programme (NTEP)',
  'health',
  'Free diagnosis and treatment for TB
Aims to eliminate TB in India
Nutritional support for patients',
  'https://tbcindia.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Programme for Prevention of Cancer, Diabetes, Cardiovascular Diseases and Stroke (NPCDCS)',
  'health',
  'Screening for major diseases
Early detection and treatment
Awareness campaigns',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri National Dialysis Programme',
  'health',
  'Free dialysis services
Available in district hospitals
Supports kidney patients',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ayushman CAPF Scheme',
  'health',
  'Health coverage for CAPF personnel
Cashless treatment
Covers families',
  'https://pmjay.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Integrated Child Development Services (ICDS)',
  'health',
  'Nutrition and health services for children and mothers
Anganwadi-based services
Improves child development',
  'https://icds-wcd.nic.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'POSHAN Abhiyaan',
  'health',
  'Improves nutritional outcomes
Focus on children and women
Reduces malnutrition',
  'https://poshanabhiyaan.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Deworming Day',
  'health',
  'Deworming for children
Prevents parasitic infections
Conducted nationwide',
  'https://nhm.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rashtriya Arogya Nidhi',
  'health',
  'Financial help for poor patients
Covers major diseases
Supports treatment costs',
  'https://mohfw.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Vector Borne Disease Control Programme',
  'health',
  'Control of malaria, dengue, etc.
Prevention measures
Awareness programs',
  'https://nvbdcp.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'e-Sanjeevani Telemedicine Service',
  'health',
  'Online doctor consultations
Accessible from home
Free telemedicine service',
  'https://esanjeevani.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Arogya Seva Scheme',
  'health',
  'State healthcare initiatives
Hospital services improvement
Accessible care',
  'https://maharashtra.gov.in',
  ARRAY['health', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Organ Transplant Programme',
  'health',
  'Promotes organ donation
Supports transplant services
Awareness campaigns',
  'https://notto.gov.in',
  ARRAY['health'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ayushman Bharat Digital Mission (ABDM)',
  'health',
  'Digital health records system
Health ID for citizens
Integrated healthcare services',
  'https://abdm.gov.in',
  ARRAY['health', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Jobs & Employment (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahatma Gandhi National Rural Employment Guarantee Act (MGNREGA)',
  'jobs',
  'Provides 100 days of wage employment in rural areas
Focus on unskilled manual work
Improves rural livelihood',
  'https://nrega.nic.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Deen Dayal Upadhyaya Grameen Kaushalya Yojana (DDU-GKY)',
  'jobs',
  'Skill training for rural youth
Placement-linked programs
Improves employability',
  'https://ddugky.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Kaushal Vikas Yojana (PMKVY)',
  'jobs',
  'Free skill training programs
Certification for jobs
Industry-relevant courses',
  'https://pmkvyofficial.org',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Career Service (NCS) Portal',
  'jobs',
  'Online job search platform
Career counseling services
Employer-employee connection',
  'https://www.ncs.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Skill India Mission',
  'jobs',
  'Enhances skills of youth
Industry-based training programs
Improves job readiness',
  'https://skillindia.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Apprenticeship Promotion Scheme (NAPS)',
  'jobs',
  'On-the-job training opportunities
Stipend support
Industry exposure',
  'https://apprenticeshipindia.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atmanirbhar Bharat Rozgar Yojana (ABRY)',
  'jobs',
  'Encourages job creation
Government subsidy on EPF contributions
Supports new employees',
  'https://labour.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Prime Minister’s Employment Generation Programme (PMEGP)',
  'jobs',
  'Financial support for starting businesses
Subsidy on loans
Promotes entrepreneurship',
  'https://www.kviconline.gov.in/pmegp',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Rozgar Hami Yojana',
  'jobs',
  'State-level employment guarantee scheme
Provides jobs in rural areas
Focus on infrastructure work',
  'https://maharashtra.gov.in',
  ARRAY['jobs', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Deen Dayal Antyodaya Yojana (DAY-NULM)',
  'jobs',
  'Employment for urban poor
Skill training and self-employment
Supports livelihoods',
  'https://nulm.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Garib Kalyan Rojgar Abhiyaan',
  'jobs',
  'Employment for migrant workers
Focus on rural infrastructure
Short-term job opportunities',
  'https://rural.nic.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Urban Livelihoods Mission (NULM)',
  'jobs',
  'Skill training and employment
Self-employment support
Urban poverty reduction',
  'https://nulm.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra Employment Exchange Services',
  'jobs',
  'Registration for job seekers
Job matching services
Career guidance',
  'https://rojgar.mahaswayam.gov.in',
  ARRAY['jobs', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahaswayam Portal',
  'jobs',
  'Integrated platform for jobs, skills, and entrepreneurship
Connects employers and job seekers
Online training programs',
  'https://mahaswayam.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pandit Deendayal Upadhyay Rozgar Yojana',
  'jobs',
  'Skill development and employment
Financial assistance
Focus on youth',
  'https://maharashtra.gov.in',
  ARRAY['jobs', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Rojgar Protsahan Yojana (PMRPY)',
  'jobs',
  'Incentives to employers for job creation
Government pays EPF contribution
Encourages formal employment',
  'https://labour.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Skill Development Corporation (NSDC) Programs',
  'jobs',
  'Training through private partners
Industry-relevant skills
Certification programs',
  'https://nsdcindia.org',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Apprenticeship Training Scheme',
  'jobs',
  'Practical training in industries
Earn while you learn
Skill enhancement',
  'https://apprenticeshipindia.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'State Skill Development Mission Maharashtra',
  'jobs',
  'Skill training programs in Maharashtra
Focus on employment
Industry partnerships',
  'https://maharashtra.gov.in',
  ARRAY['jobs', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rural Self Employment Training Institutes (RSETI)',
  'jobs',
  'Free training for self-employment
Bank-supported institutes
Entrepreneurship development',
  'https://rseti.org',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Garib Kalyan Rozgar Yojana',
  'jobs',
  'Employment for poor households
Focus on rural development
Infrastructure work',
  'https://rural.nic.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Digital India BPO Promotion Scheme',
  'jobs',
  'Promotes BPO jobs in smaller cities
Employment in IT sector
Boosts digital economy',
  'https://meity.gov.in',
  ARRAY['jobs', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Coir Vikas Yojana',
  'jobs',
  'Employment in coir industry
Skill development
Supports rural jobs',
  'https://coirboard.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Safai Karamcharis Finance & Development Corporation (NSKFDC) Scheme',
  'jobs',
  'Financial and skill support
Employment opportunities
Focus on sanitation workers',
  'https://nskfdc.nic.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Prime Minister Street Vendor’s AtmaNirbhar Nidhi (PM SVANidhi)',
  'jobs',
  'Loan support for street vendors
Encourages self-employment
Digital transactions benefits',
  'https://pmsvanidhi.mohua.gov.in',
  ARRAY['jobs'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Justice, Law & Grievances (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Right to Information Act (RTI)',
  'legal',
  'Citizens can request government information
Promotes transparency and accountability
Reduces corruption',
  'https://rtionline.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Centralized Public Grievance Redress and Monitoring System (CPGRAMS)',
  'legal',
  'Online complaint system against government departments
Track grievance status
Ensures accountability',
  'https://pgportal.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Aaple Sarkar Grievance Portal',
  'legal',
  'Lodge complaints for Maharashtra services
Online tracking of complaints
Faster resolution',
  'https://aaplesarkar.mahaonline.gov.in',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Lok Adalat',
  'legal',
  'Settlement of disputes outside courts
Fast and cost-effective resolution
No court fees',
  'https://nalsa.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Legal Services Authority (NALSA)',
  'legal',
  'Free legal aid for poor and vulnerable
Legal awareness programs
Access to justice',
  'https://nalsa.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra State Legal Services Authority (MSLSA)',
  'legal',
  'Provides free legal services in Maharashtra
Legal counseling and representation
Lok Adalat organization',
  'https://mslsa.org',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Consumer Protection Act & E-Daakhil Portal',
  'legal',
  'Protects consumer rights
File complaints online
Fast dispute resolution',
  'https://edaakhil.nic.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Consumer Helpline',
  'legal',
  'Assistance for consumer complaints
Guidance on legal rights
Toll-free support',
  'https://consumerhelpline.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Cyber Crime Reporting Portal',
  'legal',
  'Report cyber crimes online
Special focus on women and children
Digital evidence submission',
  'https://cybercrime.gov.in',
  ARRAY['legal', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Women Helpline Scheme (181)',
  'legal',
  '24×7 helpline for women in distress
Immediate assistance and support
Connects to police/legal services',
  'https://wcd.nic.in',
  ARRAY['legal', 'women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Police Mitra Initiative',
  'legal',
  'Strengthens police-public relations
Community participation
Improves law and order',
  'https://maharashtrapolice.gov.in',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Online FIR Registration System',
  'legal',
  'File FIR online for certain cases
Saves time and effort
Digital complaint tracking',
  'https://maharashtrapolice.gov.in',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Fast Track Courts Scheme',
  'legal',
  'Speedy trial of pending cases
Focus on serious crimes
Reduces case backlog',
  'https://doj.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'e-Courts Mission Mode Project',
  'legal',
  'Digitization of court processes
Online case status tracking
Improves judicial efficiency',
  'https://ecourts.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Lokshahi Din Maharashtra',
  'legal',
  'Monthly public grievance hearing
Direct interaction with officials
Quick issue resolution',
  'https://maharashtra.gov.in',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Human Rights Commission Complaint System',
  'legal',
  'File complaints for human rights violations
Investigation and action
Protects citizen rights',
  'https://nhrc.nic.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Anti-Corruption Bureau Maharashtra',
  'legal',
  'Report corruption cases
Investigation against public servants
Promotes clean governance',
  'https://acbmaharashtra.gov.in',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Public Distribution System Grievance Portal',
  'legal',
  'Lodge complaints related to ration services
Ensures fair distribution
Transparency in food supply',
  'https://nfsa.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Banking Ombudsman Scheme',
  'legal',
  'Resolve banking complaints
Free and quick resolution
RBI-managed system',
  'https://cms.rbi.org.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Insurance Ombudsman Scheme',
  'legal',
  'Handles insurance-related disputes
Free grievance redressal
Quick settlement',
  'https://cioins.co.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Labour Grievance Portal (Shram Suvidha)',
  'legal',
  'Online complaint system for workers
Tracks labour law compliance
Ensures worker rights',
  'https://shramsuvidha.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Commission for Women (NCW) Complaint Portal',
  'legal',
  'Complaint system for women issues
Legal support and intervention
Protection against harassment',
  'https://ncw.nic.in',
  ARRAY['legal', 'women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'SC/ST Protection Portal',
  'legal',
  'Report atrocities against SC/ST communities
Legal protection and support
Ensures justice',
  'https://socialjustice.gov.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Child Helpline 1098',
  'legal',
  'Emergency assistance for children
Rescue and protection services
24×7 helpline',
  'https://childlineindia.org.in',
  ARRAY['legal'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Right to Public Services Act Maharashtra',
  'legal',
  'Time-bound delivery of services
Penalty for delays
Improves accountability',
  'https://maharashtra.gov.in',
  ARRAY['legal', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Money & Taxes (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Goods and Services Tax (GST)',
  'finance',
  'Unified indirect tax system in India
Replaces multiple taxes (VAT, service tax, etc.)
Simplifies taxation and compliance',
  'https://www.gst.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Income Tax e-Filing System',
  'finance',
  'Online filing of income tax returns
Easy and paperless process
Track refunds and status',
  'https://www.incometax.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Jan Dhan Yojana (PMJDY)',
  'finance',
  'Zero-balance bank accounts
Access to banking services
Direct benefit transfers enabled',
  'https://pmjdy.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atal Pension Yojana (APY)',
  'finance',
  'Pension scheme for unorganized sector
Guaranteed monthly pension after retirement
Government-backed',
  'https://npscra.nsdl.co.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Pension System (NPS)',
  'finance',
  'Long-term retirement savings scheme
Tax benefits under income tax
Flexible investment options',
  'https://www.npscra.nsdl.co.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Jeevan Jyoti Bima Yojana (PMJJBY)',
  'finance',
  'Low-cost life insurance scheme
Coverage of ₹2 lakh
Auto-debit premium',
  'https://jansuraksha.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Suraksha Bima Yojana (PMSBY)',
  'finance',
  'Accidental insurance coverage
Premium as low as ₹12/year
Covers death and disability',
  'https://jansuraksha.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Senior Citizens Savings Scheme (SCSS)',
  'finance',
  'Savings scheme for senior citizens
High interest rates
Tax benefits',
  'https://www.indiapost.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Public Provident Fund (PPF)',
  'finance',
  'Long-term savings with tax benefits
15-year lock-in period
Safe government-backed scheme',
  'https://www.indiapost.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sukanya Samriddhi Yojana',
  'finance',
  'Savings scheme for girl child
High interest rate
Tax-free returns',
  'https://www.indiapost.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Kisan Credit Card (KCC)',
  'finance',
  'Credit facility for farmers
Low-interest loans
Flexible repayment',
  'https://pmkisan.gov.in',
  ARRAY['finance', 'farmer', 'loan'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mudra Yojana (PMMY)',
  'finance',
  'Loans for small businesses
Categories: Shishu, Kishor, Tarun
No collateral required',
  'https://www.mudra.org.in',
  ARRAY['finance', 'loan'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Stand Up India Scheme',
  'finance',
  'Loans for SC/ST and women entrepreneurs
Encourages business startups
Bank loan support',
  'https://www.standupmitra.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Credit Guarantee Fund Trust for Micro and Small Enterprises (CGTMSE)',
  'finance',
  'Collateral-free loans for MSMEs
Risk coverage for banks
Promotes small businesses',
  'https://cgtmse.in',
  ARRAY['finance', 'loan'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Vaya Vandana Yojana (PMVVY)',
  'finance',
  'Pension plan for senior citizens
Assured returns
Managed by LIC',
  'https://licindia.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'E-Way Bill System',
  'finance',
  'Electronic permit for goods transport
Required under GST
Ensures tax compliance',
  'https://ewaybillgst.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Faceless Assessment Scheme',
  'finance',
  'No physical interaction with tax officers
Transparent tax assessment
Reduces corruption',
  'https://www.incometax.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Direct Tax Vivad se Vishwas Scheme',
  'finance',
  'Resolves tax disputes
Waiver on penalties
Encourages quick settlement',
  'https://www.incometax.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Gold Monetization Scheme',
  'finance',
  'Earn interest on idle gold
Reduces gold imports
Safe storage',
  'https://www.rbi.org.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sovereign Gold Bond Scheme',
  'finance',
  'Alternative to physical gold
Interest + price appreciation
Government-backed security',
  'https://www.rbi.org.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Post Office Monthly Income Scheme (POMIS)',
  'finance',
  'Monthly income for investors
Safe investment
Government-backed',
  'https://www.indiapost.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Savings Certificate (NSC)',
  'finance',
  'Fixed-income investment
Tax-saving under Section 80C
Safe and secure',
  'https://www.indiapost.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahila Samman Savings Certificate',
  'finance',
  'Savings scheme for women
Fixed tenure and interest
Safe investment option',
  'https://www.indiapost.gov.in',
  ARRAY['finance', 'women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Tax Deducted at Source (TDS) System',
  'finance',
  'Tax deducted at income source
Ensures regular tax collection
Reduces tax evasion',
  'https://www.incometax.gov.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Unified Payments Interface (UPI)',
  'finance',
  'Instant money transfer system
Works via mobile apps
Promotes cashless economy',
  'https://www.npci.org.in',
  ARRAY['finance'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Science, IT & Communication (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Digital India Mission',
  'science-it',
  'Promotes digital infrastructure and services
E-governance and digital literacy
Improves online access to government services',
  'https://digitalindia.gov.in',
  ARRAY['science-it', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'BharatNet Project',
  'science-it',
  'High-speed internet connectivity in rural areas
Connects gram panchayats
Supports digital services',
  'https://bharatnet.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Startup India',
  'science-it',
  'Promotes innovation and startups
Funding and tax benefits
Supports tech-based businesses',
  'https://www.startupindia.gov.in',
  ARRAY['science-it', 'entrepreneur'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Atal Innovation Mission (AIM)',
  'science-it',
  'Encourages innovation culture
Establishes Atal Tinkering Labs
Supports startups and research',
  'https://aim.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Digital Communications Policy',
  'science-it',
  'Expands telecom infrastructure
Improves internet connectivity
Supports 5G and broadband',
  'https://dot.gov.in',
  ARRAY['science-it', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Common Service Centres (CSC) Scheme',
  'science-it',
  'Provides digital services in rural areas
Access to government and private services
Employment opportunities',
  'https://csc.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Gramin Digital Saksharta Abhiyan (PMGDISHA)',
  'science-it',
  'Digital literacy for rural citizens
Basic computer and internet training
Improves digital inclusion',
  'https://pmgdisha.in',
  ARRAY['science-it', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'SWAYAM Online Education Platform',
  'science-it',
  'Free online courses
Certification programs
Covers school to university education',
  'https://swayam.gov.in',
  ARRAY['science-it', 'student'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Knowledge Network (NKN)',
  'science-it',
  'High-speed network for research institutions
Connects universities and labs
Supports innovation',
  'https://nkn.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'MeitY Electronics Development Programme',
  'science-it',
  'Promotes electronics manufacturing
Supports research and innovation
Boosts IT hardware sector',
  'https://meity.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'IndiaAI Mission',
  'science-it',
  'Promotes Artificial Intelligence development
Supports AI startups and research
Builds AI ecosystem',
  'https://indiaai.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Cyber Surakshit Bharat Initiative',
  'science-it',
  'Strengthens cybersecurity awareness
Training for government officials
Protects digital infrastructure',
  'https://meity.gov.in',
  ARRAY['science-it', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Supercomputing Mission',
  'science-it',
  'Develops high-performance computing systems
Supports research and development
Enhances scientific capabilities',
  'https://nsm.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Biotechnology Industry Research Assistance Council (BIRAC) Scheme',
  'science-it',
  'Supports biotech startups
Funding and incubation
Promotes research',
  'https://birac.nic.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Mission on Interdisciplinary Cyber-Physical Systems (NM-ICPS)',
  'science-it',
  'Research in AI, robotics, IoT
Supports innovation hubs
Academic-industry collaboration',
  'https://dst.gov.in',
  ARRAY['science-it', 'digital'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'e-Governance Mission Mode Projects (MMPs)',
  'science-it',
  'Digitization of government services
Online citizen services
Improves transparency',
  'https://meity.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'DigiLocker',
  'science-it',
  'Store documents digitally
Access anytime
Accepted by government agencies',
  'https://digilocker.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'UMANG App',
  'science-it',
  'Single app for multiple government services
Access schemes and services
Mobile-based governance',
  'https://umang.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'GeM (Government e-Marketplace)',
  'science-it',
  'Online procurement platform
Transparent government buying
Opportunities for businesses',
  'https://gem.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Optical Fibre Network (NOFN)',
  'science-it',
  'Broadband connectivity in rural India
Supports digital communication
Backbone of BharatNet',
  'https://bharatnet.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Electronics Manufacturing Clusters (EMC) Scheme',
  'science-it',
  'Infrastructure for electronics manufacturing
Encourages investment
Boosts IT hardware production',
  'https://meity.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Software Technology Parks of India (STPI) Scheme',
  'science-it',
  'Supports IT/ITES companies
Export promotion
Infrastructure support',
  'https://stpi.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Broadband Mission',
  'science-it',
  'Expands broadband access
Improves internet speed and coverage
Supports digital economy',
  'https://dot.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Maharashtra IT/ITES Policy',
  'science-it',
  'Promotes IT industry in Maharashtra
Incentives for companies
Job creation in IT sector',
  'https://maharashtra.gov.in',
  ARRAY['science-it', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Satellite Communication Scheme (ISRO Initiatives)',
  'science-it',
  'Satellite-based communication services
Supports education, disaster management
Improves connectivity in remote areas',
  'https://www.isro.gov.in',
  ARRAY['science-it'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

-- ============================================
-- Category: Women Empowerment (25 schemes)
-- ============================================

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Beti Bachao Beti Padhao',
  'women',
  'Promotes survival and education of girl child
Improves child sex ratio
Awareness campaigns across India',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahila Shakti Kendra Scheme',
  'women',
  'Empowers rural women
Provides skill development and support
Community participation',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Pradhan Mantri Matru Vandana Yojana (PMMVY)',
  'women',
  'Financial assistance to pregnant women
Supports nutrition and rest
Direct benefit transfer',
  'https://pmmvy.wcd.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Ujjwala Scheme (for women safety)',
  'women',
  'Prevents trafficking of women
Rescue and rehabilitation services
Shelter and support',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Working Women Hostel Scheme',
  'women',
  'Safe accommodation for working women
Affordable housing
Daycare facilities',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'One Stop Centre Scheme',
  'women',
  'Support for women affected by violence
Legal, medical, and counseling services
Emergency assistance',
  'https://sakhi.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Women Helpline Scheme (181)',
  'women',
  '24×7 emergency support
Immediate assistance for women in distress
Links to police and legal help',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahila E-Haat',
  'women',
  'Online platform for women entrepreneurs
Sell products digitally
Market access support',
  'https://mahilaehaat-rmk.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'STEP (Support to Training and Employment Programme for Women)',
  'women',
  'Skill training for women
Employment support
Focus on rural women',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rashtriya Mahila Kosh (RMK)',
  'women',
  'Micro-credit for poor women
Promotes self-employment
Supports SHGs',
  'https://rmk.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahila Samman Savings Certificate',
  'women',
  'Savings scheme for women
Fixed interest returns
Safe investment',
  'https://www.indiapost.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Sukanya Samriddhi Yojana',
  'women',
  'Savings for girl child
High interest rates
Tax benefits',
  'https://www.indiapost.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Nirbhaya Fund',
  'women',
  'Funds projects for women safety
Supports surveillance and helplines
Improves public safety',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahila Police Volunteer Scheme',
  'women',
  'Community volunteers for women safety
Acts as link between police and citizens
Promotes awareness',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Indira Gandhi Matritva Sahyog Yojana',
  'women',
  'Financial support during pregnancy
Promotes health and nutrition
Predecessor of PMMVY',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Rajmata Jijau Girl Child Scheme',
  'women',
  'Promotes birth and education of girls
Financial incentives
Awareness programs',
  'https://maharashtra.gov.in',
  ARRAY['women', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Savitribai Phule Scholarship Scheme',
  'women',
  'Financial support for girls’ education
Reduces dropout rates
Encourages higher education',
  'https://mahadbt.maharashtra.gov.in',
  ARRAY['women', 'student', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mukhyamantri Majhi Ladki Bahin Yojana',
  'women',
  'Financial assistance to women
Monthly support for eligible women
Improves economic independence',
  'https://maharashtra.gov.in',
  ARRAY['women', 'maharashtra'],
  'Maharashtra',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Annapurna Scheme',
  'women',
  'Free food grains for elderly women
Ensures food security
Supports vulnerable groups',
  'https://socialjustice.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Stand Up India Scheme',
  'women',
  'Loans for women entrepreneurs
Supports business startups
Encourages financial independence',
  'https://www.standupmitra.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Mahila Udyam Nidhi Scheme',
  'women',
  'Loans for women entrepreneurs
Supports business startups
Encourages financial independence',
  'https://www.standupmitra.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'TREAD Scheme',
  'women',
  'Training and credit support
For women entrepreneurs
NGO-based support',
  'https://msme.gov.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'National Creche Scheme',
  'women',
  'Daycare facilities for children
Helps working mothers
Safe child environment',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Gender Budgeting Scheme',
  'women',
  'Allocates budget for women welfare
Promotes gender equality
Policy-level empowerment',
  'https://wcd.nic.in',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  'Self Help Group (SHG) Bank Linkage Programme',
  'women',
  'Promotes women self-help groups
Access to bank credit
Encourages savings and entrepreneurship',
  'https://nabard.org',
  ARRAY['women'],
  'Central',
  false
) ON CONFLICT (name) DO NOTHING;

