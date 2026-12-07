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
