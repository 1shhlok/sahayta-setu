import { Link } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { CATEGORIES, type Scheme } from '@/lib/schemes-data';
import { ArrowRight } from 'lucide-react';

const SchemeCard = ({ scheme }: { scheme: Scheme }) => {
  const { t } = useTranslation();
  const cat = CATEGORIES.find(c => c.id === scheme.category);

  return (
    <Card className="hover:shadow-lg transition-shadow">
      <CardHeader className="pb-2">
        <div className="flex items-start justify-between gap-2">
          <CardTitle className="text-base leading-snug">{scheme.name}</CardTitle>
          {scheme.featured && <Badge className="bg-secondary text-secondary-foreground shrink-0">Featured</Badge>}
        </div>
        <div className="flex flex-wrap gap-1 mt-1">
          <Badge variant="outline" className="text-xs">{cat?.icon} {cat?.name}</Badge>
          <Badge variant="outline" className="text-xs">{scheme.stateOrCentral}</Badge>
        </div>
      </CardHeader>
      <CardContent>
        <p className="text-sm text-muted-foreground line-clamp-2 mb-3">{scheme.description}</p>
        <p className="text-xs text-muted-foreground mb-3">🏛 {scheme.ministry}</p>
        <Link to={`/scheme/${scheme.id}`}>
          <Button size="sm" className="gap-1 w-full">
            {t('scheme.viewDetails')} <ArrowRight className="h-3 w-3" />
          </Button>
        </Link>
      </CardContent>
    </Card>
  );
};

export default SchemeCard;
