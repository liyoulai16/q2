import request from '@/utils/request'

export interface LoginParams {
  username: string
  password: string
  code?: string
  uuid?: string
  rememberMe?: boolean
}

export interface RegisterParams {
  username: string
  password: string
  confirmPassword: string
  nickname?: string
  email?: string
  phone?: string
}

export interface LoginResult {
  token: string
  userId: number
  username: string
  nickname: string
  avatar: string
  roles: string[]
  permissions: string[]
}

export interface UserInfo {
  userId: number
  username: string
  nickname: string
  avatar: string
  email: string
  phone: string
  roles: string[]
  permissions: string[]
}

export function login(data: LoginParams) {
  return request<LoginResult>({
    url: '/auth/login',
    method: 'post',
    data
  })
}

export function register(data: RegisterParams) {
  return request<void>({
    url: '/auth/register',
    method: 'post',
    data
  })
}

export function getUserInfo() {
  return request<UserInfo>({
    url: '/auth/user-info',
    method: 'get'
  })
}

export function logout() {
  return request<void>({
    url: '/auth/logout',
    method: 'post'
  })
}
