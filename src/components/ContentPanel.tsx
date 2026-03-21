'use client'

import { useState, useEffect } from 'react'
import { RefreshCw } from 'lucide-react'
import type { Location, Topic, CityContent } from '@/lib/types'

interface Props {
  city: Location
  topics: Topic[]
  activeTopicSlug: string
  contentMap: Record<string, CityContent>
}

export default function ContentPanel({ city, topics, activeTopicSlug, contentMap }: Props) {
  const [generating, setGenerating] = useState(false)
  const [localContent, setLocalContent] = useState<string | null>(null)

  // Clear local content when topic changes
  useEffect(() => {
    setLocalContent(null)
  }, [activeTopicSlug])

  const topic = topics.find(t => t.slug === activeTopicSlug)
  const content = topic ? Object.values(contentMap).find(c => c.topic_id === topic.id) : null
  const displayContent = localContent || content?.content

  const generate = async () => {
    if (!topic) return
    setGenerating(true)
    setLocalContent(null)
    try {
      const res = await fetch('/api/generate', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ cityId: city.id, topicId: topic.id }),
      })
      const data = await res.json()
      setLocalContent(data.content)
    } finally {
      setGenerating(false)
    }
  }

  if (!topic || !topic.is_leaf) {
    return (
      <div className="text-gray-400 text-sm mt-8">
        Select a topic from the sidebar.
      </div>
    )
  }

  return (
    <div>
      <div className="flex items-start justify-between mb-6">
        <div>
          <p className="text-xs text-gray-400 uppercase tracking-wider mb-1">
            {city.name}
          </p>
          <h2 className="text-2xl font-semibold text-gray-900">{topic.name}</h2>
          {content && (
            <p className="text-xs text-gray-400 mt-1">
              Generated {new Date(content.generated_at).toLocaleDateString()} · v{content.version}
              {content.is_stale && <span className="text-amber-500 ml-2">· Stale</span>}
            </p>
          )}
        </div>
        <div className="flex items-center gap-2">
          <button
            onClick={generate}
            disabled={generating}
            className="flex items-center gap-1 text-xs text-blue-600 hover:text-blue-800 px-2 py-1 border border-blue-200 rounded disabled:opacity-50"
          >
            <RefreshCw className={`w-3 h-3 ${generating ? 'animate-spin' : ''}`} />
            {displayContent ? 'Regenerate' : 'Generate'}
          </button>
        </div>
      </div>

      {displayContent ? (
        <div className="prose prose-sm prose-gray max-w-none">
          <div className="whitespace-pre-wrap text-gray-700 leading-relaxed text-sm">
            {displayContent}
          </div>
        </div>
      ) : (
        <div className="border border-dashed border-gray-200 rounded-lg p-8 text-center">
          <p className="text-gray-400 text-sm mb-4">
            No content yet for <strong>{topic.name}</strong> in {city.name}.
          </p>
          <button
            onClick={generate}
            disabled={generating}
            className="px-4 py-2 bg-blue-600 text-white text-sm rounded-lg hover:bg-blue-700 disabled:opacity-50"
          >
            {generating ? 'Generating...' : 'Generate with AI'}
          </button>
        </div>
      )}
    </div>
  )
}
