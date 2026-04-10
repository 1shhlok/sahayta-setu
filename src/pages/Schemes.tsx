import { useState, useMemo } from 'react';
import { useSearchParams } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import SchemeCard from '@/components/SchemeCard';
import SchemeFilterDialog from '@/components/SchemeFilterDialog';
import { useSchemes } from '@/lib/schemes-data';
import { Input } from '@/components/ui/input';
import { Search } from 'lucide-react';

const ITEMS_PER_PAGE = 12;

const Schemes = () => {
  const { t } = useTranslation();
  const [searchParams] = useSearchParams();
  const { getStoredSchemes, isLoading } = useSchemes();
  const schemes = getStoredSchemes();
  const initialCat = searchParams.get('category') || '';
  const [search, setSearch] = useState('');
  const [filters, setFilters] = useState({ category: initialCat, state: '', beneficiary: '' });
  const [page, setPage] = useState(1);

  const filtered = useMemo(() => {
    return schemes.filter(s => {
      const matchSearch = !search || s.name.toLowerCase().includes(search.toLowerCase()) || s.description.toLowerCase().includes(search.toLowerCase());
      const matchCat = !filters.category || filters.category === 'all' || s.category === filters.category;
      const matchState = !filters.state || filters.state === 'all' || s.stateOrCentral.toLowerCase().includes(filters.state.toLowerCase());
      const matchBen = !filters.beneficiary || filters.beneficiary === 'All' || s.tags.some(tag => tag.toLowerCase().includes(filters.beneficiary.toLowerCase()));
      return matchSearch && matchCat && matchState && matchBen;
    });
  }, [schemes, search, filters]);

  const paged = filtered.slice(0, page * ITEMS_PER_PAGE);
  const hasMore = paged.length < filtered.length;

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
        <div className="max-w-7xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold mb-4">{t('scheme.allSchemes')}</h1>
          <p className="opacity-90">Browse and discover government welfare schemes across India</p>
        </div>
      </section>

      <section className="py-8">
        <div className="max-w-7xl mx-auto px-4">
          <div className="flex flex-col sm:flex-row gap-3 mb-8">
            <div className="relative flex-1">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
              <Input placeholder={t('home.searchPlaceholder')} className="pl-10" value={search} onChange={e => { setSearch(e.target.value); setPage(1); }} />
            </div>
            <SchemeFilterDialog onApply={f => { setFilters(f); setPage(1); }} onClear={() => { setFilters({ category: '', state: '', beneficiary: '' }); setPage(1); }} />
          </div>

          <p className="text-sm text-muted-foreground mb-4">{filtered.length} schemes found</p>

          {filtered.length === 0 ? (
            <div className="text-center py-16 text-muted-foreground">
              <Search className="h-16 w-16 mx-auto mb-4 opacity-30" />
              <p className="text-lg">{t('scheme.noResults')}</p>
            </div>
          ) : (
            <>
              <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
                {paged.map(s => <SchemeCard key={s.id} scheme={s} />)}
              </div>
              {hasMore && (
                <div className="text-center mt-8">
                  <button onClick={() => setPage(p => p + 1)} className="px-6 py-2 border rounded-md text-sm hover:bg-muted transition-colors">
                    Load More
                  </button>
                </div>
              )}
            </>
          )}
        </div>
      </section>
    </Layout>
  );
};

export default Schemes;
