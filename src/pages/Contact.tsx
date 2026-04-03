import { useTranslation } from 'react-i18next';
import Layout from '@/components/Layout';
import { Card, CardContent } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { MapPin, Phone, Building2, ExternalLink } from 'lucide-react';

const Contact = () => {
  const { t } = useTranslation();

  return (
    <Layout>
      <section className="bg-gradient-to-r from-primary to-accent text-primary-foreground py-16">
        <div className="max-w-4xl mx-auto px-4 text-center">
          <h1 className="text-4xl font-extrabold mb-4">{t('contact.title')}</h1>
          <p className="text-lg opacity-90">{t('contact.subtitle')}</p>
        </div>
      </section>

      <section className="py-16">
        <div className="max-w-4xl mx-auto px-4 space-y-8">
          <div className="grid md:grid-cols-2 gap-6">
            <Card>
              <CardContent className="pt-6 space-y-4">
                <div className="flex gap-3">
                  <MapPin className="h-5 w-5 text-primary shrink-0 mt-1" />
                  <div>
                    <h3 className="font-semibold mb-1">{t('contact.address')}</h3>
                    <p className="text-sm text-muted-foreground">No.2, K. Engineering College, Commercial Complex, B1, B2, B3, Great Nag Rd, Near K.D.K. College, Venkatesh Nagar, Nandanvan, Nagpur, Maharashtra 440009</p>
                  </div>
                </div>
                <div className="flex gap-3">
                  <Phone className="h-5 w-5 text-primary shrink-0" />
                  <div>
                    <h3 className="font-semibold mb-1">{t('contact.phone')}</h3>
                    <p className="text-sm text-muted-foreground">9028351401</p>
                  </div>
                </div>
                <div className="flex gap-3">
                  <Building2 className="h-5 w-5 text-primary shrink-0" />
                  <div>
                    <h3 className="font-semibold mb-1">{t('contact.regInfo')}</h3>
                    <p className="text-sm text-muted-foreground">U85300PN2021NPL203504</p>
                  </div>
                </div>
              </CardContent>
            </Card>

            <Card className="bg-primary text-primary-foreground">
              <CardContent className="pt-6 flex flex-col items-center justify-center text-center h-full">
                <h3 className="text-2xl font-bold mb-4">Want to make a difference?</h3>
                <p className="opacity-90 mb-6">Join our NGO as a volunteer and make a meaningful impact in your community.</p>
                <a href="https://docs.google.com/forms/d/e/1FAIpQLSf__bMeOXok04OxKWRCUR2_bPACv1exHs5wxHaAFeOvmL5x0w/viewform" target="_blank" rel="noopener noreferrer">
                  <Button size="lg" variant="secondary" className="gap-2">
                    <ExternalLink className="h-4 w-4" /> {t('contact.joinVolunteer')}
                  </Button>
                </a>
              </CardContent>
            </Card>
          </div>
        </div>
      </section>
    </Layout>
  );
};

export default Contact;
