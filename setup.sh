#!/bin/bash
set -e

echo "→ Papkalar yaratilmoqda..."
mkdir -p messages types lib stores components/brand components/layout \
  "app/[locale]/dashboard"

echo "→ messages/uz.json"
cat > messages/uz.json << 'EOF'
{
  "nav": {
    "dashboard": "Bosh sahifa", "calendar": "Kontent kalendari", "posts": "Postlar",
    "studio": "AI Studio", "ideas": "Kontent g‘oyalari", "hashtags": "Hashtaglar",
    "campaigns": "Kampaniyalar", "analytics": "Analitika", "brandKit": "Brand Kit",
    "media": "Media kutubxonasi", "platforms": "Platformalar",
    "reports": "Hisobotlar", "settings": "Sozlamalar"
  },
  "landing": {
    "heroTitle": "Kontent yarating. Rejalashtiring. Rivojlaning.",
    "heroDescription": "SMM AI yordamida ijtimoiy tarmoqlaringiz uchun kontent rejasi tuzing, postlar yarating va marketing jarayonlarini bitta platformada boshqaring.",
    "primaryCta": "Bepul boshlash",
    "secondaryCta": "Demo ko‘rish",
    "featuresTitle": "Barcha SMM vazifalari — bitta joyda",
    "slogan": "Kontentingizni rejalashtiring. Brendingizni rivojlantiring."
  },
  "common": {
    "save": "Saqlash", "cancel": "Bekor qilish", "delete": "O‘chirish",
    "edit": "Tahrirlash", "create": "Yaratish", "search": "Qidirish",
    "filter": "Filtr", "loading": "Yuklanmoqda...", "empty": "Hozircha ma’lumot yo‘q",
    "language": "Til", "theme": "Mavzu",
    "themeLight": "Yorug‘", "themeDark": "Qorong‘i", "themeSystem": "Tizim"
  },
  "dashboard": {
    "title": "Bosh sahifa", "totalPosts": "Jami postlar", "drafts": "Qoralamalar",
    "planned": "Rejalashtirilgan", "published": "Nashr etilgan",
    "campaigns": "Faol kampaniyalar", "quickActions": "Tezkor amallar",
    "newPost": "Yangi post", "newBrand": "Yangi brend", "newCampaign": "Yangi kampaniya"
  }
}
EOF

echo "→ messages/ru.json"
cat > messages/ru.json << 'EOF'
{
  "nav": {
    "dashboard": "Главная", "calendar": "Контент-календарь", "posts": "Посты",
    "studio": "AI Studio", "ideas": "Идеи контента", "hashtags": "Хештеги",
    "campaigns": "Кампании", "analytics": "Аналитика", "brandKit": "Бренд-кит",
    "media": "Медиатека", "platforms": "Платформы",
    "reports": "Отчёты", "settings": "Настройки"
  },
  "landing": {
    "heroTitle": "Создавайте. Планируйте. Развивайтесь.",
    "heroDescription": "С помощью SMM AI планируйте контент для соцсетей, создавайте посты и управляйте маркетингом в одной платформе.",
    "primaryCta": "Начать бесплатно",
    "secondaryCta": "Смотреть демо",
    "featuresTitle": "Все SMM-задачи — в одном месте",
    "slogan": "Планируйте контент. Развивайте свой бренд."
  },
  "common": {
    "save": "Сохранить", "cancel": "Отмена", "delete": "Удалить",
    "edit": "Редактировать", "create": "Создать", "search": "Поиск",
    "filter": "Фильтр", "loading": "Загрузка...", "empty": "Пока нет данных",
    "language": "Язык", "theme": "Тема",
    "themeLight": "Светлая", "themeDark": "Тёмная", "themeSystem": "Системная"
  },
  "dashboard": {
    "title": "Главная", "totalPosts": "Всего постов", "drafts": "Черновики",
    "planned": "Запланировано", "published": "Опубликовано",
    "campaigns": "Активные кампании", "quickActions": "Быстрые действия",
    "newPost": "Новый пост", "newBrand": "Новый бренд", "newCampaign": "Новая кампания"
  }
}
EOF

echo "→ messages/en.json"
cat > messages/en.json << 'EOF'
{
  "nav": {
    "dashboard": "Dashboard", "calendar": "Content Calendar", "posts": "Posts",
    "studio": "AI Studio", "ideas": "Content Ideas", "hashtags": "Hashtags",
    "campaigns": "Campaigns", "analytics": "Analytics", "brandKit": "Brand Kit",
    "media": "Media Library", "platforms": "Platforms",
    "reports": "Reports", "settings": "Settings"
  },
  "landing": {
    "heroTitle": "Create. Plan. Grow.",
    "heroDescription": "Use SMM AI to plan your social media content, create posts, and manage your marketing in one platform.",
    "primaryCta": "Get started free",
    "secondaryCta": "View demo",
    "featuresTitle": "Every SMM task — in one place",
    "slogan": "Plan your content. Grow your brand."
  },
  "common": {
    "save": "Save", "cancel": "Cancel", "delete": "Delete",
    "edit": "Edit", "create": "Create", "search": "Search",
    "filter": "Filter", "loading": "Loading...", "empty": "No data yet",
    "language": "Language", "theme": "Theme",
    "themeLight": "Light", "themeDark": "Dark", "themeSystem": "System"
  },
  "dashboard": {
    "title": "Dashboard", "totalPosts": "Total posts", "drafts": "Drafts",
    "planned": "Planned", "published": "Published",
    "campaigns": "Active campaigns", "quickActions": "Quick actions",
    "newPost": "New post", "newBrand": "New brand", "newCampaign": "New campaign"
  }
}
EOF

echo "→ i18n.ts"
cat > i18n.ts << 'EOF'
import { getRequestConfig } from 'next-intl/server';
import { notFound } from 'next/navigation';

export const locales = ['uz', 'ru', 'en'] as const;
export type Locale = (typeof locales)[number];

export default getRequestConfig(async ({ locale }) => {
  if (!locales.includes(locale as Locale)) notFound();
  return {
    messages: (await import(`./messages/${locale}.json`)).default,
  };
});
EOF

echo "→ middleware.ts"
cat > middleware.ts << 'EOF'
import createMiddleware from 'next-intl/middleware';
import { locales } from './i18n';

export default createMiddleware({
  locales,
  defaultLocale: 'uz',
  localePrefix: 'always',
});

export const config = {
  matcher: ['/((?!api|_next|_vercel|.*\\..*).*)'],
};
EOF

echo "→ next.config.mjs"
cat > next.config.mjs << 'EOF'
import createNextIntlPlugin from 'next-intl/plugin';
const withNextIntl = createNextIntlPlugin('./i18n.ts');

/** @type {import('next').NextConfig} */
const nextConfig = { reactStrictMode: true };
export default withNextIntl(nextConfig);
EOF

echo "→ types/index.ts"
cat > types/index.ts << 'EOF'
export type Locale = 'uz' | 'ru' | 'en';

export type SocialPlatform =
  | 'instagram' | 'telegram' | 'facebook' | 'tiktok'
  | 'youtube' | 'linkedin' | 'threads';

export type PostStatus =
  | 'idea' | 'draft' | 'ready' | 'planned' | 'published' | 'archived';

export type ContentType =
  | 'image' | 'carousel' | 'story' | 'reel' | 'short_video'
  | 'text' | 'promotional' | 'educational' | 'announcement';

export interface BaseRecord {
  id: string;
  createdAt: number;
  updatedAt: number;
}

export interface Brand extends BaseRecord {
  name: string;
  category: string;
  description?: string;
  primaryColor: string;
  secondaryColor: string;
  accentColor: string;
  typography?: string;
  targetAudience?: string;
  tone?: string;
  website?: string;
  contact?: string;
  handles?: Partial<Record<SocialPlatform, string>>;
  logoDataUrl?: string;
}

export interface Post extends BaseRecord {
  title: string;
  brandId?: string;
  campaignId?: string;
  platform: SocialPlatform;
  contentType: ContentType;
  caption: string;
  hashtags: string[];
  cta?: string;
  mediaIds: string[];
  plannedDate?: string;
  plannedTime?: string;
  status: PostStatus;
  notes?: string;
}

export interface Campaign extends BaseRecord {
  name: string;
  brandId?: string;
  objective: string;
  startDate: string;
  endDate: string;
  platforms: SocialPlatform[];
  budget?: number;
  actualSpend?: number;
  audience?: string;
  description?: string;
  status: 'draft' | 'active' | 'completed' | 'archived';
}

export interface ContentIdea extends BaseRecord {
  title: string;
  description?: string;
  status: 'ideas' | 'in_progress' | 'ready' | 'planned' | 'completed';
  brandId?: string;
  campaignId?: string;
  tags: string[];
  priority: 'low' | 'medium' | 'high';
  notes?: string;
  dueDate?: string;
}

export interface MediaAsset extends BaseRecord {
  name: string;
  mimeType: string;
  size: number;
  blob: Blob;
  tags: string[];
  favorite: boolean;
}

export interface HashtagCollection extends BaseRecord {
  name: string;
  category: string;
  hashtags: string[];
  platform?: SocialPlatform;
  favorite: boolean;
}

export interface AnalyticsRecord extends BaseRecord {
  brandId?: string;
  platform?: SocialPlatform;
  campaignId?: string;
  date: string;
  followers?: number;
  reach?: number;
  impressions?: number;
  likes?: number;
  comments?: number;
  shares?: number;
  saves?: number;
  source: 'sample' | 'user';
}
EOF

echo "→ lib/db.ts"
cat > lib/db.ts << 'EOF'
import Dexie, { type Table } from 'dexie';
import type {
  Brand, Post, Campaign, ContentIdea, MediaAsset,
  HashtagCollection, AnalyticsRecord,
} from '@/types';

export class SmmDatabase extends Dexie {
  brands!: Table<Brand, string>;
  posts!: Table<Post, string>;
  campaigns!: Table<Campaign, string>;
  ideas!: Table<ContentIdea, string>;
  media!: Table<MediaAsset, string>;
  hashtags!: Table<HashtagCollection, string>;
  analytics!: Table<AnalyticsRecord, string>;

  constructor() {
    super('smm-ai');
    this.version(1).stores({
      brands: 'id, name, createdAt',
      posts: 'id, brandId, campaignId, platform, status, plannedDate, createdAt',
      campaigns: 'id, brandId, status, createdAt',
      ideas: 'id, status, brandId, priority, createdAt',
      media: 'id, name, favorite, createdAt',
      hashtags: 'id, category, favorite',
      analytics: 'id, brandId, platform, campaignId, date, source',
    });
  }
}

export const db = new SmmDatabase();

export const uid = () =>
  (typeof crypto !== 'undefined' && crypto.randomUUID
    ? crypto.randomUUID()
    : Math.random().toString(36).slice(2));
EOF

echo "→ lib/utils.ts"
cat > lib/utils.ts << 'EOF'
import { clsx, type ClassValue } from 'clsx';
import { twMerge } from 'tailwind-merge';

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
EOF

echo "→ stores/ui-store.ts"
cat > stores/ui-store.ts << 'EOF'
'use client';
import { create } from 'zustand';
import { persist } from 'zustand/middleware';
import type { Locale } from '@/types';

interface UIState {
  sidebarCollapsed: boolean;
  activeBrandId: string | null;
  language: Locale;
  setSidebarCollapsed: (v: boolean) => void;
  setActiveBrandId: (id: string | null) => void;
  setLanguage: (l: Locale) => void;
}

export const useUIStore = create<UIState>()(
  persist(
    (set) => ({
      sidebarCollapsed: false,
      activeBrandId: null,
      language: 'uz',
      setSidebarCollapsed: (v) => set({ sidebarCollapsed: v }),
      setActiveBrandId: (id) => set({ activeBrandId: id }),
      setLanguage: (l) => set({ language: l }),
    }),
    { name: 'smm-ai-ui' }
  )
);
EOF

echo "→ components/brand/logo.tsx"
cat > components/brand/logo.tsx << 'EOF'
export function SmmLogo({ size = 32, className = '' }: { size?: number; className?: string }) {
  return (
    <svg width={size} height={size} viewBox="0 0 64 64" className={className} role="img" aria-label="SMM AI">
      <defs>
        <linearGradient id="smm-g" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0%" stopColor="#6366F1" />
          <stop offset="60%" stopColor="#8B5CF6" />
          <stop offset="100%" stopColor="#EC4899" />
        </linearGradient>
      </defs>
      <rect x="2" y="2" width="60" height="60" rx="16" fill="url(#smm-g)" />
      <path d="M20 40V22l12 10 12-10v18" stroke="white" strokeWidth="3.5"
            strokeLinecap="round" strokeLinejoin="round" fill="none" />
      <circle cx="44" cy="20" r="3.5" fill="white" />
    </svg>
  );
}
EOF

echo "→ components/layout/locale-switcher.tsx"
cat > components/layout/locale-switcher.tsx << 'EOF'
'use client';
import { usePathname, useRouter } from 'next/navigation';
import { useLocale } from 'next-intl';
import { Globe } from 'lucide-react';
import { useUIStore } from '@/stores/ui-store';
import type { Locale } from '@/types';

const LABELS: Record<Locale, string> = { uz: 'O‘zbekcha', ru: 'Русский', en: 'English' };

export function LocaleSwitcher() {
  const locale = useLocale() as Locale;
  const router = useRouter();
  const pathname = usePathname();
  const setLanguage = useUIStore((s) => s.setLanguage);

  function change(next: Locale) {
    setLanguage(next);
    const segments = pathname.split('/');
    segments[1] = next;
    router.push(segments.join('/') || `/${next}`);
  }

  return (
    <div className="inline-flex items-center gap-2 rounded-lg border bg-card px-2 py-1.5 text-sm">
      <Globe className="h-4 w-4 text-muted-foreground" />
      <select
        value={locale}
        onChange={(e) => change(e.target.value as Locale)}
        className="bg-transparent outline-none"
        aria-label="Language"
      >
        {(Object.keys(LABELS) as Locale[]).map((l) => (
          <option key={l} value={l}>{LABELS[l]}</option>
        ))}
      </select>
    </div>
  );
}
EOF

echo "→ components/layout/theme-toggle.tsx"
cat > components/layout/theme-toggle.tsx << 'EOF'
'use client';
import { useTheme } from 'next-themes';
import { useEffect, useState } from 'react';
import { Moon, Sun, Monitor } from 'lucide-react';

export function ThemeToggle() {
  const { theme, setTheme } = useTheme();
  const [mounted, setMounted] = useState(false);
  useEffect(() => setMounted(true), []);
  if (!mounted) return <div className="h-9 w-9" />;

  const options = [
    { value: 'light', icon: Sun },
    { value: 'dark', icon: Moon },
    { value: 'system', icon: Monitor },
  ] as const;

  return (
    <div className="inline-flex items-center gap-1 rounded-lg border bg-card p-1">
      {options.map(({ value, icon: Icon }) => (
        <button
          key={value}
          onClick={() => setTheme(value)}
          aria-label={value}
          className={`rounded-md p-1.5 transition ${
            theme === value ? 'bg-primary text-primary-foreground' : 'hover:bg-muted'
          }`}
        >
          <Icon className="h-4 w-4" />
        </button>
      ))}
    </div>
  );
}
EOF

echo "→ components/layout/sidebar.tsx"
cat > components/layout/sidebar.tsx << 'EOF'
'use client';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { useLocale, useTranslations } from 'next-intl';
import {
  LayoutDashboard, Calendar, FileText, Sparkles, Lightbulb,
  Hash, Target, BarChart3, Palette, Image as ImageIcon,
  Plug, FileBarChart, Settings, ChevronLeft,
} from 'lucide-react';
import { useUIStore } from '@/stores/ui-store';
import { SmmLogo } from '@/components/brand/logo';

const ITEMS = [
  { key: 'dashboard', href: '/dashboard', icon: LayoutDashboard },
  { key: 'calendar', href: '/calendar', icon: Calendar },
  { key: 'posts', href: '/posts', icon: FileText },
  { key: 'studio', href: '/content-studio', icon: Sparkles },
  { key: 'ideas', href: '/ideas', icon: Lightbulb },
  { key: 'hashtags', href: '/hashtags', icon: Hash },
  { key: 'campaigns', href: '/campaigns', icon: Target },
  { key: 'analytics', href: '/analytics', icon: BarChart3 },
  { key: 'brandKit', href: '/brand-kit', icon: Palette },
  { key: 'media', href: '/media', icon: ImageIcon },
  { key: 'platforms', href: '/platforms', icon: Plug },
  { key: 'reports', href: '/reports', icon: FileBarChart },
  { key: 'settings', href: '/settings', icon: Settings },
];

export function Sidebar() {
  const t = useTranslations('nav');
  const locale = useLocale();
  const pathname = usePathname();
  const { sidebarCollapsed, setSidebarCollapsed } = useUIStore();

  return (
    <aside
      className={`hidden shrink-0 border-r bg-card transition-all md:flex md:flex-col ${
        sidebarCollapsed ? 'w-16' : 'w-64'
      }`}
    >
      <div className="flex h-16 items-center gap-2 border-b px-4">
        <SmmLogo size={28} />
        {!sidebarCollapsed && <span className="font-semibold">SMM AI</span>}
      </div>
      <nav className="flex-1 space-y-1 overflow-y-auto p-2">
        {ITEMS.map(({ key, href, icon: Icon }) => {
          const active = pathname.includes(href);
          return (
            <Link
              key={key}
              href={`/${locale}${href}`}
              className={`flex items-center gap-3 rounded-lg px-3 py-2 text-sm transition ${
                active ? 'bg-primary text-primary-foreground' : 'hover:bg-muted'
              }`}
            >
              <Icon className="h-4 w-4 shrink-0" />
              {!sidebarCollapsed && <span className="truncate">{t(key)}</span>}
            </Link>
          );
        })}
      </nav>
      <button
        onClick={() => setSidebarCollapsed(!sidebarCollapsed)}
        className="m-2 flex items-center justify-center rounded-lg border p-2 hover:bg-muted"
        aria-label="Toggle sidebar"
      >
        <ChevronLeft className={`h-4 w-4 transition ${sidebarCollapsed ? 'rotate-180' : ''}`} />
      </button>
    </aside>
  );
}
EOF

echo "→ app/globals.css"
cat > app/globals.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  :root {
    --background: 248 250 252;
    --foreground: 9 9 11;
    --card: 255 255 255;
    --card-foreground: 9 9 11;
    --muted: 241 245 249;
    --muted-foreground: 100 116 139;
    --border: 226 232 240;
    --primary: 99 102 241;
    --primary-foreground: 255 255 255;
    --secondary: 139 92 246;
    --accent: 236 72 153;
    --success: 16 185 129;
    --warning: 245 158 11;
    --error: 239 68 68;
    --radius: 0.75rem;
  }
  .dark {
    --background: 9 9 11;
    --foreground: 250 250 250;
    --card: 24 24 27;
    --card-foreground: 250 250 250;
    --muted: 39 39 42;
    --muted-foreground: 161 161 170;
    --border: 39 39 42;
    --primary: 129 140 248;
    --primary-foreground: 9 9 11;
  }
  * { border-color: rgb(var(--border)); }
  body {
    background-color: rgb(var(--background));
    color: rgb(var(--foreground));
  }
}
EOF

echo "→ tailwind.config.ts"
cat > tailwind.config.ts << 'EOF'
import type { Config } from 'tailwindcss';

const config: Config = {
  darkMode: 'class',
  content: ['./app/**/*.{ts,tsx}', './components/**/*.{ts,tsx}'],
  theme: {
    extend: {
      colors: {
        background: 'rgb(var(--background) / <alpha-value>)',
        foreground: 'rgb(var(--foreground) / <alpha-value>)',
        card: 'rgb(var(--card) / <alpha-value>)',
        'card-foreground': 'rgb(var(--card-foreground) / <alpha-value>)',
        muted: 'rgb(var(--muted) / <alpha-value>)',
        'muted-foreground': 'rgb(var(--muted-foreground) / <alpha-value>)',
        border: 'rgb(var(--border) / <alpha-value>)',
        primary: 'rgb(var(--primary) / <alpha-value>)',
        'primary-foreground': 'rgb(var(--primary-foreground) / <alpha-value>)',
        secondary: 'rgb(var(--secondary) / <alpha-value>)',
        accent: 'rgb(var(--accent) / <alpha-value>)',
        success: 'rgb(var(--success) / <alpha-value>)',
        warning: 'rgb(var(--warning) / <alpha-value>)',
        error: 'rgb(var(--error) / <alpha-value>)',
      },
      borderRadius: { lg: 'var(--radius)', md: 'calc(var(--radius) - 4px)' },
    },
  },
  plugins: [],
};
export default config;
EOF

echo "→ app/[locale]/layout.tsx"
cat > "app/[locale]/layout.tsx" << 'EOF'
import type { Metadata } from 'next';
import { NextIntlClientProvider } from 'next-intl';
import { getMessages } from 'next-intl/server';
import { ThemeProvider } from 'next-themes';
import { Toaster } from 'sonner';
import { Inter } from 'next/font/google';
import '../globals.css';

const inter = Inter({ subsets: ['latin', 'cyrillic'], variable: '--font-inter' });

export const metadata: Metadata = {
  title: 'SMM AI — Plan your content. Grow your brand.',
  description: 'Frontend-only social media management workspace.',
};

export default async function LocaleLayout({
  children,
  params: { locale },
}: {
  children: React.ReactNode;
  params: { locale: string };
}) {
  const messages = await getMessages();
  return (
    <html lang={locale} suppressHydrationWarning>
      <body className={`${inter.variable} font-sans antialiased`}>
        <ThemeProvider attribute="class" defaultTheme="system" enableSystem>
          <NextIntlClientProvider messages={messages}>
            {children}
            <Toaster richColors position="top-right" />
          </NextIntlClientProvider>
        </ThemeProvider>
      </body>
    </html>
  );
}
EOF

echo "→ app/[locale]/page.tsx"
cat > "app/[locale]/page.tsx" << 'EOF'
import { useTranslations } from 'next-intl';
import Link from 'next/link';
import { SmmLogo } from '@/components/brand/logo';
import { LocaleSwitcher } from '@/components/layout/locale-switcher';
import { ThemeToggle } from '@/components/layout/theme-toggle';
import { ArrowRight, Calendar, Sparkles, BarChart3, Palette } from 'lucide-react';

export default function LandingPage({ params }: { params: { locale: string } }) {
  const t = useTranslations();
  const l = params.locale;

  const features = [
    { icon: Calendar, key: 'calendar' },
    { icon: Sparkles, key: 'studio' },
    { icon: BarChart3, key: 'analytics' },
    { icon: Palette, key: 'brandKit' },
  ];

  return (
    <div className="min-h-screen bg-background">
      <header className="sticky top-0 z-40 border-b bg-background/80 backdrop-blur">
        <div className="mx-auto flex max-w-7xl items-center justify-between px-6 py-4">
          <Link href={`/${l}`} className="flex items-center gap-2">
            <SmmLogo size={32} />
            <span className="text-lg font-semibold">SMM AI</span>
          </Link>
          <div className="flex items-center gap-3">
            <LocaleSwitcher />
            <ThemeToggle />
            <Link
              href={`/${l}/dashboard`}
              className="rounded-lg bg-primary px-4 py-2 text-sm font-medium text-primary-foreground hover:opacity-90"
            >
              {t('landing.primaryCta')}
            </Link>
          </div>
        </div>
      </header>

      <section className="mx-auto max-w-5xl px-6 py-24 text-center">
        <div className="mb-6 inline-flex items-center gap-2 rounded-full border bg-muted px-4 py-1.5 text-sm text-muted-foreground">
          <Sparkles className="h-4 w-4 text-accent" />
          <span>Frontend-only • Local-first</span>
        </div>
        <h1 className="text-4xl font-semibold tracking-tight md:text-6xl">
          {t('landing.heroTitle')}
        </h1>
        <p className="mx-auto mt-6 max-w-2xl text-lg text-muted-foreground">
          {t('landing.heroDescription')}
        </p>
        <div className="mt-10 flex flex-wrap items-center justify-center gap-3">
          <Link
            href={`/${l}/dashboard`}
            className="inline-flex items-center gap-2 rounded-lg bg-primary px-6 py-3 text-sm font-medium text-primary-foreground hover:opacity-90"
          >
            {t('landing.primaryCta')} <ArrowRight className="h-4 w-4" />
          </Link>
          <Link
            href={`/${l}/dashboard`}
            className="inline-flex items-center gap-2 rounded-lg border bg-card px-6 py-3 text-sm font-medium hover:bg-muted"
          >
            {t('landing.secondaryCta')}
          </Link>
        </div>
      </section>

      <section className="mx-auto max-w-6xl px-6 pb-24">
        <h2 className="mb-10 text-center text-2xl font-semibold">{t('landing.featuresTitle')}</h2>
        <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-4">
          {features.map(({ icon: Icon, key }) => (
            <div key={key} className="rounded-xl border bg-card p-6">
              <Icon className="mb-3 h-6 w-6 text-primary" />
              <div className="font-medium">{t(`nav.${key}`)}</div>
            </div>
          ))}
        </div>
      </section>

      <footer className="border-t py-10 text-center text-sm text-muted-foreground">
        <p>{t('landing.slogan')}</p>
        <p className="mt-2">© {new Date().getFullYear()} SMM AI</p>
      </footer>
    </div>
  );
}
EOF

echo "→ app/[locale]/dashboard/layout.tsx"
cat > "app/[locale]/dashboard/layout.tsx" << 'EOF'
import { Sidebar } from '@/components/layout/sidebar';
import { LocaleSwitcher } from '@/components/layout/locale-switcher';
import { ThemeToggle } from '@/components/layout/theme-toggle';

export default function DashboardLayout({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex min-h-screen bg-background">
      <Sidebar />
      <div className="flex flex-1 flex-col">
        <header className="sticky top-0 z-30 flex h-16 items-center justify-between border-b bg-background/80 px-4 backdrop-blur md:px-6">
          <div className="text-sm text-muted-foreground">SMM AI Workspace</div>
          <div className="flex items-center gap-2">
            <LocaleSwitcher />
            <ThemeToggle />
          </div>
        </header>
        <main className="flex-1 p-4 md:p-8">{children}</main>
      </div>
    </div>
  );
}
EOF

echo "→ app/[locale]/dashboard/page.tsx"
cat > "app/[locale]/dashboard/page.tsx" << 'EOF'
'use client';
import { useLiveQuery } from 'dexie-react-hooks';
import { useTranslations } from 'next-intl';
import { db } from '@/lib/db';
import { FileText, Edit3, CalendarClock, CheckCircle2, Target } from 'lucide-react';
import Link from 'next/link';
import { useParams } from 'next/navigation';

export default function DashboardPage() {
  const t = useTranslations('dashboard');
  const { locale } = useParams();

  const posts = useLiveQuery(() => db.posts.toArray(), [], []);
  const campaigns = useLiveQuery(
    () => db.campaigns.where('status').equals('active').toArray(),
    [],
    []
  );

  const stats = [
    { key: 'totalPosts', value: posts.length, icon: FileText, color: 'text-primary' },
    { key: 'drafts', value: posts.filter((p) => p.status === 'draft').length, icon: Edit3, color: 'text-warning' },
    { key: 'planned', value: posts.filter((p) => p.status === 'planned').length, icon: CalendarClock, color: 'text-accent' },
    { key: 'published', value: posts.filter((p) => p.status === 'published').length, icon: CheckCircle2, color: 'text-success' },
    { key: 'campaigns', value: campaigns.length, icon: Target, color: 'text-primary' },
  ];

  return (
    <div className="space-y-8">
      <div>
        <h1 className="text-2xl font-semibold">{t('title')}</h1>
        <p className="text-sm text-muted-foreground">
          Real local data from IndexedDB — no fake numbers.
        </p>
      </div>

      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-5">
        {stats.map(({ key, value, icon: Icon, color }) => (
          <div key={key} className="rounded-xl border bg-card p-5">
            <Icon className={`h-5 w-5 ${color}`} />
            <div className="mt-3 text-2xl font-semibold">{value}</div>
            <div className="text-sm text-muted-foreground">{t(key)}</div>
          </div>
        ))}
      </div>

      <div className="rounded-xl border bg-card p-6">
        <h2 className="mb-4 font-semibold">{t('quickActions')}</h2>
        <div className="flex flex-wrap gap-3">
          <Link href={`/${locale}/posts/new`} className="rounded-lg bg-primary px-4 py-2 text-sm font-medium text-primary-foreground hover:opacity-90">
            {t('newPost')}
          </Link>
          <Link href={`/${locale}/brand-kit`} className="rounded-lg border px-4 py-2 text-sm font-medium hover:bg-muted">
            {t('newBrand')}
          </Link>
          <Link href={`/${locale}/campaigns`} className="rounded-lg border px-4 py-2 text-sm font-medium hover:bg-muted">
            {t('newCampaign')}
          </Link>
        </div>
      </div>
    </div>
  );
}
EOF

echo ""
echo "✓ Barcha fayllar yaratildi."
echo ""
echo "Keyingi qadam: npm run dev"
