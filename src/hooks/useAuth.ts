'use client'

import { useEffect, useState } from 'react'
import { useRouter } from 'next/navigation'
import type { User } from '@supabase/supabase-js'
import { createClient } from '@/lib/supabase/client'

interface UserWithRole extends User {
  role?: 'artisan' | 'buyer_local' | 'buyer_international' | 'admin'
  full_name?: string
}

export function useAuth() {
  const [user, setUser] = useState<UserWithRole | null>(null)
  const [loading, setLoading] = useState(true)
  const router = useRouter()
  const supabase = createClient()

  useEffect(() => {
    // Get initial session
    const getUser = async () => {
      try {
        const { data: { user: authUser } } = await supabase.auth.getUser()

        if (authUser) {
          // Fetch user details from users table
          const { data: userData } = await supabase
            .from('users')
            .select('role, full_name')
            .eq('auth_user_id', authUser.id)
            .single()

          setUser({
            ...authUser,
            role: userData?.role,
            full_name: userData?.full_name,
          })
        } else {
          setUser(null)
        }
      } catch (error) {
        console.error('Error fetching user:', error)
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    getUser()

    // Listen for auth changes
    const { data: { subscription } } = supabase.auth.onAuthStateChange(
      async (event, session) => {
        if (session?.user) {
          const { data: userData } = await supabase
            .from('users')
            .select('role, full_name')
            .eq('auth_user_id', session.user.id)
            .single()

          setUser({
            ...session.user,
            role: userData?.role,
            full_name: userData?.full_name,
          })
        } else {
          setUser(null)
        }
        setLoading(false)
      }
    )

    return () => {
      subscription.unsubscribe()
    }
  }, [supabase, router])

  const signOut = async () => {
    await supabase.auth.signOut()
    router.push('/sign-in')
    router.refresh()
  }

  return {
    user,
    loading,
    signOut,
    isArtisan: user?.role === 'artisan',
    isBuyer: user?.role === 'buyer_local' || user?.role === 'buyer_international',
    isAdmin: user?.role === 'admin',
  }
}
