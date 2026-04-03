import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { Card, CardContent } from '@/components/ui/card';
import { ClipboardList, Search, MousePointerClick } from 'lucide-react';

const HowItWorks = () => {
  const { t } = useTranslation();

  const steps = [
    { icon: <ClipboardList className="h-16 w-16" />, step: '01', title: t('home.step1'), desc: t('home.step1Desc') },
    { icon: <Search className="h-16 w-16" />, step: '02', title: t('home.step2'), desc: t('home.step2Desc') },
    { icon: <MousePointerClick className="h-16 w-16" />, step: '03', title: t('home.step3'), desc: t('home.step3Desc') },
  ];

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
        <div className="max-w-7xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold">{t('home.howTitle')}</h1>
        </div>
      </section>

      <section className="py-16">
        <div className="max-w-4xl mx-auto px-4 space-y-8">
          {steps.map((s, i) => (
            <Card key={i} className="overflow-hidden">
              <CardContent className="flex flex-col md:flex-row items-center gap-6 p-8">
                <div className="text-primary shrink-0 text-center">
                  <div className="text-5xl font-black text-primary/20 mb-2">{s.step}</div>
                  {s.icon}
                </div>
                <div>
                  <h3 className="text-2xl font-bold mb-2">{s.title}</h3>
                  <p className="text-muted-foreground">{s.desc}</p>
                </div>
              </CardContent>
            </Card>
          ))}
        </div>
      </section>
    </Layout>
  );
};

export default HowItWorks;
