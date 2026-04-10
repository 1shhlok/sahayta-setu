export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  public: {
    Tables: {
      newsletters: {
        Row: {
          content: string | null
          created_at: string
          id: string
          letter_image_url: string | null
          published_at: string
          title: string
          updated_at: string
        }
        Insert: {
          content?: string | null
          created_at?: string
          id?: string
          letter_image_url?: string | null
          published_at?: string
          title: string
          updated_at?: string
        }
        Update: {
          content?: string | null
          created_at?: string
          id?: string
          letter_image_url?: string | null
          published_at?: string
          title?: string
          updated_at?: string
        }
        Relationships: []
      }
      profiles: {
        Row: {
          id: string
          email: string | null
          full_name: string | null
          avatar_url: string | null
          role: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id: string
          email?: string | null
          full_name?: string | null
          avatar_url?: string | null
          role?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          email?: string | null
          full_name?: string | null
          avatar_url?: string | null
          role?: string | null
          created_at?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "profiles_id_fkey"
            columns: ["id"]
            isOneToOne: true
            referencedRelation: "users"
            referencedColumns: ["id"]
          }
        ]
      }
      schemes: {
        Row: {
          id: string
          name: string
          category: string
          description: string | null
          eligibility: string | null
          benefits: string | null
          documents: string | null
          application_process: string | null
          official_link: string | null
          ministry: string | null
          state_or_central: string | null
          tags: string[] | null
          featured: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          name: string
          category: string
          description?: string | null
          eligibility?: string | null
          benefits?: string | null
          documents?: string | null
          application_process?: string | null
          official_link?: string | null
          ministry?: string | null
          state_or_central?: string | null
          tags?: string[] | null
          featured?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          name?: string
          category?: string
          description?: string | null
          eligibility?: string | null
          benefits?: string | null
          documents?: string | null
          application_process?: string | null
          official_link?: string | null
          ministry?: string | null
          state_or_central?: string | null
          tags?: string[] | null
          featured?: boolean
          created_at?: string
          updated_at?: string
        }
        Relationships: []
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}
