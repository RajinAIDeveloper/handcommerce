'use client'

import { useState } from 'react'
import Link from 'next/link'
import { useRouter } from 'next/navigation'
import { useForm } from 'react-hook-form'
import { zodResolver } from '@hookform/resolvers/zod'
import * as z from 'zod'
import { toast } from 'sonner'
import { Loader2, UserCircle, ShoppingBag } from 'lucide-react'

import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Card, CardContent, CardDescription, CardFooter, CardHeader, CardTitle } from '@/components/ui/card'
import { createClient } from '@/lib/supabase/client'
import { cn } from '@/lib/utils/cn'

const signUpSchema = z.object({
  fullName: z.string().min(2, 'Full name must be at least 2 characters'),
  email: z.string().email('Please enter a valid email address'),
  phone: z.string().min(11, 'Please enter a valid phone number').optional().or(z.literal('')),
  password: z.string().min(6, 'Password must be at least 6 characters'),
  confirmPassword: z.string(),
  role: z.enum(['artisan', 'buyer_local']),
}).refine((data) => data.password === data.confirmPassword, {
  message: "Passwords don't match",
  path: ['confirmPassword'],
})

type SignUpFormData = z.infer<typeof signUpSchema>

export default function SignUpPage() {
  const router = useRouter()
  const [isLoading, setIsLoading] = useState(false)
  const [selectedRole, setSelectedRole] = useState<'artisan' | 'buyer_local'>('buyer_local')
  const supabase = createClient()

  const {
    register,
    handleSubmit,
    formState: { errors },
    setValue,
  } = useForm<SignUpFormData>({
    resolver: zodResolver(signUpSchema),
    defaultValues: {
      role: 'buyer_local',
    },
  })

  const onSubmit = async (data: SignUpFormData) => {
    try {
      setIsLoading(true)

      // Sign up with Supabase Auth
      const { data: authData, error: signUpError } = await supabase.auth.signUp({
        email: data.email,
        password: data.password,
        options: {
          data: {
            full_name: data.fullName,
            role: data.role,
            phone: data.phone || null,
          },
        },
      })

      if (signUpError) {
        throw signUpError
      }

      if (authData.user) {
        // Insert user into users table
        const { error: insertError } = await supabase
          .from('users')
          .insert({
            auth_user_id: authData.user.id,
            full_name: data.fullName,
            email: data.email,
            phone: data.phone || null,
            role: data.role,
          })

        if (insertError) {
          throw insertError
        }

        toast.success('Account created successfully! Please check your email to verify.')
        router.push('/sign-in')
      }
    } catch (error: any) {
      toast.error(error.message || 'Failed to create account')
    } finally {
      setIsLoading(false)
    }
  }

  const handleRoleSelect = (role: 'artisan' | 'buyer_local') => {
    setSelectedRole(role)
    setValue('role', role)
  }

  return (
    <Card className="w-full max-w-2xl">
      <CardHeader className="space-y-1">
        <CardTitle className="text-2xl font-bold">Create an Account</CardTitle>
        <CardDescription>
          Join CraftBangla as an artisan or buyer
        </CardDescription>
      </CardHeader>
      <CardContent>
        <form onSubmit={handleSubmit(onSubmit)} className="space-y-6">
          {/* Role Selection */}
          <div className="space-y-2">
            <Label>I want to join as</Label>
            <div className="grid grid-cols-2 gap-4">
              <button
                type="button"
                onClick={() => handleRoleSelect('buyer_local')}
                className={cn(
                  'flex flex-col items-center justify-center gap-2 rounded-lg border-2 p-6 transition-colors hover:border-primary-300',
                  selectedRole === 'buyer_local'
                    ? 'border-primary-600 bg-primary-50'
                    : 'border-gray-200'
                )}
              >
                <ShoppingBag className={cn(
                  'h-8 w-8',
                  selectedRole === 'buyer_local' ? 'text-primary-600' : 'text-gray-400'
                )} />
                <div className="text-center">
                  <p className="font-semibold">Buyer</p>
                  <p className="text-sm text-gray-600">Discover & purchase crafts</p>
                </div>
              </button>

              <button
                type="button"
                onClick={() => handleRoleSelect('artisan')}
                className={cn(
                  'flex flex-col items-center justify-center gap-2 rounded-lg border-2 p-6 transition-colors hover:border-primary-300',
                  selectedRole === 'artisan'
                    ? 'border-primary-600 bg-primary-50'
                    : 'border-gray-200'
                )}
              >
                <UserCircle className={cn(
                  'h-8 w-8',
                  selectedRole === 'artisan' ? 'text-primary-600' : 'text-gray-400'
                )} />
                <div className="text-center">
                  <p className="font-semibold">Artisan</p>
                  <p className="text-sm text-gray-600">Sell your handmade crafts</p>
                </div>
              </button>
            </div>
          </div>

          {/* Form Fields */}
          <div className="grid gap-4 md:grid-cols-2">
            <div className="space-y-2">
              <Label htmlFor="fullName">Full Name *</Label>
              <Input
                id="fullName"
                placeholder="John Doe"
                {...register('fullName')}
                disabled={isLoading}
              />
              {errors.fullName && (
                <p className="text-sm text-destructive">{errors.fullName.message}</p>
              )}
            </div>

            <div className="space-y-2">
              <Label htmlFor="phone">Phone Number (Optional)</Label>
              <Input
                id="phone"
                type="tel"
                placeholder="01712345678"
                {...register('phone')}
                disabled={isLoading}
              />
              {errors.phone && (
                <p className="text-sm text-destructive">{errors.phone.message}</p>
              )}
            </div>
          </div>

          <div className="space-y-2">
            <Label htmlFor="email">Email *</Label>
            <Input
              id="email"
              type="email"
              placeholder="your@email.com"
              {...register('email')}
              disabled={isLoading}
            />
            {errors.email && (
              <p className="text-sm text-destructive">{errors.email.message}</p>
            )}
          </div>

          <div className="grid gap-4 md:grid-cols-2">
            <div className="space-y-2">
              <Label htmlFor="password">Password *</Label>
              <Input
                id="password"
                type="password"
                placeholder="••••••••"
                {...register('password')}
                disabled={isLoading}
              />
              {errors.password && (
                <p className="text-sm text-destructive">{errors.password.message}</p>
              )}
            </div>

            <div className="space-y-2">
              <Label htmlFor="confirmPassword">Confirm Password *</Label>
              <Input
                id="confirmPassword"
                type="password"
                placeholder="••••••••"
                {...register('confirmPassword')}
                disabled={isLoading}
              />
              {errors.confirmPassword && (
                <p className="text-sm text-destructive">{errors.confirmPassword.message}</p>
              )}
            </div>
          </div>

          <Button type="submit" className="w-full" disabled={isLoading}>
            {isLoading ? (
              <>
                <Loader2 className="mr-2 h-4 w-4 animate-spin" />
                Creating account...
              </>
            ) : (
              'Create Account'
            )}
          </Button>
        </form>
      </CardContent>
      <CardFooter className="flex flex-col space-y-4">
        <div className="text-sm text-center text-gray-600">
          Already have an account?{' '}
          <Link href="/sign-in" className="text-primary-600 hover:underline font-medium">
            Sign in
          </Link>
        </div>
      </CardFooter>
    </Card>
  )
}
