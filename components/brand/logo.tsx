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
