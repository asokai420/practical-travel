import { NextRequest, NextResponse } from 'next/server'
import Anthropic from '@anthropic-ai/sdk'
import { createClient } from '@supabase/supabase-js'

export async function POST(req: NextRequest) {
  const anthropic = new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY })

  const supabase = createClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY!
  )

  const { cityId, topicId } = await req.json()

  const [{ data: city }, { data: topic }] = await Promise.all([
    supabase.from('locations').select('*').eq('id', cityId).single(),
    supabase.from('topics').select('*').eq('id', topicId).single(),
  ])

  if (!city || !topic) {
    return NextResponse.json({ error: 'City or topic not found' }, { status: 404 })
  }

  if (!topic.is_leaf || !topic.ai_prompt) {
    return NextResponse.json({ error: 'Topic is not a leaf node' }, { status: 400 })
  }

  const systemPrompt = `You are generating content for the Practical Travel website.
Rules:
- Maximum ${topic.brevity_cap} bullet points or short paragraphs
- Facts only — no opinions, no recommendations, no filler
- No generic statements like "Paris is the city of love"
- Be specific and accurate — name metro lines, prices, apps by name
- If something does not apply to this city, say so briefly rather than leaving it empty
- Format: plain text with bullet points using the • character. No markdown headers.
- Be concise. Every word must earn its place.`

  const userPrompt = `Generate content for the "${topic.name}" section of the Practical Travel page for ${city.name}.

Section guidance: ${topic.ai_prompt}

Output only the content. No intro, no title, no meta-commentary.`

  const message = await anthropic.messages.create({
    model: 'claude-opus-4-5',
    max_tokens: 1024,
    messages: [{ role: 'user', content: userPrompt }],
    system: systemPrompt,
  })

  const content = (message.content[0] as { type: string; text: string }).text

  const { data: existing } = await supabase
    .from('city_content')
    .select('id, version')
    .eq('city_id', cityId)
    .eq('topic_id', topicId)
    .single()

  await supabase.from('city_content').upsert({
    ...(existing ? { id: existing.id } : {}),
    city_id: cityId,
    topic_id: topicId,
    content,
    generated_at: new Date().toISOString(),
    generation_source: 'ai',
    version: existing ? existing.version + 1 : 1,
    is_stale: false,
    stale_reason: null,
  })

  return NextResponse.json({ content })
}
