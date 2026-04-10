import { useParams, Link } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { useSchemes, CATEGORIES } from '@/lib/schemes-data';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { ArrowLeft, ExternalLink, CheckCircle, FileText, ClipboardList, Building2, MapPin } from 'lucide-react';

const SchemeDetail = () => {
  const { id } = useParams();
  const { t } = useTranslation();
  const { getStoredSchemes, isLoading } = useSchemes();
  const scheme = getStoredSchemes().find(s => s.id === id);

  if (isLoading && !scheme) {
    return (
      <Layout>
        <div className="flex items-center justify-center min-h-[60vh]">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
        </div>
      </Layout>
    );
  }

  if (!scheme) return (
    <Layout>
      <div className="max-w-4xl mx-auto px-4 py-20 text-center">
        <p className="text-lg text-muted-foreground">Scheme not found</p>
        <Link to="/schemes"><Button className="mt-4">{t('common.back')}</Button></Link>
      </div>
    </Layout>
  );

  const cat = CATEGORIES.find(c => c.id === scheme.category);

  const sections = [
    { icon: <CheckCircle className="h-5 w-5 text-accent" />, title: t('scheme.eligibility'), content: scheme.eligibility },
    { icon: <FileText className="h-5 w-5 text-secondary" />, title: t('scheme.benefits'), content: scheme.benefits },
    { icon: <ClipboardList className="h-5 w-5 text-primary" />, title: t('scheme.documents'), content: scheme.documents },
    { icon: <ClipboardList className="h-5 w-5 text-accent" />, title: t('scheme.process'), content: scheme.applicationProcess },
  ];

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-12">
        <div className="max-w-4xl mx-auto px-4">
          <Link to="/schemes" className="inline-flex items-center gap-1 text-sm opacity-80 hover:opacity-100 mb-4">
            <ArrowLeft className="h-4 w-4" /> {t('common.back')}
          </Link>
          <h1 className="text-3xl md:text-4xl font-extrabold mb-3">{scheme.name}</h1>
          <div className="flex flex-wrap gap-2">
            <Badge className="bg-background/20 text-primary-foreground">{cat?.icon} {cat?.name}</Badge>
            <Badge className="bg-background/20 text-primary-foreground"><Building2 className="h-3 w-3 mr-1" /> {scheme.ministry}</Badge>
            <Badge className="bg-background/20 text-primary-foreground"><MapPin className="h-3 w-3 mr-1" /> {scheme.stateOrCentral}</Badge>
          </div>
        </div>
      </section>

      <section className="py-10">
        <div className="max-w-4xl mx-auto px-4 space-y-6">
          <Card>
            <CardHeader><CardTitle>Description</CardTitle></CardHeader>
            <CardContent><p className="text-muted-foreground leading-relaxed">{scheme.description}</p></CardContent>
          </Card>

          {sections.map((s, i) => (
            <Card key={i}>
              <CardHeader>
                <CardTitle className="flex items-center gap-2">{s.icon} {s.title}</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="text-muted-foreground whitespace-pre-line leading-relaxed">{s.content}</div>
              </CardContent>
            </Card>
          ))}

          {scheme.tags.length > 0 && (
            <div className="flex flex-wrap gap-2">
              {scheme.tags.map(tag => <Badge key={tag} variant="outline">{tag}</Badge>)}
            </div>
          )}

          <div className="flex gap-3 pt-4">
            <a href={scheme.officialLink} target="_blank" rel="noopener noreferrer">
              <Button size="lg" className="gap-2"><ExternalLink className="h-4 w-4" /> {t('scheme.website')}</Button>
            </a>
            <a href={`https://wa.me/919028351401?text=${encodeURIComponent(`I need help with: ${scheme.name}`)}`} target="_blank" rel="noopener noreferrer">
              <Button size="lg" variant="outline" className="gap-2">Need Help? WhatsApp Us</Button>
            </a>
          </div>
        </div>
      </section>
    </Layout>
  );
};

export default SchemeDetail;
