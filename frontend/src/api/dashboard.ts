import request from '@/utils/request'

export interface StatisticsData {
  totalOrders: number
  todayOrders: number
  totalSales: number
  todaySales: number
  totalUsers: number
  todayUsers: number
  totalMerchants: number
  activeMerchants: number
}

export interface TrendData {
  date: string
  orders: number
  sales: number
  users: number
}

export interface CategoryData {
  name: string
  value: number
}

export interface HotProduct {
  id: number
  name: string
  image: string
  sales: number
  price: number
  revenue: number
}

export interface RecentOrder {
  orderNo: string
  user: string
  product: string
  amount: number
  status: string
  statusColor: number
  createTime: string
}

export function getStatistics() {
  return request<StatisticsData>({
    url: '/dashboard/statistics',
    method: 'get'
  })
}

export function getTrend() {
  return request<TrendData[]>({
    url: '/dashboard/trend',
    method: 'get'
  })
}

export function getCategorySales() {
  return request<CategoryData[]>({
    url: '/dashboard/category',
    method: 'get'
  })
}

export function getHotProducts() {
  return request<HotProduct[]>({
    url: '/dashboard/hotProducts',
    method: 'get'
  })
}

export function getRecentOrders() {
  return request<RecentOrder[]>({
    url: '/dashboard/recentOrders',
    method: 'get'
  })
}
