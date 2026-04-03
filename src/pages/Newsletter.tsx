import { useState, useEffect } from 'react';
import Layout from '@/components/Layout';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Input } from '@/components/ui/input';
import { Button } from '@/components/ui/button';
import { useToast } from '@/hooks/use-toast';
import { supabase } from '@/integrations/supabase/client';
import { Mail, Calendar, FileText } from 'lucide-react';
import type { Tables } from '@/integrations/supabase/types';

type Newsletter = Tables<'newsletters'>;

const Newsletter = () => {
  const { toast } = useToast();
  const [email, setEmail] = useState('');
  const [newsletters, setNewsletters] = useState<Newsletter[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchNewsletters();
  }, []);

  const fetchNewsletters = async () => {
    const { data, error } = await supabase
      .from('newsletters')
      .select('*')
      .order('published_at', { ascending: false });
    if (!error && data) setNewsletters(data);
    setLoading(false);
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    toast({ title: 'Subscribed!', description: 'You will receive updates about new government schemes.' });
    setEmail('');
  };

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold">Newsletter</h1>
          <p className="mt-2 opacity-90">Stay updated with the latest government schemes</p>
        </div>
      </section>

      {/* Subscribe */}
      <section className="py-12">
        <div className="max-w-xl mx-auto px-4">
          <Card>
            <CardHeader>
              <CardTitle className="flex items-center gap-2"><Mail className="h-5 w-5 text-primary" /> Subscribe to Updates</CardTitle>
            </CardHeader>
            <CardContent>
              <p className="text-muted-foreground mb-4">Get notified when new government schemes are added to our database.</p>
              <form onSubmit={handleSubmit} className="flex gap-2">
                <Input type="email" placeholder="Enter your email" value={email} onChange={e => setEmail(e.target.value)} required className="flex-1" />
                <Button type="submit">Subscribe</Button>
              </form>
            </CardContent>
          </Card>
        </div>
      </section>

      {/* Published Newsletters & Letters */}
      <section className="py-12 bg-muted">
        <div className="max-w-5xl mx-auto px-4">
          <h2 className="text-3xl font-bold text-center mb-8 flex items-center justify-center gap-2">
            <FileText className="h-7 w-7 text-primary" /> Published Letters & Newsletters
          </h2>
          {loading ? (
            <p className="text-center text-muted-foreground">Loading...</p>
          ) : newsletters.length === 0 ? (
            <p className="text-center text-muted-foreground">No newsletters published yet.</p>
          ) : (
            <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
              {newsletters.map(nl => (
                <Card key={nl.id} className="overflow-hidden hover:shadow-lg transition-shadow">
                  {nl.letter_image_url && (
                    <div className="aspect-[4/3] overflow-hidden bg-muted">
                      <img
                        src={nl.letter_image_url}
                        alt={nl.title}
                        className="w-full h-full object-cover"
                      />
                    </div>
                  )}
                  <CardContent className="pt-4">
                    <h3 className="font-bold text-lg text-foreground mb-1">{nl.title}</h3>
                    {nl.content && <p className="text-sm text-muted-foreground mb-2 line-clamp-3">{nl.content}</p>}
                    <div className="flex items-center gap-1 text-xs text-muted-foreground">
                      <Calendar className="h-3 w-3" />
                      {new Date(nl.published_at).toLocaleDateString('en-IN', { day: 'numeric', month: 'short', year: 'numeric' })}
                    </div>
                  </CardContent>
                </Card>
              ))}
            </div>
          )}
        </div>
      </section>
    </Layout>
  );
};

export default Newsletter;
