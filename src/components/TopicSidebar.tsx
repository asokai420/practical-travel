'use client'

import Link from 'next/link'
import { ChevronRight } from 'lucide-react'
import { useState } from 'react'
import type { Topic, CityContent } from '@/lib/types'

interface Props {
  topics: Topic[]
  citySlug: string
  activeSlug: string
  contentMap: Record<string, CityContent>
}

export default function TopicSidebar({ topics, citySlug, activeSlug, contentMap }: Props) {
  const [expanded, setExpanded] = useState<Record<string, boolean>>({
    stats: true,
    transport: true,
  })

  const roots = topics.filter(t => !t.parent_id)
  const childrenOf = (id: string) => topics.filter(t => t.parent_id === id)

  const toggle = (slug: string) => {
    setExpanded(prev => ({ ...prev, [slug]: !prev[slug] }))
  }

  const renderTopic = (topic: Topic, depth: number = 0): React.ReactNode => {
    const children = childrenOf(topic.id)
    const isActive = topic.slug === activeSlug
    const isExpanded = expanded[topic.slug]
    const topicContent = Object.values(contentMap).find(c => c.topic_id === topic.id)
    const hasContent = !!topicContent

    if (topic.is_leaf) {
      return (
        <Link
          key={topic.id}
          href={`/city/${citySlug}?topic=${topic.slug}`}
          className={`flex items-center gap-2 py-1 px-2 rounded text-sm transition-colors ${
            isActive
              ? 'bg-blue-50 text-blue-700 font-medium'
              : 'text-gray-600 hover:text-gray-900 hover:bg-gray-50'
          }`}
          style={{ paddingLeft: 8 + depth * 12 }}
        >
          <span className={`w-1.5 h-1.5 rounded-full flex-shrink-0 ${hasContent ? 'bg-green-400' : 'bg-gray-200'}`} />
          {topic.name}
        </Link>
      )
    }

    return (
      <div key={topic.id}>
        <button
          onClick={() => toggle(topic.slug)}
          className="flex items-center gap-1 w-full py-1 px-2 text-xs font-semibold uppercase tracking-wider text-gray-400 hover:text-gray-600"
          style={{ paddingLeft: 8 + depth * 12 }}
        >
          <ChevronRight className={`w-3 h-3 flex-shrink-0 transition-transform ${isExpanded ? 'rotate-90' : ''}`} />
          {topic.name}
        </button>
        {isExpanded && children.map(child => renderTopic(child, depth + 1))}
      </div>
    )
  }

  return (
    <aside className="w-56 flex-shrink-0 border-r border-gray-200 py-6 sticky top-14 self-start max-h-[calc(100vh-56px)] overflow-y-auto">
      <nav className="space-y-0.5">
        {roots.map(t => renderTopic(t))}
      </nav>
    </aside>
  )
}
