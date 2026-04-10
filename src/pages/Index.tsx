import { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Card, CardContent } from '@/components/ui/card';
import { CATEGORIES, useSchemes } from '@/lib/schemes-data';
import SchemeCard from '@/components/SchemeCard';
import Layout from '@/components/Layout';
import { Search, ClipboardList, MousePointerClick, ArrowRight, Users, BookOpen, MapPin, LayoutGrid, Phone } from 'lucide-react';

const Index = () => {
  const { t } = useTranslation();
  const { getStoredSchemes, isLoading } = useSchemes();
  const [searchQuery, setSearchQuery] = useState('');
  const navigate = useNavigate();
  const schemes = getStoredSchemes();
  const featured = schemes.filter(s => s.featured).slice(0, 4);

  const handleSearch = () => {
    if (searchQuery.trim()) navigate(`/search?q=${encodeURIComponent(searchQuery)}`);
  };

  const stats = [
    { icon: <BookOpen className="h-8 w-8" />, value: '10,000+', label: t('home.stats.schemes') },
    { icon: <LayoutGrid className="h-8 w-8" />, value: '16', label: t('home.stats.categories') },
    { icon: <Users className="h-8 w-8" />, value: '50,000+', label: t('home.stats.users') },
    { icon: <MapPin className="h-8 w-8" />, value: '36', label: t('home.stats.states') },
  ];

  return (
    <Layout>
      {/* Hero */}
      <section className="relative bg-gradient-to-br from-primary via-primary to-accent text-primary-foreground overflow-hidden">
        <div className="absolute inset-0 opacity-10" style={{ backgroundImage: 'url("data:image/svg+xml,%3Csvg width=\'60\' height=\'60\' viewBox=\'0 0 60 60\' xmlns=\'http://www.w3.org/2000/svg\'%3E%3Cg fill=\'none\' fill-rule=\'evenodd\'%3E%3Cg fill=\'%23ffffff\' fill-opacity=\'0.4\'%3E%3Cpath d=\'M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z\'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E")' }} />
        <div className="max-w-7xl mx-auto px-4 py-20 md:py-28 text-center relative">
          <h1 className="text-4xl md:text-5xl lg:text-6xl font-extrabold mb-4 leading-tight">{t('home.tagline')}</h1>
          <p className="text-lg md:text-xl opacity-90 max-w-3xl mx-auto mb-10">{t('home.subtitle')}</p>
          <div className="max-w-2xl mx-auto flex gap-2">
            <Input
              placeholder={t('home.searchPlaceholder')}
              className="bg-background/95 text-foreground h-12 text-base"
              value={searchQuery}
              onChange={e => setSearchQuery(e.target.value)}
              onKeyDown={e => e.key === 'Enter' && handleSearch()}
            />
            <Button size="lg" className="bg-secondary text-secondary-foreground hover:bg-secondary/90 gap-2 shrink-0" onClick={handleSearch}>
              <Search className="h-5 w-5" /> {t('home.searchBtn')}
            </Button>
          </div>
        </div>
      </section>

      {/* Stats */}
      <section className="py-12 bg-muted">
        <div className="max-w-7xl mx-auto px-4 grid grid-cols-2 md:grid-cols-4 gap-6">
          {stats.map((s, i) => (
            <Card key={i} className="text-center border-none shadow-md">
              <CardContent className="pt-6">
                <div className="text-primary mx-auto mb-2">{s.icon}</div>
                <div className="text-3xl font-bold text-foreground">{s.value}</div>
                <div className="text-sm text-muted-foreground">{s.label}</div>
              </CardContent>
            </Card>
          ))}
        </div>
      </section>

      {/* Categories */}
      <section className="py-16">
        <div className="max-w-7xl mx-auto px-4">
          <h2 className="text-3xl font-bold text-center mb-10">{t('home.categories')}</h2>
          <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-4">
            {CATEGORIES.map(c => (
              <Link key={c.id} to={`/schemes?category=${c.id}`}>
                <Card className="text-center hover:shadow-lg hover:border-primary/50 transition-all cursor-pointer group">
                  <CardContent className="pt-6 pb-4">
                    <div className="text-4xl mb-2 group-hover:scale-110 transition-transform">{c.icon}</div>
                    <p className="text-xs font-medium text-foreground leading-tight">{c.name}</p>
                  </CardContent>
                </Card>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* How It Works */}
      <section className="py-16 bg-muted">
        <div className="max-w-7xl mx-auto px-4">
          <h2 className="text-3xl font-bold text-center mb-10">{t('home.howTitle')}</h2>
          <div className="grid md:grid-cols-3 gap-8">
            {[
              { icon: <ClipboardList className="h-12 w-12" />, title: t('home.step1'), desc: t('home.step1Desc'), step: '01' },
              { icon: <Search className="h-12 w-12" />, title: t('home.step2'), desc: t('home.step2Desc'), step: '02' },
              { icon: <MousePointerClick className="h-12 w-12" />, title: t('home.step3'), desc: t('home.step3Desc'), step: '03' },
            ].map((s, i) => (
              <Card key={i} className="text-center relative overflow-hidden">
                <div className="absolute top-3 left-3 text-6xl font-black text-primary/10">{s.step}</div>
                <CardContent className="pt-10 pb-6 relative">
                  <div className="text-primary mx-auto mb-4">{s.icon}</div>
                  <h3 className="text-lg font-bold mb-2">{s.title}</h3>
                  <p className="text-sm text-muted-foreground">{s.desc}</p>
                </CardContent>
              </Card>
            ))}
          </div>
        </div>
      </section>

      {/* Public Helpline CTA */}
      <section className="py-12 bg-accent/10">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <Phone className="h-12 w-12 text-accent mx-auto mb-4" />
          <h2 className="text-3xl font-bold mb-3 text-foreground">📞 Public Helpline Services</h2>
          <p className="text-muted-foreground mb-6">Access all important Maharashtra government helpline numbers — emergency, health, women safety, and more.</p>
          <Link to="/public-helpline">
            <Button size="lg" className="gap-2">View Helpline Directory <ArrowRight className="h-4 w-4" /></Button>
          </Link>
        </div>
      </section>

      {/* Featured */}
      <section className="py-16">
        <div className="max-w-7xl mx-auto px-4">
          <div className="flex justify-between items-center mb-8">
            <h2 className="text-3xl font-bold">{t('home.featured')}</h2>
            <Link to="/schemes"><Button variant="outline" className="gap-1">{t('common.viewAll')} <ArrowRight className="h-4 w-4" /></Button></Link>
          </div>
          <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-6">
            {featured.map(s => <SchemeCard key={s.id} scheme={s} />)}
          </div>
        </div>
      </section>

      {/* About Mission */}
      <section className="py-16 bg-primary text-primary-foreground">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <h2 className="text-3xl font-bold mb-6">{t('home.aboutMission')}</h2>
          <p className="text-lg opacity-90 mb-8">{t('home.aboutDesc')}</p>
          <div className="flex flex-wrap justify-center gap-4">
            <Link to="/about"><Button variant="secondary" size="lg">{t('common.learnMore')}</Button></Link>
            <a href="https://docs.google.com/forms/d/e/1FAIpQLSf__bMeOXok04OxKWRCUR2_bPACv1exHs5wxHaAFeOvmL5x0w/viewform" target="_blank" rel="noopener noreferrer">
              <Button variant="outline" size="lg" className="border-primary-foreground text-primary-foreground hover:bg-primary-foreground hover:text-primary">
                {t('contact.joinVolunteer')}
              </Button>
            </a>
          </div>
        </div>
      </section>
    </Layout>
  );
};

export default Index;
