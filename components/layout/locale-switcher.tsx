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
