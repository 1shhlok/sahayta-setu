import { useState } from 'react';
import Layout from '@/components/Layout';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Input } from '@/components/ui/input';
import { Textarea } from '@/components/ui/textarea';
import { Button } from '@/components/ui/button';
import { useToast } from '@/hooks/use-toast';

const Feedback = () => {
  const { toast } = useToast();
  const [form, setForm] = useState({ name: '', email: '', message: '' });

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    toast({ title: 'Thank you!', description: 'Your feedback has been submitted successfully.' });
    setForm({ name: '', email: '', message: '' });
  };

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold">Feedback</h1>
          <p className="mt-2 opacity-90">Help us improve Sahayta Setu</p>
        </div>
      </section>
      <section className="py-16">
        <div className="max-w-xl mx-auto px-4">
          <Card>
            <CardHeader><CardTitle>Share Your Feedback</CardTitle></CardHeader>
            <CardContent>
              <form onSubmit={handleSubmit} className="space-y-4">
                <Input placeholder="Your Name" value={form.name} onChange={e => setForm(p => ({ ...p, name: e.target.value }))} required />
                <Input type="email" placeholder="Email" value={form.email} onChange={e => setForm(p => ({ ...p, email: e.target.value }))} required />
                <Textarea placeholder="Your feedback..." value={form.message} onChange={e => setForm(p => ({ ...p, message: e.target.value }))} rows={5} required />
                <Button type="submit" className="w-full">Submit Feedback</Button>
              </form>
            </CardContent>
          </Card>
        </div>
      </section>
    </Layout>
  );
};

export default Feedback;
