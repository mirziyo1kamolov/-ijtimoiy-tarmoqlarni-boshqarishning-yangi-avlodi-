import Link from 'next/link';
import { getTranslations } from 'next-intl/server';
import { ArrowLeft } from 'lucide-react';
import { Sidebar } from '@/components/layout/sidebar';

export default async function SectionPage({
  params,
}: {
  params: Promise<{ locale: string; section: string }>;
}) {
  const { locale, section } = await params;
  const t = await getTranslations('nav');
  const labels: Record<string, string> = {
    calendar: t('calendar'),
    posts: t('posts'),
    'content-studio': t('studio'),
    ideas: t('ideas'),
    hashtags: t('hashtags'),
    campaigns: t('campaigns'),
    analytics: t('analytics'),
    'brand-kit': t('brandKit'),
    media: t('media'),
    platforms: t('platforms'),
    reports: t('reports'),
    settings: t('settings'),
  };
  const title = labels[section] ?? section;

  return (
    <div className="flex min-h-screen bg-background">
      <Sidebar />
      <main className="min-w-0 flex-1 p-6 md:p-8">
        <div className="mx-auto max-w-6xl">
          <div className="mb-8 flex items-center justify-between">
            <div>
              <p className="text-sm text-muted-foreground">SMM AI</p>
              <h1 className="mt-1 text-2xl font-semibold">{title}</h1>
            </div>
            <Link
              href={`/${locale}/dashboard`}
              className="inline-flex items-center gap-2 rounded-lg border bg-card px-3 py-2 text-sm hover:bg-muted"
            >
              <ArrowLeft className="h-4 w-4" />
              {locale === 'ru' ? 'Назад' : locale === 'uz' ? 'Orqaga' : 'Back'}
            </Link>
          </div>
          <div className="grid min-h-72 place-items-center rounded-xl border bg-card p-8 text-center">
            <div>
              <h2 className="text-xl font-semibold">{title}</h2>
              <p className="mt-2 text-sm text-muted-foreground">
                {locale === 'ru'
                  ? 'Этот раздел готов к подключению данных.'
                  : locale === 'uz'
                    ? 'Bu bo‘lim ma’lumotlar bilan to‘ldirishga tayyor.'
                    : 'This section is ready to connect data.'}
              </p>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
