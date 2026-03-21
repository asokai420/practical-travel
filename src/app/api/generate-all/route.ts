import { NextRequest, NextResponse } from 'next/server'
import Anthropic from '@anthropic-ai/sdk'
import { createClient } from '@supabase/supabase-js'

const anthropic = new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY })

const supabase = createClient(
  process.env.NEXT_PUBLIC_SUPABASE_URL!,
  process.env.SUPABASE_SERVICE_ROLE_KEY!
)

async function generateOne(cityId: string, cityName: string, topic: { id: string; name: string; ai_prompt: string; brevity_cap: number }) {
  const systemPrompt = `You are generating content for the Practical Travel website.
Rules:
- Maximum ${topic.brevity_cap} bullet points or short paragraphs
- Facts only — no opinions, no recommendations, no filler
- No generic statements like "Paris is the city of love"
- Be specific and accurate — name metro lines, prices, apps by name
- If something does not apply to this city, say so briefly rather than leaving it empty
- Format: plain text with bullet points using the • character. No markdown headers.
- Be concise. Every word must earn its place.`

  const userPrompt = `Generate content for the "${topic.name}" section of the Practical Travel page for ${cityName}.

Section guidance: ${topic.ai_prompt}

Output only the content. No intro, no title, no meta-commentary.`

  const message = await anthropic.messages.create({
    model: 'claude-haiku-4-5',
    max_tokens: 1024,
    messages: [{ role: 'user', content: userPrompt }],
    system: systemPrompt,
  })

  const content = (message.content[0] as { type: string; text: string }).text

  const { data: existing } = await supabase
    .from('city_content')
    .select('id, version')
    .eq('city_id', cityId)
    .eq('topic_id', topic.id)
    .single()

  await supabase.from('city_content').upsert({
    ...(existing ? { id: existing.id } : {}),
    city_id: cityId,
    topic_id: topic.id,
    content,
    generated_at: new Date().toISOString(),
    generation_source: 'ai',
    version: existing ? existing.version + 1 : 1,
    is_stale: false,
    stale_reason: null,
  })

  return { topicId: topic.id, content }
}

export async function POST(req: NextRequest) {
  const { cityId } = await req.json()

  const { data: city } = await supabase
    .from('locations')
    .select('*')
    .eq('id', cityId)
    .single()

  if (!city) {
    return NextResponse.json({ error: 'City not found' }, { status: 404 })
  }

  const { data: topics } = await supabase
    .from('topics')
    .select('*')
    .eq('is_leaf', true)
    .not('ai_prompt', 'is', null)

  if (!topics || topics.length === 0) {
    return NextResponse.json({ error: 'No topics found' }, { status: 404 })
  }

  // Process in batches of 5 to avoid rate limits
  const results = []
  const batchSize = 5
  for (let i = 0; i < topics.length; i += batchSize) {
    const batch = topics.slice(i, i + batchSize)
    const batchResults = await Promise.allSettled(
      batch.map(topic => generateOne(cityId, city.name, topic))
    )
    results.push(...batchResults)
    // Small delay between batches
    if (i + batchSize < topics.length) {
      await new Promise(resolve => setTimeout(resolve, 500))
    }
  }

  const succeeded = results.filter(r => r.status === 'fulfilled').length
  const failed = results.filter(r => r.status === 'rejected').length

  return NextResponse.json({ succeeded, failed, total: topics.length })
}
