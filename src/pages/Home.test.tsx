import { beforeEach, describe, expect, it, vi } from 'vitest'
import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { MemoryRouter } from 'react-router-dom'
import { Home } from './Home'
import { useCartStore } from '../store/useCartStore'
import { useProductStore } from '../store/useProductStore'
import { Product } from '../types'

vi.mock('../lib/supabase', () => ({ supabase: {} }))

const products: Product[] = [
  {
    id: 1,
    title: 'Classic Steel Watch',
    price: 129.99,
    description: 'Polished case with a leather strap.',
    category: 'watches',
    image: 'watch.jpg',
  },
  {
    id: 2,
    title: 'Leather Bifold Wallet',
    price: 45,
    description: 'A compact everyday wallet.',
    category: 'wallets',
    image: 'wallet.jpg',
  },
]

const renderHome = () =>
  render(
    <MemoryRouter>
      <Home />
    </MemoryRouter>
  )

describe('Home product search', () => {
  beforeEach(() => {
    useProductStore.setState({
      products,
      categories: ['watches', 'wallets'],
      selectedCategory: 'all',
      maxPrice: 1000,
      isLoading: false,
      error: null,
    })
    useCartStore.setState({ items: [] })
  })

  it('filters products by title without case sensitivity', async () => {
    renderHome()

    await userEvent.type(screen.getByRole('searchbox', { name: 'Search products' }), 'WATCH')

    expect(screen.getByText('Classic Steel Watch')).toBeInTheDocument()
    expect(screen.queryByText('Leather Bifold Wallet')).not.toBeInTheDocument()
  })

  it('also matches product descriptions and keeps the existing filters', async () => {
    useProductStore.setState({ selectedCategory: 'watches' })
    renderHome()

    await userEvent.type(screen.getByRole('searchbox', { name: 'Search products' }), 'leather')

    expect(screen.getByText('Classic Steel Watch')).toBeInTheDocument()
    expect(screen.queryByText('Leather Bifold Wallet')).not.toBeInTheDocument()
  })
})
