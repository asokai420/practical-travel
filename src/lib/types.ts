export interface Location {
  id: string
  name: string
  slug: string
  type: 'continent' | 'country' | 'state' | 'city'
  parent_id: string | null
  lat: number | null
  lng: number | null
  created_at: string
}

export interface Topic {
  id: string
  slug: string
  name: string
  parent_id: string | null
  display_order: number
  is_leaf: boolean
  ai_prompt: string | null
  brevity_cap: number
  created_at: string
  children?: Topic[]
}

export interface CityContent {
  id: string
  city_id: string
  topic_id: string
  content: string
  generated_at: string
  generation_source: string
  version: number
  is_stale: boolean
  stale_reason: string | null
}

export interface ContentFlag {
  id: string
  content_id: string
  reason: 'outdated' | 'wrong' | 'incomplete'
  note: string | null
  created_at: string
}
