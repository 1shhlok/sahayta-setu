import { Link } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { Card, CardContent } from '@/components/ui/card';
import { CATEGORIES } from '@/lib/schemes-data';

const Categories = () => {
  const { t } = useTranslation();

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
        <div className="max-w-7xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold mb-4">{t('nav.categories')}</h1>
          <p className="opacity-90">Browse government schemes organized by category</p>
        </div>
      </section>

      <section className="py-16">
        <div className="max-w-7xl mx-auto px-4 grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-6">
          {CATEGORIES.map(c => (
            <Link key={c.id} to={`/schemes?category=${c.id}`}>
              <Card className="text-center hover:shadow-xl hover:border-primary/50 transition-all cursor-pointer group h-full">
                <CardContent className="pt-8 pb-6">
                  <div className="text-5xl mb-3 group-hover:scale-110 transition-transform">{c.icon}</div>
                  <h3 className="font-semibold text-foreground">{c.name}</h3>
                </CardContent>
              </Card>
            </Link>
          ))}
        </div>
      </section>
    </Layout>
  );
};

export default Categories;
