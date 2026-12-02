// The shape of one product, matching a row in the Supabase products table
export interface Product {
  id: number
  title: string
  price: number
  description?: string // "?" Means Optional: It May Be Missing
  stock?: number
  category: string
  image: string
}

// Defined Once Here So The Store And The Pages Always Agree On Its Shape
export interface CartItem {
  product: Product
  quantity: number
}
