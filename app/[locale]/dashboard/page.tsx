import { getTranslations } from 'next-intl/server';
import Link from 'next/link';

export default async function DashboardPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const t = await getTranslations('dashboard');
  const tCommon = await getTranslations('common');

  return (
    <div className="min-h-screen bg-background p-8">
      <div className="mx-auto max-w-6xl space-y-8">
        <div className="flex items-center justify-between">
          <div>
            <h1 className="text-2xl font-semibold">{t('title')}</h1>
            <p className="text-sm text-muted-foreground mt-1">
              {tCommon('language')}: {locale.toUpperCase()}
            </p>
          </div>
          <Link href={`/${locale}`} className="text-sm font-medium text-primary hover:underline">
            ← Orqaga
          </Link>
        </div>

        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          {['totalPosts', 'drafts', 'planned', 'published'].map((key) => (
            <div key={key} className="rounded-xl border bg-card p-5">
              <div className="text-2xl font-semibold">0</div>
              <div className="text-sm text-muted-foreground">{t(key)}</div>
            </div>
          ))}
        </div>

        <div className="rounded-xl border bg-card p-6">
          <h2 className="mb-4 font-semibold">{t('quickActions')}</h2>
          <div className="flex flex-wrap gap-3">
            <button className="rounded-lg bg-primary px-4 py-2 text-sm font-medium text-primary-foreground hover:opacity-90 transition">
              {t('newPost')}
            </button>
            <button className="rounded-lg border px-4 py-2 text-sm font-medium hover:bg-muted transition">
              {t('newBrand')}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
