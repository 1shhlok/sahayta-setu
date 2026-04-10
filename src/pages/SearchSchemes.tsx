import { useState, useMemo } from 'react';
import { useSearchParams } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import SchemeCard from '@/components/SchemeCard';
import SchemeFilterDialog from '@/components/SchemeFilterDialog';
import { useSchemes } from '@/lib/schemes-data';
import { Input } from '@/components/ui/input';
import { Button } from '@/components/ui/button';
import { Search as SearchIcon } from 'lucide-react';

const SearchSchemes = () => {
  const { t } = useTranslation();
  const [searchParams] = useSearchParams();
  const { getStoredSchemes, isLoading } = useSchemes();
  const schemes = getStoredSchemes();

  const [query, setQuery] = useState(searchParams.get('q') || '');
  const [activeQuery, setActiveQuery] = useState(searchParams.get('q') || '');
  const [filters, setFilters] = useState({ category: '', state: '', beneficiary: '' });

  const results = useMemo(() => {
    if (!activeQuery && !filters.category && !filters.state && !filters.beneficiary) return [];
    return schemes.filter(s => {
      const q = activeQuery.toLowerCase();
      const matchQ = !activeQuery || s.name.toLowerCase().includes(q) || s.description.toLowerCase().includes(q) || s.tags.some(t => t.toLowerCase().includes(q));
      const matchCat = !filters.category || filters.category === 'all' || s.category === filters.category;
      const matchState = !filters.state || filters.state === 'all' || s.stateOrCentral.toLowerCase().includes(filters.state.toLowerCase());
      const matchBen = !filters.beneficiary || filters.beneficiary === 'All' || s.tags.some(tag => tag.toLowerCase().includes(filters.beneficiary.toLowerCase()));
      return matchQ && matchCat && matchState && matchBen;
    });
  }, [schemes, activeQuery, filters]);

  if (isLoading && schemes.length === 0) {
    return (
      <Layout>
        <div className="flex items-center justify-center min-h-[60vh]">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
        </div>
      </Layout>
    );
  }

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold mb-6">{t('nav.search')}</h1>
          <div className="flex gap-2">
            <Input className="bg-background/95 text-foreground h-12" placeholder={t('home.searchPlaceholder')} value={query}
              onChange={e => setQuery(e.target.value)} onKeyDown={e => e.key === 'Enter' && setActiveQuery(query)} />
            <Button size="lg" className="bg-secondary text-secondary-foreground shrink-0" onClick={() => setActiveQuery(query)}>
              <SearchIcon className="h-5 w-5" />
            </Button>
          </div>
        </div>
      </section>

      <section className="py-8">
        <div className="max-w-7xl mx-auto px-4">
          <div className="flex justify-between items-center mb-6">
            <p className="text-sm text-muted-foreground">{results.length} results {activeQuery && `for "${activeQuery}"`}</p>
            <SchemeFilterDialog onApply={setFilters} onClear={() => setFilters({ category: '', state: '', beneficiary: '' })} />
          </div>
          {results.length === 0 ? (
            <div className="text-center py-16 text-muted-foreground">
              <SearchIcon className="h-16 w-16 mx-auto mb-4 opacity-30" />
              <p>{activeQuery ? t('scheme.noResults') : 'Enter a search query to find schemes'}</p>
            </div>
          ) : (
            <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
              {results.map(s => <SchemeCard key={s.id} scheme={s} />)}
            </div>
          )}
        </div>
      </section>
    </Layout>
  );
};

export default SearchSchemes;
