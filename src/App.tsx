import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { BrowserRouter, Route, Routes } from "react-router-dom";
import { Toaster as Sonner } from "@/components/ui/sonner";
import { Toaster } from "@/components/ui/toaster";
import { TooltipProvider } from "@/components/ui/tooltip";
import { AuthProvider } from "@/contexts/AuthContext";
import '@/lib/i18n';
import Index from "./pages/Index";
import About from "./pages/About";
import Schemes from "./pages/Schemes";
import SchemeDetail from "./pages/SchemeDetail";
import Categories from "./pages/Categories";
import SearchSchemes from "./pages/SearchSchemes";
import HowItWorks from "./pages/HowItWorks";
import Contact from "./pages/Contact";
import FAQ from "./pages/FAQ";
import HelpCenter from "./pages/HelpCenter";
import Feedback from "./pages/Feedback";
import Newsletter from "./pages/Newsletter";
import Sitemap from "./pages/Sitemap";
import Privacy from "./pages/Privacy";
import Disclaimer from "./pages/Disclaimer";
import Admin from "./pages/Admin";
import PublicHelpline from "./pages/PublicHelpline";
import NotFound from "./pages/NotFound";

const queryClient = new QueryClient();

const App = () => (
  <QueryClientProvider client={queryClient}>
    <AuthProvider>
      <TooltipProvider>
        <Toaster />
        <Sonner />
        <BrowserRouter>
          <Routes>
            <Route path="/" element={<Index />} />
            <Route path="/about" element={<About />} />
            <Route path="/schemes" element={<Schemes />} />
            <Route path="/scheme/:id" element={<SchemeDetail />} />
            <Route path="/categories" element={<Categories />} />
            <Route path="/search" element={<SearchSchemes />} />
            <Route path="/how-it-works" element={<HowItWorks />} />
            <Route path="/contact" element={<Contact />} />
            <Route path="/faq" element={<FAQ />} />
            <Route path="/help" element={<HelpCenter />} />
            <Route path="/feedback" element={<Feedback />} />
            <Route path="/newsletter" element={<Newsletter />} />
            <Route path="/sitemap" element={<Sitemap />} />
            <Route path="/privacy" element={<Privacy />} />
            <Route path="/disclaimer" element={<Disclaimer />} />
            <Route path="/public-helpline" element={<PublicHelpline />} />
            <Route path="/admin" element={<Admin />} />
            <Route path="*" element={<NotFound />} />
          </Routes>
        </BrowserRouter>
      </TooltipProvider>
    </AuthProvider>
  </QueryClientProvider>
);

export default App;
