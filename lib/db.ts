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
