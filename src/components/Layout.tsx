import { ReactNode, useState } from 'react';
import { Link, useLocation } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { Menu, X, Globe, ChevronDown, LogOut } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from '@/components/ui/dropdown-menu';
import { useAuth } from '@/contexts/AuthContext';
import { GoogleSignIn } from '@/components/GoogleSignIn';
import { supabase } from '@/integrations/supabase/client';
import FloatingButtons from './FloatingButtons';
import logo from '@/assets/logo.png';

const Layout = ({ children }: { children: ReactNode }) => {
  const { t, i18n } = useTranslation();
  const [mobileOpen, setMobileOpen] = useState(false);
  const location = useLocation();
  const { user } = useAuth();

  const handleLogout = () => {
    console.log('LOGOUT BUTTON CLICKED');
    try {
      supabase.auth.signOut();
      localStorage.clear();
      sessionStorage.clear();
      window.location.href = '/';
    } catch (e) {
      console.error('Logout error:', e);
      window.location.href = '/';
    }
  };

  const mainLinks = [
    { path: '/', label: t('nav.home') },
    { path: '/about', label: t('nav.about') },
    { path: '/schemes', label: t('nav.schemes') },
    { path: '/categories', label: t('nav.categories') },
    { path: '/search', label: t('nav.search') },
    { path: '/how-it-works', label: t('nav.howItWorks') },
    { path: '/public-helpline', label: 'Public Helpline' },
    { path: '/contact', label: t('nav.contact') },
    { path: '/faq', label: t('nav.faq') },
  ];

  const changeLang = (lng: string) => i18n.changeLanguage(lng);
  const isActive = (path: string) => location.pathname === path;

  return (
    <div className="min-h-screen flex flex-col">
      {/* Top Bar */}
      <div className="bg-primary text-primary-foreground text-xs py-1.5 px-4">
        <div className="max-w-7xl mx-auto flex justify-between items-center">
          <span>📞 9028351401 | ✉ info@sharvariwasnikfoundation.org</span>
          <div className="flex items-center gap-3">
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <button className="flex items-center gap-1 text-xs hover:opacity-80">
                  <Globe className="h-3 w-3" />
                  {i18n.language === 'en' ? 'English' : i18n.language === 'hi' ? 'हिंदी' : 'मराठी'}
                  <ChevronDown className="h-3 w-3" />
                </button>
              </DropdownMenuTrigger>
              <DropdownMenuContent>
                <DropdownMenuItem onClick={() => changeLang('en')}>English</DropdownMenuItem>
                <DropdownMenuItem onClick={() => changeLang('hi')}>हिंदी</DropdownMenuItem>
                <DropdownMenuItem onClick={() => changeLang('mr')}>मराठी</DropdownMenuItem>
              </DropdownMenuContent>
            </DropdownMenu>
            {user ? (
              <div className="flex items-center gap-2">
                <span className="text-xs">Welcome, {user.user_metadata?.full_name || user.email}</span>
                <button 
                  type="button"
                  onClick={handleLogout} 
                  className="flex items-center gap-1 text-xs hover:opacity-80 transition-opacity bg-transparent border-none cursor-pointer text-white"
                >
                  <LogOut className="h-3 w-3 mr-1" />
                  Logout
                </button>
              </div>
            ) : (
              <GoogleSignIn />
            )}
          </div>
        </div>
      </div>

      {/* Header */}
      <header className="bg-card shadow-sm sticky top-0 z-40 border-b">
        <div className="max-w-7xl mx-auto px-4 py-3 flex items-center justify-between">
          <Link to="/" className="flex items-center gap-3">
            <img src={logo} alt="Sahayta Setu Logo" className="w-16 h-16 object-contain" />
            <div>
              <h1 className="text-xl font-bold text-foreground leading-tight" style={{ fontFamily: "'Playfair Display', serif" }}>Sahayta Setu</h1>
              <p className="text-[10px] text-muted-foreground">Founded by Sharvari Wasnik Foundation</p>
            </div>
          </Link>

          {/* Desktop Nav */}
          <nav className="hidden lg:flex items-center gap-1">
            {mainLinks.map(l => (
              <Link key={l.path} to={l.path}
                className={`px-3 py-2 rounded-md text-sm font-medium transition-colors ${isActive(l.path) ? 'bg-primary text-primary-foreground' : 'text-foreground hover:bg-muted'}`}>
                {l.label}
              </Link>
            ))}
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <button className="px-3 py-2 rounded-md text-sm font-medium text-foreground hover:bg-muted flex items-center gap-1">
                  More <ChevronDown className="h-3 w-3" />
                </button>
              </DropdownMenuTrigger>
              <DropdownMenuContent>
                <DropdownMenuItem asChild><Link to="/help">{t('nav.help')}</Link></DropdownMenuItem>
                <DropdownMenuItem asChild><Link to="/feedback">{t('nav.feedback')}</Link></DropdownMenuItem>
                <DropdownMenuItem asChild><Link to="/newsletter">{t('nav.newsletter')}</Link></DropdownMenuItem>
                <DropdownMenuItem asChild><Link to="/privacy">{t('nav.privacy')}</Link></DropdownMenuItem>
                <DropdownMenuItem asChild><Link to="/disclaimer">{t('nav.disclaimer')}</Link></DropdownMenuItem>
                <DropdownMenuItem asChild><Link to="/sitemap">{t('nav.sitemap')}</Link></DropdownMenuItem>
                <DropdownMenuItem asChild><Link to="/admin">{t('nav.admin')}</Link></DropdownMenuItem>
              </DropdownMenuContent>
            </DropdownMenu>
          </nav>

          {/* Mobile Toggle */}
          <Button variant="ghost" size="icon" className="lg:hidden" onClick={() => setMobileOpen(!mobileOpen)}>
            {mobileOpen ? <X /> : <Menu />}
          </Button>
        </div>

        {/* Mobile Nav */}
        {mobileOpen && (
          <nav className="lg:hidden border-t bg-card px-4 py-2 space-y-1">
            {mainLinks.map(l => (
              <Link key={l.path} to={l.path} onClick={() => setMobileOpen(false)}
                className={`block px-3 py-2 rounded-md text-sm ${isActive(l.path) ? 'bg-primary text-primary-foreground' : 'hover:bg-muted'}`}>
                {l.label}
              </Link>
            ))}
            <Link to="/help" onClick={() => setMobileOpen(false)} className="block px-3 py-2 rounded-md text-sm hover:bg-muted">{t('nav.help')}</Link>
            <Link to="/feedback" onClick={() => setMobileOpen(false)} className="block px-3 py-2 rounded-md text-sm hover:bg-muted">{t('nav.feedback')}</Link>
            <Link to="/newsletter" onClick={() => setMobileOpen(false)} className="block px-3 py-2 rounded-md text-sm hover:bg-muted">{t('nav.newsletter')}</Link>
            <Link to="/admin" onClick={() => setMobileOpen(false)} className="block px-3 py-2 rounded-md text-sm hover:bg-muted">{t('nav.admin')}</Link>
          </nav>
        )}
      </header>

      <main className="flex-1">{children}</main>

      {/* Footer */}
      <footer className="bg-foreground text-background">
        <div className="max-w-7xl mx-auto px-4 py-12 grid grid-cols-1 md:grid-cols-4 gap-8">
          <div>
            <h3 className="text-lg font-bold mb-3">Sahayta Setu</h3>
            <p className="text-sm opacity-80 mb-2">{t('footer.foundedBy')}</p>
            <p className="text-xs opacity-60">Bridging the gap between government schemes and citizens who need them most.</p>
          </div>
          <div>
            <h4 className="font-semibold mb-3">{t('footer.quickLinks')}</h4>
            <div className="space-y-2 text-sm opacity-80">
              <Link to="/" className="block hover:opacity-100">{t('nav.home')}</Link>
              <Link to="/about" className="block hover:opacity-100">{t('nav.about')}</Link>
              <Link to="/schemes" className="block hover:opacity-100">{t('nav.schemes')}</Link>
              <Link to="/categories" className="block hover:opacity-100">{t('nav.categories')}</Link>
              <Link to="/search" className="block hover:opacity-100">{t('nav.search')}</Link>
            </div>
          </div>
          <div>
            <h4 className="font-semibold mb-3">{t('footer.resources')}</h4>
            <div className="space-y-2 text-sm opacity-80">
              <Link to="/how-it-works" className="block hover:opacity-100">{t('nav.howItWorks')}</Link>
              <Link to="/faq" className="block hover:opacity-100">{t('nav.faq')}</Link>
              <Link to="/help" className="block hover:opacity-100">{t('nav.help')}</Link>
              <Link to="/privacy" className="block hover:opacity-100">{t('nav.privacy')}</Link>
              <Link to="/disclaimer" className="block hover:opacity-100">{t('nav.disclaimer')}</Link>
              <Link to="/sitemap" className="block hover:opacity-100">{t('nav.sitemap')}</Link>
            </div>
          </div>
          <div>
            <h4 className="font-semibold mb-3">{t('footer.connect')}</h4>
            <div className="space-y-2 text-sm opacity-80">
              <p>📍 No.2, K. Engineering College, Commercial Complex, Great Nag Rd, Nagpur, Maharashtra 440009</p>
              <p>📞 9028351401</p>
              <p className="text-xs">Registered NGO: U85300PN2021NPL203504</p>
            </div>
            <div className="flex gap-3 mt-4">
              <a href="https://www.instagram.com/sharvariwasnikfoundation/" target="_blank" rel="noopener noreferrer" className="opacity-80 hover:opacity-100">📷</a>
              <a href="https://www.facebook.com/sharvariwasnikfoundation" target="_blank" rel="noopener noreferrer" className="opacity-80 hover:opacity-100">📘</a>
              <a href="https://www.youtube.com/@sharvariwasnikfoundation5551" target="_blank" rel="noopener noreferrer" className="opacity-80 hover:opacity-100">▶️</a>
            </div>
          </div>
        </div>
        <div className="border-t border-background/20 py-4 text-center text-sm opacity-60">
          © {new Date().getFullYear()} Sahayta Setu. {t('footer.rights')}.
        </div>
      </footer>

      <FloatingButtons />
    </div>
  );
};

export default Layout;
