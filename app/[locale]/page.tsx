import { getTranslations } from 'next-intl/server';
import Link from 'next/link';
import { SmmLogo } from '@/components/brand/logo';
import { LocaleSwitcher } from '@/components/layout/locale-switcher';
import { ThemeToggle } from '@/components/layout/theme-toggle';
import { ArrowRight, Calendar, Sparkles, BarChart3, Palette } from 'lucide-react';

export default async function LandingPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const t = await getTranslations();
  const features = [
    { icon: Calendar, key: 'calendar' },
    { icon: Sparkles, key: 'studio' },
    { icon: BarChart3, key: 'analytics' },
    { icon: Palette, key: 'brandKit' },
  ];

  return (
    <div className="min-h-screen bg-background text-foreground">
      <header className="sticky top-0 z-40 border-b bg-background/80 backdrop-blur">
        <div className="mx-auto flex max-w-7xl items-center justify-between px-6 py-4">
          <Link href={`/${locale}`} className="flex items-center gap-2">
            <SmmLogo size={32} />
            <span className="text-lg font-semibold">SMM AI</span>
          </Link>
          <div className="flex items-center gap-3">
            <LocaleSwitcher />
            <ThemeToggle />
            <Link
              href={`/${locale}/dashboard`}
              className="rounded-lg bg-primary px-4 py-2 text-sm font-medium text-primary-foreground hover:opacity-90 transition"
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
            href={`/${locale}/dashboard`}
            className="inline-flex items-center gap-2 rounded-lg bg-primary px-6 py-3 text-sm font-medium text-primary-foreground hover:opacity-90 transition"
          >
            {t('landing.primaryCta')} <ArrowRight className="h-4 w-4" />
          </Link>
          <Link
            href={`/${locale}/dashboard`}
            className="inline-flex items-center gap-2 rounded-lg border bg-card px-6 py-3 text-sm font-medium hover:bg-muted transition"
          >
            {t('landing.secondaryCta')}
          </Link>
        </div>
      </section>

      <section className="mx-auto max-w-6xl px-6 pb-24">
        <h2 className="mb-10 text-center text-2xl font-semibold">{t('landing.featuresTitle')}</h2>
        <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-4">
          {features.map(({ icon: Icon, key }) => (
            <div key={key} className="rounded-xl border bg-card p-6 hover:shadow-sm transition">
              <Icon className="mb-3 h-6 w-6 text-primary" />
              <div className="font-medium">{t(`nav.${key}`)}</div>
            </div>
          ))}
        </div>
      </section>

      <footer className="border-t py-10 text-center text-sm text-muted-foreground">
        <p>{t('landing.slogan')}</p>
        <p className="mt-2">© {new Date().getFullYear()} SMM AI. Frontend Demo.</p>
      </footer>
    </div>
  );
}
