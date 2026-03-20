'use client'

import { useState, useEffect } from 'react'
import Link from 'next/link'
import { ChevronRight } from 'lucide-react'
import { createClient } from '@/lib/supabase/client'
import type { Location } from '@/lib/types'

export default function BrowseTree() {
  const [continents, setContinents] = useState<Location[]>([])
  const [expanded, setExpanded] = useState<Record<string, Location[]>>({})
  const [loading, setLoading] = useState<string | null>(null)

  useEffect(() => {
    const supabase = createClient()
    supabase
      .from('locations')
      .select('*')
      .eq('type', 'continent')
      .order('name')
      .then(({ data }) => setContinents(data || []))
  }, [])

  const expand = async (id: string) => {
    if (expanded[id]) {
      const next = { ...expanded }
      delete next[id]
      setExpanded(next)
      return
    }
    setLoading(id)
    const supabase = createClient()
    const { data } = await supabase
      .from('locations')
      .select('*')
      .eq('parent_id', id)
      .order('name')
    setExpanded((prev) => ({ ...prev, [id]: data || [] }))
    setLoading(null)
  }

  const renderNode = (loc: Location, depth: number = 0): React.ReactNode => {
    const isCity = loc.type === 'city'
    const isExpanded = !!expanded[loc.id]
    const children = expanded[loc.id] || []
    const isLoading = loading === loc.id

    return (
      <div key={loc.id} style={{ paddingLeft: depth * 16 }}>
        {isCity ? (
          <Link
            href={`/city/${loc.slug}`}
            className="flex items-center gap-1 py-1 text-blue-600 hover:text-blue-800 hover:underline text-sm"
          >
            {loc.name}
          </Link>
        ) : (
          <button
            onClick={() => expand(loc.id)}
            className="flex items-center gap-1 py-1 text-gray-700 hover:text-gray-900 text-sm w-full text-left"
          >
            <ChevronRight
              className={`w-3 h-3 text-gray-400 flex-shrink-0 transition-transform ${isExpanded ? 'rotate-90' : ''}`}
            />
            <span>{loc.name}</span>
            {isLoading && <span className="text-gray-400 text-xs ml-1">...</span>}
          </button>
        )}
        {isExpanded && children.map((child) => renderNode(child, depth + 1))}
      </div>
    )
  }

  return (
    <div className="font-mono text-sm">
      {continents.map((c) => renderNode(c))}
    </div>
  )
}
