import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { Card, CardContent } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { Target, BookOpen, Users } from 'lucide-react';

const About = () => {
  const { t } = useTranslation();

  return (
    <Layout>
      {/* Hero */}
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-20">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <h1 className="text-4xl md:text-5xl font-extrabold mb-6">{t('about.title')}</h1>
        </div>
      </section>

      <section className="py-16">
        <div className="max-w-4xl mx-auto px-4">
          <p className="text-lg text-muted-foreground leading-relaxed mb-10 text-center">{t('about.description')}</p>
          
          <a href="https://docs.google.com/forms/d/e/1FAIpQLSf__bMeOXok04OxKWRCUR2_bPACv1exHs5wxHaAFeOvmL5x0w/viewform" target="_blank" rel="noopener noreferrer" className="block text-center mb-16">
            <Button size="lg" className="bg-foreground text-background hover:bg-foreground/90">{t('about.joinCause')}</Button>
          </a>

          <h2 className="text-3xl font-bold text-center mb-8">{t('about.mission')}</h2>
          <div className="grid md:grid-cols-3 gap-6">
            {[
              { icon: <Target className="h-10 w-10" />, title: t('about.m1') },
              { icon: <BookOpen className="h-10 w-10" />, title: t('about.m2') },
              { icon: <Users className="h-10 w-10" />, title: t('about.m3') },
            ].map((m, i) => (
              <Card key={i} className="text-center hover:shadow-lg transition-shadow">
                <CardContent className="pt-8 pb-6">
                  <div className="text-primary mx-auto mb-4">{m.icon}</div>
                  <h3 className="font-bold text-lg">{m.title}</h3>
                </CardContent>
              </Card>
            ))}
          </div>
        </div>
      </section>
    </Layout>
  );
};

export default About;
