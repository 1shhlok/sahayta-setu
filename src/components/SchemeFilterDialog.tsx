import { useState } from 'react';
import { useTranslation } from 'react-i18next';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select';
import { CATEGORIES, STATES, BENEFICIARY_TYPES } from '@/lib/schemes-data';
import { SlidersHorizontal } from 'lucide-react';

interface FilterState {
  category: string;
  state: string;
  beneficiary: string;
}

interface Props {
  onApply: (filters: FilterState) => void;
  onClear: () => void;
}

const SchemeFilterDialog = ({ onApply, onClear }: Props) => {
  const { t } = useTranslation();
  const [filters, setFilters] = useState<FilterState>({ category: '', state: '', beneficiary: '' });
  const [open, setOpen] = useState(false);

  return (
    <Dialog open={open} onOpenChange={setOpen}>
      <DialogTrigger asChild>
        <Button variant="outline" className="gap-2">
          <SlidersHorizontal className="h-4 w-4" /> {t('scheme.filterTitle')}
        </Button>
      </DialogTrigger>
      <DialogContent className="sm:max-w-md">
        <DialogHeader>
          <DialogTitle>{t('scheme.filterTitle')}</DialogTitle>
        </DialogHeader>
        <div className="space-y-4 py-4">
          <div>
            <label className="text-sm font-medium mb-1 block">{t('scheme.category')}</label>
            <Select value={filters.category} onValueChange={v => setFilters(p => ({ ...p, category: v }))}>
              <SelectTrigger><SelectValue placeholder="All Categories" /></SelectTrigger>
              <SelectContent>
                <SelectItem value="all">All Categories</SelectItem>
                {CATEGORIES.map(c => <SelectItem key={c.id} value={c.id}>{c.icon} {c.name}</SelectItem>)}
              </SelectContent>
            </Select>
          </div>
          <div>
            <label className="text-sm font-medium mb-1 block">{t('scheme.state')}</label>
            <Select value={filters.state} onValueChange={v => setFilters(p => ({ ...p, state: v }))}>
              <SelectTrigger><SelectValue placeholder="All States" /></SelectTrigger>
              <SelectContent>
                <SelectItem value="all">All States</SelectItem>
                {STATES.map(s => <SelectItem key={s} value={s}>{s}</SelectItem>)}
              </SelectContent>
            </Select>
          </div>
          <div>
            <label className="text-sm font-medium mb-1 block">{t('scheme.beneficiaryType')}</label>
            <Select value={filters.beneficiary} onValueChange={v => setFilters(p => ({ ...p, beneficiary: v }))}>
              <SelectTrigger><SelectValue placeholder="All Beneficiaries" /></SelectTrigger>
              <SelectContent>
                {BENEFICIARY_TYPES.map(b => <SelectItem key={b} value={b}>{b}</SelectItem>)}
              </SelectContent>
            </Select>
          </div>
        </div>
        <div className="flex gap-2 justify-end">
          <Button variant="outline" onClick={() => { setFilters({ category: '', state: '', beneficiary: '' }); onClear(); setOpen(false); }}>
            {t('scheme.clear')}
          </Button>
          <Button onClick={() => { onApply(filters); setOpen(false); }}>
            {t('scheme.apply')}
          </Button>
        </div>
      </DialogContent>
    </Dialog>
  );
};

export default SchemeFilterDialog;
