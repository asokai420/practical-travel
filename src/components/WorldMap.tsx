'use client'

import { useState, useEffect } from 'react'
import { ComposableMap, Geographies, Geography, Marker } from 'react-simple-maps'
import { useRouter } from 'next/navigation'
import { createClient } from '@/lib/supabase/client'
import type { Location } from '@/lib/types'

const GEO_URL = 'https://cdn.jsdelivr.net/npm/world-atlas@2/countries-110m.json'

export default function WorldMap() {
  const [cities, setCities] = useState<Location[]>([])
  const [hovered, setHovered] = useState<string | null>(null)
  const router = useRouter()

  useEffect(() => {
    const supabase = createClient()
    supabase
      .from('locations')
      .select('*')
      .eq('type', 'city')
      .not('lat', 'is', null)
      .then(({ data }) => setCities(data || []))
  }, [])

  return (
    <div className="w-full border border-gray-200 rounded-lg overflow-hidden bg-gray-50">
      <ComposableMap
        projection="geoNaturalEarth1"
        style={{ width: '100%', height: 'auto' }}
      >
        <Geographies geography={GEO_URL}>
          {({ geographies }) =>
            geographies.map((geo) => (
              <Geography
                key={geo.rsmKey}
                geography={geo}
                fill="#e5e7eb"
                stroke="#d1d5db"
                strokeWidth={0.5}
                style={{
                  default: { outline: 'none' },
                  hover: { fill: '#d1d5db', outline: 'none' },
                  pressed: { outline: 'none' },
                }}
              />
            ))
          }
        </Geographies>
        {cities.map((city) => (
          <Marker
            key={city.id}
            coordinates={[city.lng as number, city.lat as number]}
            onClick={() => router.push(`/city/${city.slug}`)}
            onMouseEnter={() => setHovered(city.id)}
            onMouseLeave={() => setHovered(null)}
          >
            <circle
              r={hovered === city.id ? 7 : 5}
              fill={hovered === city.id ? '#2563eb' : '#3b82f6'}
              stroke="#ffffff"
              strokeWidth={1.5}
              style={{ cursor: 'pointer', transition: 'r 0.15s' }}
            />
            {hovered === city.id && (
              <text
                textAnchor="middle"
                y={-10}
                style={{
                  fontSize: '10px',
                  fontFamily: 'sans-serif',
                  fill: '#1e3a8a',
                  fontWeight: 600,
                  pointerEvents: 'none',
                }}
              >
                {city.name}
              </text>
            )}
          </Marker>
        ))}
      </ComposableMap>
    </div>
  )
}
