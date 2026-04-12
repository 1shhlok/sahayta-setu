const XLSX = require('xlsx');
const fs = require('fs');
const wb = XLSX.readFile('sharvariwasnik.xlsx');
const ws = wb.Sheets[wb.SheetNames[0]];
const rows = XLSX.utils.sheet_to_json(ws, { header: 1, defval: '' });

// Category name -> id mapping
const CAT_MAP = {
  'AGRICULTURE, RURAL & ENVIRONMENT': 'agriculture',
  'benifit and social development': 'social-development',
  'Business & Self-employed': 'business',
  'Driving and Transport': 'transport',
  'Education And Learning': 'education',
  'Governanace and planning': 'governance',
  'Houseing & Local Services': 'housing',
  'Health And Wellness': 'health',
  'Jobs': 'jobs',
  'Justice, Law & Grievance Redressal schemes': 'legal',
  'Money And Taxes': 'finance',
  'Science, IT & Communication': 'science-it',
  'Women Empowerment': 'women',
};

// Category display names (cleaned up)
const CAT_DISPLAY = {
  'agriculture': 'Agriculture, Rural & Environment',
  'social-development': 'Benefit & Social Development',
  'business': 'Business & Self-Employed',
  'transport': 'Driving & Transport',
  'education': 'Education & Learning',
  'governance': 'Governance & Planning',
  'housing': 'Housing & Local Services',
  'health': 'Health & Wellness',
  'jobs': 'Jobs & Employment',
  'legal': 'Justice, Law & Grievances',
  'finance': 'Money & Taxes',
  'science-it': 'Science, IT & Communication',
  'women': 'Women Empowerment',
};

const categories = [];
let currentCategory = null;
let currentCatId = null;
let schemes = [];

for (let i = 0; i < rows.length; i++) {
  const row = rows[i];
  const cellA = String(row[0] || '').trim();
  const cellB = String(row[1] || '').trim();
  
  const nextRow = rows[i + 1];
  const nextA = nextRow ? String(nextRow[0] || '').trim() : '';
  
  if (cellA && !cellA.match(/^\d+$/) && (nextA === 'Sr.No' || nextA === 'SrNo' || nextA === 'Sr.no')) {
    if (currentCategory) {
      categories.push({ name: currentCategory, id: currentCatId, schemes: schemes });
    }
    currentCategory = cellA;
    currentCatId = CAT_MAP[cellA] || cellA.toLowerCase().replace(/[^a-z0-9]+/g, '-');
    schemes = [];
    continue;
  }
  
  if (cellA.match(/^\d+$/) && cellB && currentCategory) {
    const desc = String(row[2] || '').trim();
    // Extract link
    const linkMatch = desc.match(/https?:\/\/[^\s"\\]+/);
    // Clean description - remove link lines and special chars
    let cleanDesc = desc
      .replace(/\n?\s*\??\s*Official Website:\s*/gi, '')
      .replace(/\n?\s*\??\s*Website:\s*/gi, '')
      .replace(/\n?\s*Link:\s*/gi, '')
      .replace(/https?:\/\/[^\s"\\]+/g, '')
      .replace(/\?\?/g, '')
      .replace(/\n?\s*Applicable:\s*/gi, '\nApplicable: ')
      .replace(/\n?\s*Documents:\s*/gi, '\nDocuments: ')
      .replace(/\n?\s*Benefits:\s*/gi, '\nBenefits: ')
      .trim();
    
    // Generate tags from category and name
    const tags = [currentCatId];
    const nameLower = cellB.toLowerCase();
    if (nameLower.includes('women') || nameLower.includes('mahila') || nameLower.includes('beti') || nameLower.includes('ladki')) tags.push('women');
    if (nameLower.includes('farmer') || nameLower.includes('krishi') || nameLower.includes('kisan')) tags.push('farmer');
    if (nameLower.includes('student') || nameLower.includes('scholarship') || nameLower.includes('education')) tags.push('student');
    if (nameLower.includes('health') || nameLower.includes('ayush') || nameLower.includes('hospital')) tags.push('health');
    if (nameLower.includes('loan') || nameLower.includes('mudra') || nameLower.includes('credit')) tags.push('loan');
    if (nameLower.includes('digital') || nameLower.includes('cyber') || nameLower.includes('internet')) tags.push('digital');
    if (nameLower.includes('startup') || nameLower.includes('business') || nameLower.includes('entrepreneur')) tags.push('entrepreneur');
    if (nameLower.includes('maharashtra') || desc.toLowerCase().includes('maharashtra')) tags.push('maharashtra');
    
    schemes.push({
      name: cellB,
      category: currentCatId,
      description: cleanDesc,
      link: linkMatch ? linkMatch[0] : '',
      tags: [...new Set(tags)],
      stateOrCentral: (desc.toLowerCase().includes('maharashtra') || cellB.toLowerCase().includes('maharashtra')) ? 'Maharashtra' : 'Central'
    });
  }
}
if (currentCategory) {
  categories.push({ name: currentCategory, id: currentCatId, schemes: schemes });
}

// Generate SQL
let sql = `-- Auto-generated from sharvariwasnik.xlsx on ${new Date().toISOString().split('T')[0]}
-- Seeds all ${categories.reduce((sum, c) => sum + c.schemes.length, 0)} schemes from the xlsx into Supabase

`;

categories.forEach(cat => {
  sql += `-- ============================================\n`;
  sql += `-- Category: ${CAT_DISPLAY[cat.id] || cat.name} (${cat.schemes.length} schemes)\n`;
  sql += `-- ============================================\n\n`;
  
  cat.schemes.forEach(s => {
    const esc = (str) => str.replace(/'/g, "''");
    const tagsArr = s.tags.map(t => `'${esc(t)}'`).join(', ');
    
    sql += `INSERT INTO public.schemes (name, category, description, official_link, tags, state_or_central, featured)
VALUES (
  '${esc(s.name)}',
  '${esc(s.category)}',
  '${esc(s.description)}',
  '${esc(s.link)}',
  ARRAY[${tagsArr}],
  '${esc(s.stateOrCentral)}',
  false
) ON CONFLICT (name) DO NOTHING;\n\n`;
  });
});

fs.writeFileSync('supabase/migrations/20260412100000_seed_xlsx_schemes.sql', sql, 'utf8');
console.log(`Generated SQL migration with ${categories.reduce((sum, c) => sum + c.schemes.length, 0)} schemes across ${categories.length} categories.`);
console.log('File: supabase/migrations/20260412100000_seed_xlsx_schemes.sql');
