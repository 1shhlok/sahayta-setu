# Sahayta Setu Portal

[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![React](https://img.shields.io/badge/React-18.2.0-blue.svg)](https://reactjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.2.2-blue.svg)](https://www.typescriptlang.org/)
[![Vite](https://img.shields.io/badge/Vite-5.4.19-yellow.svg)](https://vitejs.dev/)

A comprehensive portal for discovering and applying to government welfare schemes in India, built by the Sharvari Wasnik Foundation.

## 🌟 Features

- **🔍 Smart Scheme Search**: Find government schemes based on eligibility criteria
- **📱 Multi-Language Support**: Available in English, Hindi, and Marathi
- **🎯 Personalized Recommendations**: Get scheme suggestions based on your profile
- **📊 Comprehensive Database**: 10,000+ government schemes across all categories
- **🔐 Google Authentication**: Secure sign-in with Google OAuth
- **👥 User Profiles**: Store user data securely in database
- **📧 Newsletter System**: Stay updated with latest schemes
- **📞 Contact & Support**: Multiple ways to get help
- **🔧 Admin Panel**: Manage schemes and content
- **📱 Responsive Design**: Works perfectly on all devices

## 🚀 Tech Stack

### Frontend
- **React 18** - Modern React with hooks
- **TypeScript** - Type-safe development
- **Vite** - Fast build tool and dev server
- **Tailwind CSS** - Utility-first CSS framework
- **Shadcn/ui** - Beautiful UI components
- **React Router** - Client-side routing
- **React Query** - Data fetching and caching
- **React i18next** - Internationalization

### Backend & Database
- **Supabase** - Backend-as-a-Service
  - PostgreSQL database
  - Authentication (Google OAuth)
  - Real-time subscriptions
  - Row Level Security (RLS)

### Development Tools
- **ESLint** - Code linting
- **Vitest** - Unit testing
- **Playwright** - E2E testing

## 📋 Prerequisites

Before running this project, make sure you have:

- **Node.js** (v18 or higher)
- **npm** or **yarn**
- **Git**

## 🛠️ Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/sahayta-setu-portal.git
cd sahayta-setu-portal
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Environment Configuration

Create a `.env` file in the root directory:

```env
# Supabase Configuration
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_PUBLISHABLE_KEY=your_supabase_anon_key
VITE_SUPABASE_PROJECT_ID=your_supabase_project_id
```

### 4. Supabase Setup

#### Create Supabase Project
1. Go to [Supabase](https://supabase.com)
2. Create a new project
3. Note down your Project URL and API keys

#### Database Setup
Run this SQL in your Supabase SQL Editor:

```sql
-- Create profiles table for user data
CREATE TABLE profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT,
  full_name TEXT,
  avatar_url TEXT,
  role TEXT DEFAULT 'user', -- 'user' or 'admin'
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create schemes table for shared welfare schemes
CREATE TABLE schemes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  description TEXT,
  eligibility TEXT,
  benefits TEXT,
  documents TEXT,
  application_process TEXT,
  official_link TEXT,
  ministry TEXT,
  state_or_central TEXT,
  tags TEXT[] DEFAULT '{}',
  featured BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create newsletters table (if not exists)
CREATE TABLE IF NOT EXISTS newsletters (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  content TEXT,
  letter_image_url TEXT,
  published_at TIMESTAMPTZ DEFAULT NOW(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE schemes ENABLE ROW LEVEL SECURITY;
ALTER TABLE newsletters ENABLE ROW LEVEL SECURITY;

-- Profiles Policies
CREATE POLICY "Users can insert their own profile" ON profiles FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "Users can update their own profile" ON profiles FOR UPDATE USING (auth.uid() = id);
CREATE POLICY "Anyone can view profiles" ON profiles FOR SELECT USING (true);

-- Schemes Policies
CREATE POLICY "Anyone can view schemes" ON schemes FOR SELECT USING (true);
CREATE POLICY "Admins can insert schemes" ON schemes FOR INSERT WITH CHECK (
  EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin')
);
CREATE POLICY "Admins can update schemes" ON schemes FOR UPDATE USING (
  EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin')
);
CREATE POLICY "Admins can delete schemes" ON schemes FOR DELETE USING (
  EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin')
);

-- Newsletters Policies
CREATE POLICY "Anyone can view newsletters" ON newsletters FOR SELECT USING (true);
CREATE POLICY "Admins can insert newsletters" ON newsletters FOR INSERT WITH CHECK (
  EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin')
);
CREATE POLICY "Admins can update newsletters" ON newsletters FOR UPDATE USING (
  EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin')
);
CREATE POLICY "Admins can delete newsletters" ON newsletters FOR DELETE USING (
  EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin')
);
```

#### Admin Setup (Manual)
To grant admin access to a user, run this in your SQL Editor (replace with the user's email):
```sql
UPDATE profiles SET role = 'admin' WHERE email = 'admin@example.com';
```

#### Google OAuth Setup

1. **Google Cloud Console**:
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create/select a project
   - Enable "Google Identity API"
   - Create OAuth 2.0 credentials
   - Add authorized redirect URI: `https://your-project-id.supabase.co/auth/v1/callback`

2. **Supabase Dashboard**:
   - Go to Authentication > Providers
   - Enable Google provider
   - Paste your Client ID and Client Secret from Google

### 5. Start Development Server
```bash
npm run dev
```

The app will be available at `http://localhost:8080`

## 🧪 Testing

### Unit Tests
```bash
npm run test
```

### E2E Tests
```bash
npx playwright install
npx playwright test
```

### Linting
```bash
npm run lint
```

## 📁 Project Structure

```
sahayta-setu-portal/
├── public/                 # Static assets
├── src/
│   ├── components/         # Reusable UI components
│   │   ├── ui/            # Shadcn/ui components
│   │   └── ...
│   ├── contexts/          # React contexts (AuthContext)
│   ├── hooks/             # Custom React hooks
│   ├── integrations/      # External service integrations
│   │   └── supabase/      # Supabase client & types
│   ├── lib/               # Utility functions & configurations
│   ├── pages/             # Page components
│   └── test/              # Test utilities
├── supabase/              # Supabase migrations & config
└── package.json
```

## 🔐 Authentication

The app uses **Google OAuth** for user authentication:

- **Secure**: OAuth 2.0 flow with Supabase
- **Free**: No additional costs
- **Automatic**: User profiles are created automatically
- **Data Storage**: User info stored in `profiles` table

### User Data Stored:
- User ID (linked to auth.users)
- Email address
- Full name
- Profile picture URL
- Registration timestamp

## 🌐 Multi-Language Support

The portal supports three languages:
- **English** (en)
- **Hindi** (hi)
- **Marathi** (mr)

Language switching is available in the header.

## 📊 Database Schema

### Tables

#### `profiles`
Stores user profile information from Google OAuth.

| Column     | Type        | Description              |
|------------|-------------|--------------------------|
| id         | UUID        | Primary key (auth user)  |
| email      | TEXT        | User email               |
| full_name  | TEXT        | User's full name         |
| avatar_url | TEXT        | Profile picture URL      |
| created_at | TIMESTAMPTZ | Registration timestamp   |
| updated_at | TIMESTAMPTZ | Last update timestamp    |

#### `newsletters`
Stores newsletter content (existing table).

## 🚀 Deployment

### Build for Production
```bash
npm run build
```

### Preview Production Build
```bash
npm run preview
```

### Deploy to Platforms
- **Vercel**: Connect your GitHub repo
- **Netlify**: Drag & drop the `dist` folder
- **Railway**: Connect GitHub repo
- **VPS**: Upload `dist` folder to your server

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/your-feature`
3. **Commit** your changes: `git commit -m 'Add some feature'`
4. **Push** to the branch: `git push origin feature/your-feature`
5. **Open** a Pull Request

### Development Guidelines
- Use TypeScript for type safety
- Follow ESLint rules
- Write tests for new features
- Update documentation
- Use conventional commits

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Sharvari Wasnik Foundation** - For their dedication to social welfare
- **Supabase** - For providing excellent backend services
- **shadcn/ui** - For beautiful UI components
- **React Community** - For amazing tools and libraries

## 📞 Support

- **WhatsApp**: 9028351401
- **Email**: info@sharvariwasnikfoundation.org
- **Address**: No.2, K. Engineering College, Commercial Complex, Great Nag Rd, Nagpur, Maharashtra 440009

## 🔗 Links

- **Live Demo**: [Coming Soon]
- **Documentation**: [Coming Soon]
- **API Docs**: [Supabase Dashboard]

---

**Made with ❤️ by Sharvari Wasnik Foundation**

*Bridging the gap between government schemes and citizens who need them most.*
