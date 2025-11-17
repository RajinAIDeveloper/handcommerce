import Link from 'next/link'
import { ArrowRight, Sparkles, Globe, Heart } from 'lucide-react'

export default function HomePage() {
  return (
    <div className="min-h-screen bg-gradient-to-b from-green-50 to-white">
      {/* Hero Section */}
      <div className="craft-container py-20">
        <div className="text-center max-w-4xl mx-auto">
          <div className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-primary-100 text-primary-800 text-sm font-medium mb-6">
            <Sparkles className="h-4 w-4" />
            <span>Empowering 73,500+ Bangladeshi Artisans</span>
          </div>

          <h1 className="text-5xl md:text-6xl font-bold text-gray-900 mb-6">
            Global Marketplace for
            <span className="text-primary-600"> Bangladeshi</span>
            <br />
            Handmade Crafts
          </h1>

          <p className="text-xl text-gray-600 mb-8 max-w-2xl mx-auto">
            Discover authentic Nokshi Katha, jute products, leather goods, and more.
            85% of earnings go directly to artisans. Fair trade, transparent pricing.
          </p>

          <div className="flex items-center justify-center gap-4 mb-12">
            <Link
              href="/explore"
              className="craft-button-primary craft-focus-ring"
            >
              Explore Products
              <ArrowRight className="h-5 w-5" />
            </Link>
            <Link
              href="/sign-up"
              className="inline-flex items-center gap-2 rounded-full px-6 py-3 text-sm font-medium border-2 border-primary-600 text-primary-600 hover:bg-primary-50 transition-colors craft-focus-ring"
            >
              Become an Artisan
            </Link>
          </div>

          {/* Features */}
          <div className="grid md:grid-cols-3 gap-8 mt-16">
            <div className="text-center">
              <div className="inline-flex items-center justify-center w-12 h-12 rounded-full bg-primary-100 text-primary-600 mb-4">
                <Heart className="h-6 w-6" />
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Fair Trade</h3>
              <p className="text-gray-600 text-sm">
                85% of earnings go directly to artisans. Transparent pricing breakdown on every order.
              </p>
            </div>

            <div className="text-center">
              <div className="inline-flex items-center justify-center w-12 h-12 rounded-full bg-secondary-100 text-secondary-600 mb-4">
                <Globe className="h-6 w-6" />
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Global Reach</h3>
              <p className="text-gray-600 text-sm">
                Ship worldwide with DHL/FedEx. Multi-currency support (BDT, USD, EUR, GBP).
              </p>
            </div>

            <div className="text-center">
              <div className="inline-flex items-center justify-center w-12 h-12 rounded-full bg-green-100 text-green-600 mb-4">
                <Sparkles className="h-6 w-6" />
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Authentic Crafts</h3>
              <p className="text-gray-600 text-sm">
                Verified artisans, handmade products, rich heritage stories. No fake crafts.
              </p>
            </div>
          </div>
        </div>
      </div>

      {/* Status Badge */}
      <div className="fixed bottom-4 right-4 craft-card py-2 px-4">
        <p className="text-sm text-gray-600">
          <span className="inline-block w-2 h-2 rounded-full bg-green-500 mr-2"></span>
          CraftBangla Platform v0.1 (Development)
        </p>
      </div>
    </div>
  )
}
