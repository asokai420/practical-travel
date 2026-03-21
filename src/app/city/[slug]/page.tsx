import { notFound } from 'next/navigation'
import { createClient } from '@/lib/supabase/server'
import TopicSidebar from '@/components/TopicSidebar'
import ContentPanel from '@/components/ContentPanel'
import GenerateAllButton from '@/components/GenerateAllButton'
import Link from 'next/link'
import { ChevronLeft } from 'lucide-react'

export const dynamic = 'force-dynamic'

interface Props {
  params: Promise<{ slug: string }>
  searchParams: Promise<{ topic?: string }>
}

export default async function CityPage({ params, searchParams }: Props) {
  const { slug } = await params
  const { topic: topicParam } = await searchParams
  const supabase = await createClient()

  const { data: city } = await supabase
    .from('locations')
    .select('*')
    .eq('slug', slug)
    .eq('type', 'city')
    .single()

  if (!city) notFound()

  const { data: topics } = await supabase
    .from('topics')
    .select('*')
    .order('display_order')

  const { data: content } = await supabase
    .from('city_content')
    .select('*')
    .eq('city_id', city.id)

  const activeTopicSlug = topicParam || 'stats.overview'
  const contentMap = Object.fromEntries((content || []).map(c => [c.topic_id, c]))

  return (
    <div className="min-h-screen bg-white">
      <header className="border-b border-gray-200 sticky top-0 bg-white z-10">
        <div className="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
          <div className="flex items-center gap-4">
            <Link href="/" className="text-gray-400 hover:text-gray-600">
              <ChevronLeft className="w-5 h-5" />
            </Link>
            <div>
              <h1 className="text-lg font-semibold text-gray-900">{city.name}</h1>
              <p className="text-xs text-gray-500">Practical Travel</p>
            </div>
          </div>
          <GenerateAllButton cityId={city.id} cityName={city.name} />
        </div>
      </header>

      <div className="max-w-6xl mx-auto flex">
        <TopicSidebar
          topics={topics || []}
          citySlug={slug}
          activeSlug={activeTopicSlug}
          contentMap={contentMap}
        />
        <main className="flex-1 px-8 py-6 min-h-screen">
          <ContentPanel
            city={city}
            topics={topics || []}
            activeTopicSlug={activeTopicSlug}
            contentMap={contentMap}
          />
        </main>
      </div>
    </div>
  )
}
