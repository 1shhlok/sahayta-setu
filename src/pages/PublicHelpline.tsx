import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Phone } from 'lucide-react';

interface HelplineEntry {
  name: string;
  number: string;
  description: string;
}

interface HelplineCategory {
  icon: string;
  title: string;
  entries: HelplineEntry[];
}

const helplineData: HelplineCategory[] = [
  {
    icon: '🚨',
    title: 'Emergency Services',
    entries: [
      { name: 'Police Control Room', number: '100', description: 'Immediate police assistance' },
      { name: 'Ambulance', number: '108', description: 'Emergency medical service' },
      { name: 'Fire Brigade', number: '101', description: 'Fire emergencies' },
      { name: 'National Emergency Number', number: '112', description: 'All-in-one emergency helpline' },
    ],
  },
  {
    icon: '👩',
    title: 'Women & Child Support',
    entries: [
      { name: 'Women Helpline', number: '1091', description: 'Women safety & harassment complaints' },
      { name: 'Women Distress Helpline', number: '181', description: 'Emergency support for women' },
      { name: 'Child Helpline', number: '1098', description: 'Support for children in distress' },
    ],
  },
  {
    icon: '🏥',
    title: 'Health Services',
    entries: [
      { name: 'Health Helpline (Maharashtra)', number: '104', description: 'Medical advice & health services' },
      { name: 'COVID/Health Emergency', number: '1075', description: 'Health emergency support' },
      { name: 'Mental Health Helpline (Kiran)', number: '1800-599-0019', description: 'Mental health support' },
    ],
  },
  {
    icon: '🚓',
    title: 'Law & Safety',
    entries: [
      { name: 'Traffic Police Helpline', number: '103', description: 'Traffic-related issues' },
      { name: 'Cyber Crime Helpline', number: '1930', description: 'Online fraud complaints' },
      { name: 'Crime Stopper', number: '1090', description: 'Anonymous crime reporting' },
    ],
  },
  {
    icon: '🌾',
    title: 'Agriculture & Rural',
    entries: [
      { name: 'Kisan Call Center', number: '1800-180-1551', description: 'Farming advice' },
      { name: 'Animal Husbandry Helpline', number: '1962', description: 'Veterinary support' },
    ],
  },
  {
    icon: '💼',
    title: 'Employment & Social Welfare',
    entries: [
      { name: 'Labour Helpline', number: '155214', description: 'Worker-related issues' },
      { name: 'Senior Citizen Helpline', number: '14567', description: 'Support for elderly' },
    ],
  },
  {
    icon: '🚗',
    title: 'Transport & Travel',
    entries: [
      { name: 'Railway Inquiry', number: '139', description: 'Train information' },
      { name: 'Road Transport Helpline', number: '1800-220-110', description: 'Transport services' },
    ],
  },
  {
    icon: '⚡',
    title: 'Utilities & Services',
    entries: [
      { name: 'Electricity Complaint (MSEDCL)', number: '1912', description: 'Power-related issues' },
      { name: 'Gas Leakage Emergency', number: '1906', description: 'LPG emergency' },
      { name: 'Water Supply Helpline', number: '1916', description: 'Water issues' },
    ],
  },
  {
    icon: '🌪️',
    title: 'Disaster Management',
    entries: [
      { name: 'Disaster Management', number: '1077', description: 'Natural disaster help' },
      { name: 'Flood Relief Helpline', number: '1070', description: 'Flood emergencies' },
    ],
  },
];

const PublicHelpline = () => {
  return (
    <Layout>
      {/* Hero */}
      <section className="bg-gradient-to-br from-primary via-primary to-accent text-primary-foreground py-16">
        <div className="max-w-7xl mx-auto px-4 text-center">
          <h1 className="text-4xl md:text-5xl font-extrabold mb-4">📞 Public Helpline Services</h1>
          <p className="text-lg md:text-xl opacity-90 max-w-3xl mx-auto">
            Maharashtra Helpline Directory — Quick access to all important government helpline numbers
          </p>
        </div>
      </section>

      {/* Helpline Cards */}
      <section className="py-12 bg-background">
        <div className="max-w-7xl mx-auto px-4 space-y-10">
          {helplineData.map((category, idx) => (
            <div key={idx}>
              <h2 className="text-2xl font-bold text-foreground mb-4 flex items-center gap-2">
                <span className="text-3xl">{category.icon}</span> {category.title}
              </h2>
              <div className="grid sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4">
                {category.entries.map((entry, i) => (
                  <Card key={i} className="hover:shadow-lg hover:border-primary/50 transition-all">
                    <CardContent className="pt-5 pb-4">
                      <h3 className="font-semibold text-foreground mb-1">{entry.name}</h3>
                      <a
                        href={`tel:${entry.number}`}
                        className="inline-flex items-center gap-1.5 text-lg font-bold text-primary hover:underline mb-1"
                      >
                        <Phone className="h-4 w-4" />
                        {entry.number}
                      </a>
                      <p className="text-sm text-muted-foreground">{entry.description}</p>
                    </CardContent>
                  </Card>
                ))}
              </div>
            </div>
          ))}
        </div>
      </section>
    </Layout>
  );
};

export default PublicHelpline;
