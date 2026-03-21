import CitySearch from '@/components/CitySearch'
import BrowseTree from '@/components/BrowseTree'
import WorldMap from '@/components/WorldMap'

export default function HomePage() {
  return (
    <div className="min-h-screen bg-white">
      <header className="border-b border-gray-200">
        <div className="max-w-4xl mx-auto px-4 py-4 flex items-center justify-between">
          <div>
            <h1 className="text-xl font-semibold text-gray-900 tracking-tight">
              Practical Travel
            </h1>
            <p className="text-sm text-gray-500">City quick facts. No fluff.</p>
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto px-4 py-12">
        {/* Search */}
        <div className="mb-12">
          <CitySearch />
        </div>

        {/* Map */}
        <div className="mb-12">
          <h2 className="text-sm font-medium text-gray-500 uppercase tracking-wider mb-4">
            Map
          </h2>
          <WorldMap />
        </div>

        {/* Browse tree */}
        <div>
          <h2 className="text-sm font-medium text-gray-500 uppercase tracking-wider mb-4">
            Browse
          </h2>
          <BrowseTree />
        </div>
      </main>
    </div>
  )
}
