'use client'

import { useState } from 'react'
import { Zap } from 'lucide-react'

interface Props {
  cityId: string
  cityName: string
}

export default function GenerateAllButton({ cityId, cityName }: Props) {
  const [status, setStatus] = useState<'idle' | 'running' | 'done' | 'error'>('idle')
  const [progress, setProgress] = useState('')

  const generateAll = async () => {
    setStatus('running')
    setProgress('Generating all topics...')
    try {
      const res = await fetch('/api/generate-all', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ cityId }),
      })
      const data = await res.json()
      setStatus('done')
      setProgress(`Done — ${data.succeeded}/${data.total} topics generated. Refresh to see.`)
    } catch {
      setStatus('error')
      setProgress('Something went wrong.')
    }
  }

  return (
    <div className="flex items-center gap-2">
      {progress && (
        <span className="text-xs text-gray-500">{progress}</span>
      )}
      <button
        onClick={generateAll}
        disabled={status === 'running'}
        className="flex items-center gap-1 text-xs text-emerald-600 hover:text-emerald-800 px-2 py-1 border border-emerald-200 rounded disabled:opacity-50"
      >
        <Zap className={`w-3 h-3 ${status === 'running' ? 'animate-pulse' : ''}`} />
        {status === 'running' ? 'Generating...' : `Generate All`}
      </button>
    </div>
  )
}
