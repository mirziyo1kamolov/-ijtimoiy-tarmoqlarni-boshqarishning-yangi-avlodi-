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
