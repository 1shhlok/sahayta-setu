import Layout from '@/components/Layout';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Search, Filter, FileText, Phone } from 'lucide-react';

const HelpCenter = () => (
  <Layout>
    <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
      <div className="max-w-4xl mx-auto px-4 text-center">
        <h1 className="text-4xl font-extrabold">Help Center</h1>
        <p className="mt-2 opacity-90">Get help navigating and using Sahayta Setu</p>
      </div>
    </section>
    <section className="py-16">
      <div className="max-w-4xl mx-auto px-4 grid md:grid-cols-2 gap-6">
        {[
          { icon: <Search className="h-8 w-8" />, title: 'How to Search', desc: 'Use the search bar on the homepage or search page. Enter keywords like scheme name, category, or state.' },
          { icon: <Filter className="h-8 w-8" />, title: 'Using Filters', desc: 'Click the filter button to open the filter dialog. Select category, state, and beneficiary type to narrow results.' },
          { icon: <FileText className="h-8 w-8" />, title: 'Reading Scheme Details', desc: 'Click "View Details" on any scheme card to see full information including eligibility, documents, and application process.' },
          { icon: <Phone className="h-8 w-8" />, title: 'Getting Support', desc: 'Contact us via WhatsApp at 9028351401 for any assistance. We\'re available Mon-Sat, 10am-6pm.' },
        ].map((h, i) => (
          <Card key={i}>
            <CardHeader><CardTitle className="flex items-center gap-2"><span className="text-primary">{h.icon}</span>{h.title}</CardTitle></CardHeader>
            <CardContent><p className="text-muted-foreground">{h.desc}</p></CardContent>
          </Card>
        ))}
      </div>
    </section>
  </Layout>
);

export default HelpCenter;
