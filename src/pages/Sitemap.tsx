import { Link } from 'react-router-dom';
import Layout from '@/components/Layout';

const pages = [
  { path: '/', name: 'Home' },
  { path: '/about', name: 'About Sharvari Wasnik Foundation' },
  { path: '/schemes', name: 'Government Schemes' },
  { path: '/categories', name: 'Scheme Categories' },
  { path: '/search', name: 'Search Schemes' },
  { path: '/how-it-works', name: 'How It Works' },
  { path: '/contact', name: 'Contact Us' },
  { path: '/faq', name: 'FAQs' },
  { path: '/help', name: 'Help Center' },
  { path: '/feedback', name: 'Feedback' },
  { path: '/newsletter', name: 'Newsletter' },
  { path: '/privacy', name: 'Privacy Policy' },
  { path: '/disclaimer', name: 'Disclaimer' },
  { path: '/admin', name: 'Admin Login' },
];

const Sitemap = () => (
  <Layout>
    <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
      <div className="max-w-4xl mx-auto px-4 text-center">
        <h1 className="text-4xl font-extrabold">Sitemap</h1>
      </div>
    </section>
    <section className="py-16">
      <div className="max-w-3xl mx-auto px-4">
        <ul className="space-y-3">
          {pages.map(p => (
            <li key={p.path}>
              <Link to={p.path} className="text-primary hover:underline font-medium">{p.name}</Link>
              <span className="text-sm text-muted-foreground ml-2">{p.path}</span>
            </li>
          ))}
          <li>
            <a href="https://www.sharvariwasnikfoundation.org/team" target="_blank" rel="noopener noreferrer" className="text-primary hover:underline font-medium">Our Team</a>
            <span className="text-sm text-muted-foreground ml-2">(external)</span>
          </li>
        </ul>
      </div>
    </section>
  </Layout>
);

export default Sitemap;
