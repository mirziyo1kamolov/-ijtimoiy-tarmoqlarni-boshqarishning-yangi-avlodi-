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
