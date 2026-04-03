import Layout from '@/components/Layout';

const Privacy = () => (
  <Layout>
    <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
      <div className="max-w-4xl mx-auto px-4 text-center">
        <h1 className="text-4xl font-extrabold">Privacy Policy</h1>
      </div>
    </section>
    <section className="py-16">
      <div className="max-w-3xl mx-auto px-4 prose prose-sm text-muted-foreground">
        <h2 className="text-foreground">Introduction</h2>
        <p>Sahayta Setu ("we", "our", "us") is operated by Sharvari Wasnik Foundation. We are committed to protecting your personal information and your right to privacy.</p>
        <h2 className="text-foreground">Information We Collect</h2>
        <p>We collect information that you voluntarily provide when using our services, including: name, email address, phone number, and search preferences.</p>
        <h2 className="text-foreground">How We Use Your Information</h2>
        <p>We use your information to: provide and maintain our service, improve user experience, send newsletters (if subscribed), and respond to inquiries.</p>
        <h2 className="text-foreground">Data Security</h2>
        <p>We implement appropriate security measures to protect your personal information. However, no method of transmission over the internet is 100% secure.</p>
        <h2 className="text-foreground">Contact Us</h2>
        <p>If you have questions about this Privacy Policy, contact us at 9028351401 or visit our office at Nagpur, Maharashtra.</p>
        <p className="text-xs mt-8">Last updated: {new Date().toLocaleDateString()}</p>
      </div>
    </section>
  </Layout>
);

export default Privacy;
