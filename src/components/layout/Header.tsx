'use client'

import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { Sparkles, Menu, User, LogOut, Package, ShoppingBag } from 'lucide-react'

import { Button } from '@/components/ui/button'
import { useAuth } from '@/hooks/useAuth'
import { cn } from '@/lib/utils/cn'

export function Header() {
  const pathname = usePathname()
  const { user, loading, signOut, isArtisan, isBuyer } = useAuth()

  const navLinks = [
    { href: '/', label: 'Home' },
    { href: '/explore', label: 'Explore' },
    { href: '/categories', label: 'Categories' },
    { href: '/stories', label: 'Stories' },
  ]

  return (
    <header className="sticky top-0 z-50 w-full border-b bg-white/95 backdrop-blur supports-[backdrop-filter]:bg-white/60">
      <div className="craft-container">
        <div className="flex h-16 items-center justify-between">
          {/* Logo */}
          <Link href="/" className="inline-flex items-center gap-2">
            <Sparkles className="h-6 w-6 text-primary-600" />
            <span className="text-xl font-bold text-gray-900">CraftBangla</span>
          </Link>

          {/* Desktop Navigation */}
          <nav className="hidden md:flex items-center gap-6">
            {navLinks.map((link) => (
              <Link
                key={link.href}
                href={link.href}
                className={cn(
                  'text-sm font-medium transition-colors hover:text-primary-600',
                  pathname === link.href ? 'text-primary-600' : 'text-gray-600'
                )}
              >
                {link.label}
              </Link>
            ))}
          </nav>

          {/* User Actions */}
          <div className="flex items-center gap-4">
            {loading ? (
              <div className="h-9 w-24 animate-pulse rounded-md bg-gray-200" />
            ) : user ? (
              <div className="flex items-center gap-3">
                {/* Dashboard Link */}
                {isArtisan && (
                  <Link href="/artisan/dashboard">
                    <Button variant="ghost" size="sm">
                      <Package className="h-4 w-4 mr-2" />
                      Dashboard
                    </Button>
                  </Link>
                )}
                {isBuyer && (
                  <Link href="/buyer/orders">
                    <Button variant="ghost" size="sm">
                      <ShoppingBag className="h-4 w-4 mr-2" />
                      My Orders
                    </Button>
                  </Link>
                )}

                {/* User Menu */}
                <div className="flex items-center gap-2">
                  <div className="hidden md:block text-sm">
                    <p className="font-medium text-gray-900">{user.full_name || 'User'}</p>
                    <p className="text-xs text-gray-500 capitalize">{user.role?.replace('_', ' ')}</p>
                  </div>
                  <Button variant="ghost" size="sm" onClick={signOut}>
                    <LogOut className="h-4 w-4" />
                  </Button>
                </div>
              </div>
            ) : (
              <div className="flex items-center gap-3">
                <Link href="/sign-in">
                  <Button variant="ghost" size="sm">
                    Sign In
                  </Button>
                </Link>
                <Link href="/sign-up">
                  <Button size="sm">
                    Get Started
                  </Button>
                </Link>
              </div>
            )}
          </div>

          {/* Mobile Menu Button */}
          <Button variant="ghost" size="icon" className="md:hidden">
            <Menu className="h-5 w-5" />
          </Button>
        </div>
      </div>
    </header>
  )
}
