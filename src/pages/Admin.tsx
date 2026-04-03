import { useState, useRef, useEffect } from 'react';
import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Input } from '@/components/ui/input';
import { Textarea } from '@/components/ui/textarea';
import { Button } from '@/components/ui/button';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from '@/components/ui/dialog';
import { Badge } from '@/components/ui/badge';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { useToast } from '@/hooks/use-toast';
import { loginAdmin, isAdminLoggedIn, logoutAdmin } from '@/lib/auth';
import { useSchemes, CATEGORIES, STATES, type Scheme } from '@/lib/schemes-data';
import { supabase } from '@/integrations/supabase/client';
import type { Tables } from '@/integrations/supabase/types';
import { LogOut, Plus, Upload, Pencil, Trash2, Database, Lock, Download, FileText, Image } from 'lucide-react';

type Newsletter = Tables<'newsletters'>;

const emptyScheme = (): Omit<Scheme, 'id'> => ({
  name: '', category: '', description: '', eligibility: '', benefits: '',
  documents: '', applicationProcess: '', officialLink: '', ministry: '',
  stateOrCentral: '', tags: [], featured: false
});

const Admin = () => {
  const { t } = useTranslation();
  const { toast } = useToast();
  const { getStoredSchemes, saveSchemes } = useSchemes();
  const [loggedIn, setLoggedIn] = useState(isAdminLoggedIn());
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  const [schemes, setSchemesState] = useState(getStoredSchemes());
  const [editScheme, setEditScheme] = useState<Omit<Scheme, 'id'> & { id?: string }>(emptyScheme());
  const [dialogOpen, setDialogOpen] = useState(false);
  const [dbEndpoint, setDbEndpoint] = useState('');
  const [dbToken, setDbToken] = useState('');
  const fileRef = useRef<HTMLInputElement>(null);

  // Newsletter state
  const [newsletters, setNewsletters] = useState<Newsletter[]>([]);
  const [nlTitle, setNlTitle] = useState('');
  const [nlContent, setNlContent] = useState('');
  const [nlImageFile, setNlImageFile] = useState<File | null>(null);
  const [nlEditId, setNlEditId] = useState<string | null>(null);
  const [nlDialogOpen, setNlDialogOpen] = useState(false);
  const [nlLoading, setNlLoading] = useState(false);
  const nlFileRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    if (loggedIn) fetchNewsletters();
  }, [loggedIn]);

  const fetchNewsletters = async () => {
    const { data } = await supabase.from('newsletters').select('*').order('published_at', { ascending: false });
    if (data) setNewsletters(data);
  };

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    if (loginAdmin(username, password)) {
      setLoggedIn(true);
      toast({ title: 'Login successful' });
    } else {
      toast({ title: 'Invalid credentials', variant: 'destructive' });
    }
  };

  const handleLogout = () => { logoutAdmin(); setLoggedIn(false); };

  const updateSchemes = (newSchemes: Scheme[]) => {
    setSchemesState(newSchemes);
    saveSchemes(newSchemes);
  };

  const handleSave = () => {
    if (!editScheme.name || !editScheme.category) {
      toast({ title: 'Please fill required fields', variant: 'destructive' });
      return;
    }
    if (editScheme.id) {
      updateSchemes(schemes.map(s => s.id === editScheme.id ? { ...editScheme, id: editScheme.id } as Scheme : s));
      toast({ title: 'Scheme updated' });
    } else {
      const newScheme = { ...editScheme, id: Date.now().toString() } as Scheme;
      updateSchemes([...schemes, newScheme]);
      toast({ title: 'Scheme added' });
    }
    setEditScheme(emptyScheme());
    setDialogOpen(false);
  };

  const handleDelete = (id: string) => {
    updateSchemes(schemes.filter(s => s.id !== id));
    toast({ title: 'Scheme deleted' });
  };

  const handleCSV = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = (ev) => {
      const text = ev.target?.result as string;
      const lines = text.split('\n').filter(l => l.trim());
      if (lines.length < 2) return;
      const headers = lines[0].split(',').map(h => h.trim().toLowerCase());
      const newSchemes: Scheme[] = [];
      for (let i = 1; i < lines.length; i++) {
        const vals = lines[i].split(',').map(v => v.trim());
        const obj: Record<string, string> = {};
        headers.forEach((h, idx) => { obj[h] = vals[idx] || ''; });
        newSchemes.push({
          id: (Date.now() + i).toString(),
          name: obj['name'] || obj['scheme name'] || '',
          category: obj['category'] || '',
          description: obj['description'] || '',
          eligibility: obj['eligibility'] || '',
          benefits: obj['benefits'] || '',
          documents: obj['documents'] || '',
          applicationProcess: obj['application process'] || '',
          officialLink: obj['official link'] || obj['link'] || '',
          ministry: obj['ministry'] || '',
          stateOrCentral: obj['state'] || 'Central',
          tags: (obj['tags'] || '').split(';').filter(Boolean),
          featured: false,
        });
      }
      updateSchemes([...schemes, ...newSchemes]);
      toast({ title: `${newSchemes.length} schemes imported from CSV` });
    };
    reader.readAsText(file);
  };

  const handleInsertData = async () => {
    if (!dbEndpoint) {
      toast({ title: 'Please enter database endpoint', variant: 'destructive' });
      return;
    }
    try {
      const res = await fetch(dbEndpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', ...(dbToken ? { Authorization: `Bearer ${dbToken}` } : {}) },
        body: JSON.stringify({ schemes }),
      });
      if (res.ok) {
        toast({ title: 'Data sent to external database successfully!' });
      } else {
        toast({ title: 'Failed to send data', description: `Status: ${res.status}`, variant: 'destructive' });
      }
    } catch {
      toast({ title: 'Connection error', description: 'Could not reach the database endpoint', variant: 'destructive' });
    }
  };

  const handleExportCSV = () => {
    const headers = ['Name,Category,Description,Eligibility,Benefits,Documents,Application Process,Official Link,Ministry,State,Tags'];
    const rows = schemes.map(s => [s.name, s.category, s.description, s.eligibility, s.benefits, s.documents, s.applicationProcess, s.officialLink, s.ministry, s.stateOrCentral, s.tags.join(';')].map(v => `"${(v || '').replace(/"/g, '""')}"`).join(','));
    const csv = [...headers, ...rows].join('\n');
    const blob = new Blob([csv], { type: 'text/csv' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a'); a.href = url; a.download = 'schemes_export.csv'; a.click();
    URL.revokeObjectURL(url);
  };

  // Newsletter CRUD
  const resetNlForm = () => {
    setNlTitle('');
    setNlContent('');
    setNlImageFile(null);
    setNlEditId(null);
  };

  const handleNlSave = async () => {
    if (!nlTitle.trim()) {
      toast({ title: 'Please enter a title', variant: 'destructive' });
      return;
    }
    setNlLoading(true);
    let imageUrl: string | null = null;

    // Upload image if selected
    if (nlImageFile) {
      const ext = nlImageFile.name.split('.').pop();
      const fileName = `${Date.now()}.${ext}`;
      const { error: uploadError } = await supabase.storage
        .from('newsletter-letters')
        .upload(fileName, nlImageFile);
      if (uploadError) {
        toast({ title: 'Image upload failed', description: uploadError.message, variant: 'destructive' });
        setNlLoading(false);
        return;
      }
      const { data: urlData } = supabase.storage.from('newsletter-letters').getPublicUrl(fileName);
      imageUrl = urlData.publicUrl;
    }

    if (nlEditId) {
      const updateData: Record<string, string | null> = { title: nlTitle, content: nlContent };
      if (imageUrl) updateData.letter_image_url = imageUrl;
      const { error } = await supabase.from('newsletters').update(updateData).eq('id', nlEditId);
      if (error) {
        toast({ title: 'Update failed', variant: 'destructive' });
      } else {
        toast({ title: 'Newsletter updated' });
      }
    } else {
      const { error } = await supabase.from('newsletters').insert({
        title: nlTitle,
        content: nlContent,
        letter_image_url: imageUrl,
      });
      if (error) {
        toast({ title: 'Failed to add newsletter', variant: 'destructive' });
      } else {
        toast({ title: 'Newsletter added' });
      }
    }

    resetNlForm();
    setNlDialogOpen(false);
    setNlLoading(false);
    fetchNewsletters();
  };

  const handleNlEdit = (nl: Newsletter) => {
    setNlEditId(nl.id);
    setNlTitle(nl.title);
    setNlContent(nl.content || '');
    setNlImageFile(null);
    setNlDialogOpen(true);
  };

  const handleNlDelete = async (id: string) => {
    await supabase.from('newsletters').delete().eq('id', id);
    toast({ title: 'Newsletter deleted' });
    fetchNewsletters();
  };

  if (!loggedIn) {
    return (
      <Layout>
        <section className="py-20">
          <div className="max-w-md mx-auto px-4">
            <Card>
              <CardHeader className="text-center">
                <div className="mx-auto w-16 h-16 bg-primary rounded-full flex items-center justify-center mb-4">
                  <Lock className="h-8 w-8 text-primary-foreground" />
                </div>
                <CardTitle className="text-2xl">{t('admin.login')}</CardTitle>
              </CardHeader>
              <CardContent>
                <form onSubmit={handleLogin} className="space-y-4">
                  <Input placeholder={t('admin.username')} value={username} onChange={e => setUsername(e.target.value)} required />
                  <Input type="password" placeholder={t('admin.password')} value={password} onChange={e => setPassword(e.target.value)} required />
                  <Button type="submit" className="w-full">{t('admin.loginBtn')}</Button>
                </form>
                <p className="text-xs text-muted-foreground text-center mt-4">Demo: admin / sahayta2024</p>
              </CardContent>
            </Card>
          </div>
        </section>
      </Layout>
    );
  }

  return (
    <Layout>
      <section className="py-8">
        <div className="max-w-7xl mx-auto px-4">
          {/* Header */}
          <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-8">
            <div>
              <h1 className="text-3xl font-bold">{t('admin.dashboard')}</h1>
              <p className="text-muted-foreground">{t('admin.totalSchemes')}: {schemes.length}</p>
            </div>
            <Button variant="destructive" className="gap-1" onClick={handleLogout}>
              <LogOut className="h-4 w-4" /> {t('admin.logout')}
            </Button>
          </div>

          <Tabs defaultValue="schemes" className="space-y-6">
            <TabsList>
              <TabsTrigger value="schemes">📋 Schemes</TabsTrigger>
              <TabsTrigger value="newsletters">📰 Newsletters</TabsTrigger>
            </TabsList>

            {/* SCHEMES TAB */}
            <TabsContent value="schemes" className="space-y-6">
              <div className="flex flex-wrap gap-2">
                <Dialog open={dialogOpen} onOpenChange={setDialogOpen}>
                  <DialogTrigger asChild>
                    <Button className="gap-1" onClick={() => setEditScheme(emptyScheme())}><Plus className="h-4 w-4" /> {t('admin.addScheme')}</Button>
                  </DialogTrigger>
                  <DialogContent className="max-w-2xl max-h-[80vh] overflow-y-auto">
                    <DialogHeader><DialogTitle>{editScheme.id ? t('admin.editScheme') : t('admin.addScheme')}</DialogTitle></DialogHeader>
                    <div className="space-y-3">
                      <Input placeholder="Scheme Name *" value={editScheme.name} onChange={e => setEditScheme(p => ({ ...p, name: e.target.value }))} />
                      <Select value={editScheme.category} onValueChange={v => setEditScheme(p => ({ ...p, category: v }))}>
                        <SelectTrigger><SelectValue placeholder="Category *" /></SelectTrigger>
                        <SelectContent>{CATEGORIES.map(c => <SelectItem key={c.id} value={c.id}>{c.icon} {c.name}</SelectItem>)}</SelectContent>
                      </Select>
                      <Textarea placeholder="Description" value={editScheme.description} onChange={e => setEditScheme(p => ({ ...p, description: e.target.value }))} rows={3} />
                      <Textarea placeholder="Eligibility Criteria" value={editScheme.eligibility} onChange={e => setEditScheme(p => ({ ...p, eligibility: e.target.value }))} rows={2} />
                      <Textarea placeholder="Benefits" value={editScheme.benefits} onChange={e => setEditScheme(p => ({ ...p, benefits: e.target.value }))} rows={2} />
                      <Textarea placeholder="Required Documents" value={editScheme.documents} onChange={e => setEditScheme(p => ({ ...p, documents: e.target.value }))} rows={2} />
                      <Textarea placeholder="Application Process" value={editScheme.applicationProcess} onChange={e => setEditScheme(p => ({ ...p, applicationProcess: e.target.value }))} rows={2} />
                      <Input placeholder="Official Website Link" value={editScheme.officialLink} onChange={e => setEditScheme(p => ({ ...p, officialLink: e.target.value }))} />
                      <Input placeholder="Ministry / Department" value={editScheme.ministry} onChange={e => setEditScheme(p => ({ ...p, ministry: e.target.value }))} />
                      <Select value={editScheme.stateOrCentral} onValueChange={v => setEditScheme(p => ({ ...p, stateOrCentral: v }))}>
                        <SelectTrigger><SelectValue placeholder="State / Central" /></SelectTrigger>
                        <SelectContent>{STATES.map(s => <SelectItem key={s} value={s}>{s}</SelectItem>)}</SelectContent>
                      </Select>
                      <Input placeholder="Tags (comma separated)" value={editScheme.tags.join(', ')} onChange={e => setEditScheme(p => ({ ...p, tags: e.target.value.split(',').map(t => t.trim()).filter(Boolean) }))} />
                      <div className="flex items-center gap-2">
                        <input type="checkbox" id="featured" checked={editScheme.featured} onChange={e => setEditScheme(p => ({ ...p, featured: e.target.checked }))} />
                        <label htmlFor="featured" className="text-sm">Featured Scheme</label>
                      </div>
                      <Button onClick={handleSave} className="w-full">{t('admin.save')}</Button>
                    </div>
                  </DialogContent>
                </Dialog>

                <Button variant="outline" className="gap-1" onClick={() => fileRef.current?.click()}>
                  <Upload className="h-4 w-4" /> {t('admin.csvUpload')}
                </Button>
                <input ref={fileRef} type="file" accept=".csv" className="hidden" onChange={handleCSV} />

                <Button variant="outline" className="gap-1" onClick={handleExportCSV}>
                  <Download className="h-4 w-4" /> Export CSV
                </Button>
              </div>

              {/* Insert Data Section */}
              <Card>
                <CardHeader>
                  <CardTitle className="flex items-center gap-2"><Database className="h-5 w-5 text-primary" /> {t('admin.insertData')} — Connect External Database</CardTitle>
                </CardHeader>
                <CardContent>
                  <p className="text-sm text-muted-foreground mb-4">Enter your external database API endpoint and token to sync all scheme data.</p>
                  <div className="flex flex-col sm:flex-row gap-3">
                    <Input placeholder="Database API Endpoint (URL)" value={dbEndpoint} onChange={e => setDbEndpoint(e.target.value)} className="flex-1" />
                    <Input placeholder="Auth Token (optional)" value={dbToken} onChange={e => setDbToken(e.target.value)} className="sm:w-48" />
                    <Button onClick={handleInsertData} className="gap-1 shrink-0"><Database className="h-4 w-4" /> {t('admin.insertData')}</Button>
                  </div>
                </CardContent>
              </Card>

              {/* Schemes Table */}
              <Card>
                <CardHeader><CardTitle>{t('admin.manageSchemes')}</CardTitle></CardHeader>
                <CardContent>
                  <div className="overflow-auto">
                    <Table>
                      <TableHeader>
                        <TableRow>
                          <TableHead>Name</TableHead>
                          <TableHead>Category</TableHead>
                          <TableHead>State</TableHead>
                          <TableHead>Ministry</TableHead>
                          <TableHead className="text-right">Actions</TableHead>
                        </TableRow>
                      </TableHeader>
                      <TableBody>
                        {schemes.map(s => {
                          const cat = CATEGORIES.find(c => c.id === s.category);
                          return (
                            <TableRow key={s.id}>
                              <TableCell className="font-medium">
                                {s.name}
                                {s.featured && <Badge className="ml-2 bg-secondary text-secondary-foreground text-[10px]">Featured</Badge>}
                              </TableCell>
                              <TableCell>{cat?.icon} {cat?.name}</TableCell>
                              <TableCell>{s.stateOrCentral}</TableCell>
                              <TableCell>{s.ministry}</TableCell>
                              <TableCell className="text-right">
                                <div className="flex justify-end gap-1">
                                  <Button size="icon" variant="ghost" onClick={() => { setEditScheme(s); setDialogOpen(true); }}>
                                    <Pencil className="h-4 w-4" />
                                  </Button>
                                  <Button size="icon" variant="ghost" className="text-destructive" onClick={() => handleDelete(s.id)}>
                                    <Trash2 className="h-4 w-4" />
                                  </Button>
                                </div>
                              </TableCell>
                            </TableRow>
                          );
                        })}
                      </TableBody>
                    </Table>
                  </div>
                </CardContent>
              </Card>
            </TabsContent>

            {/* NEWSLETTERS TAB */}
            <TabsContent value="newsletters" className="space-y-6">
              <div className="flex gap-2">
                <Dialog open={nlDialogOpen} onOpenChange={(open) => { setNlDialogOpen(open); if (!open) resetNlForm(); }}>
                  <DialogTrigger asChild>
                    <Button className="gap-1" onClick={resetNlForm}><Plus className="h-4 w-4" /> Add Newsletter</Button>
                  </DialogTrigger>
                  <DialogContent className="max-w-lg">
                    <DialogHeader><DialogTitle>{nlEditId ? 'Edit Newsletter' : 'Add Newsletter'}</DialogTitle></DialogHeader>
                    <div className="space-y-4">
                      <Input placeholder="Newsletter Title *" value={nlTitle} onChange={e => setNlTitle(e.target.value)} />
                      <Textarea placeholder="Content / Description" value={nlContent} onChange={e => setNlContent(e.target.value)} rows={4} />
                      <div>
                        <label className="text-sm font-medium text-foreground mb-2 block flex items-center gap-1">
                          <Image className="h-4 w-4" /> Upload Letter Photo
                        </label>
                        <Input
                          ref={nlFileRef}
                          type="file"
                          accept="image/*"
                          onChange={e => setNlImageFile(e.target.files?.[0] || null)}
                        />
                        {nlImageFile && <p className="text-xs text-muted-foreground mt-1">Selected: {nlImageFile.name}</p>}
                      </div>
                      <Button onClick={handleNlSave} className="w-full" disabled={nlLoading}>
                        {nlLoading ? 'Saving...' : nlEditId ? 'Update Newsletter' : 'Publish Newsletter'}
                      </Button>
                    </div>
                  </DialogContent>
                </Dialog>
              </div>

              {/* Newsletters List */}
              <Card>
                <CardHeader><CardTitle className="flex items-center gap-2"><FileText className="h-5 w-5 text-primary" /> Manage Newsletters</CardTitle></CardHeader>
                <CardContent>
                  {newsletters.length === 0 ? (
                    <p className="text-muted-foreground text-center py-8">No newsletters yet. Click "Add Newsletter" to create one.</p>
                  ) : (
                    <div className="overflow-auto">
                      <Table>
                        <TableHeader>
                          <TableRow>
                            <TableHead>Image</TableHead>
                            <TableHead>Title</TableHead>
                            <TableHead>Published</TableHead>
                            <TableHead className="text-right">Actions</TableHead>
                          </TableRow>
                        </TableHeader>
                        <TableBody>
                          {newsletters.map(nl => (
                            <TableRow key={nl.id}>
                              <TableCell>
                                {nl.letter_image_url ? (
                                  <img src={nl.letter_image_url} alt={nl.title} className="w-16 h-12 object-cover rounded" />
                                ) : (
                                  <span className="text-muted-foreground text-xs">No image</span>
                                )}
                              </TableCell>
                              <TableCell className="font-medium">{nl.title}</TableCell>
                              <TableCell className="text-sm">
                                {new Date(nl.published_at).toLocaleDateString('en-IN', { day: 'numeric', month: 'short', year: 'numeric' })}
                              </TableCell>
                              <TableCell className="text-right">
                                <div className="flex justify-end gap-1">
                                  <Button size="icon" variant="ghost" onClick={() => handleNlEdit(nl)}>
                                    <Pencil className="h-4 w-4" />
                                  </Button>
                                  <Button size="icon" variant="ghost" className="text-destructive" onClick={() => handleNlDelete(nl.id)}>
                                    <Trash2 className="h-4 w-4" />
                                  </Button>
                                </div>
                              </TableCell>
                            </TableRow>
                          ))}
                        </TableBody>
                      </Table>
                    </div>
                  )}
                </CardContent>
              </Card>
            </TabsContent>
          </Tabs>
        </div>
      </section>
    </Layout>
  );
};

export default Admin;
