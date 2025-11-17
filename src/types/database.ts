/**
 * Database types
 * This file will be auto-generated from Supabase CLI using:
 * npx supabase gen types typescript --local > src/types/database.ts
 *
 * For now, we have a placeholder structure
 */

export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      users: {
        Row: {
          id: string
          auth_user_id: string | null
          role: 'artisan' | 'buyer_local' | 'buyer_international' | 'admin'
          full_name: string
          email: string | null
          phone: string | null
          country: string | null
          is_active: boolean
          is_verified: boolean
          created_at: string
          updated_at: string
        }
        Insert: Omit<Database['public']['Tables']['users']['Row'], 'id' | 'created_at' | 'updated_at'>
        Update: Partial<Database['public']['Tables']['users']['Insert']>
      }
      // Add more tables as they are created
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      user_role: 'artisan' | 'buyer_local' | 'buyer_international' | 'admin'
    }
  }
}
