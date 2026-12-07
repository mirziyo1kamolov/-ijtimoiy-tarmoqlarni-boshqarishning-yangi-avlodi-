import createMiddleware from 'next-intl/middleware';

export const locales = ['uz', 'ru', 'en'] as const;

export default createMiddleware({
  locales,
  defaultLocale: 'uz',
  localePrefix: 'always',
});

export const config = {
  matcher: ['/((?!api|_next|_vercel|.*\\..*).*)'],
};
