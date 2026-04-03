import Layout from '@/components/Layout';

const Disclaimer = () => (
  <Layout>
    <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
      <div className="max-w-4xl mx-auto px-4 text-center">
        <h1 className="text-4xl font-extrabold">Disclaimer</h1>
      </div>
    </section>
    <section className="py-16">
      <div className="max-w-3xl mx-auto px-4 prose prose-sm text-muted-foreground">
        <h2 className="text-foreground">General Disclaimer</h2>
        <p>The information provided on Sahayta Setu is for general informational purposes only. While we strive to keep the information up to date and accurate, we make no representations or warranties of any kind about the completeness, accuracy, reliability, or availability of the information.</p>
        <h2 className="text-foreground">Government Scheme Information</h2>
        <p>All government scheme details are sourced from official government websites and portals. We recommend verifying the information from official sources before applying. Scheme eligibility criteria, benefits, and processes may change without prior notice.</p>
        <h2 className="text-foreground">External Links</h2>
        <p>Our website may contain links to external websites. We do not have control over the content and nature of these sites and are not responsible for their content.</p>
        <h2 className="text-foreground">No Professional Advice</h2>
        <p>The information on this website does not constitute professional, legal, or financial advice. Consult relevant authorities for specific guidance related to government schemes.</p>
        <p className="text-xs mt-8">Sharvari Wasnik Foundation | Registered NGO: U85300PN2021NPL203504</p>
      </div>
    </section>
  </Layout>
);

export default Disclaimer;
