<template>
  <div class="login-container">
    <div class="login-left">
      <div class="login-logo">
        <img src="https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=modern%20e-commerce%20platform%20logo%20icon%20gradient&image_size=square" alt="Logo" />
        <span>EC Mall</span>
      </div>
      <h1 class="login-title">电商多商户运营管理平台</h1>
      <p class="login-subtitle">一站式电商解决方案，助力企业数字化转型</p>
      <div class="login-features">
        <div class="feature-item">
          <el-icon><Shop /></el-icon>
          <span>多商户管理</span>
        </div>
        <div class="feature-item">
          <el-icon><DataAnalysis /></el-icon>
          <span>数据分析</span>
        </div>
        <div class="feature-item">
          <el-icon><Promotion /></el-icon>
          <span>营销管理</span>
        </div>
        <div class="feature-item">
          <el-icon><Lock /></el-icon>
          <span>安全可靠</span>
        </div>
      </div>
    </div>
    <div class="login-right">
      <div class="login-box">
        <h2 class="box-title">欢迎回来</h2>
        <p class="box-subtitle">请登录您的管理账户</p>
        
        <el-form ref="loginFormRef" :model="loginForm" :rules="loginRules" class="login-form">
          <el-form-item prop="username">
            <el-input
              v-model="loginForm.username"
              placeholder="请输入用户名"
              prefix-icon="User"
              size="large"
              @keyup.enter="handleLogin"
            />
          </el-form-item>
          <el-form-item prop="password">
            <el-input
              v-model="loginForm.password"
              type="password"
              placeholder="请输入密码"
              prefix-icon="Lock"
              size="large"
              show-password
              @keyup.enter="handleLogin"
            />
          </el-form-item>
          <el-form-item prop="code" v-if="showCaptcha">
            <div class="captcha-row">
              <el-input
                v-model="loginForm.code"
                placeholder="请输入验证码"
                prefix-icon="Key"
                size="large"
                style="flex: 1"
                @keyup.enter="handleLogin"
              />
              <div class="captcha-img" @click="refreshCaptcha">
                <img :src="captchaUrl" alt="验证码" />
              </div>
            </div>
          </el-form-item>
          <el-form-item>
            <div class="login-options">
              <el-checkbox v-model="loginForm.rememberMe">记住我</el-checkbox>
              <el-link type="primary" :underline="false">忘记密码？</el-link>
            </div>
          </el-form-item>
          <el-form-item>
            <el-button
              type="primary"
              size="large"
              :loading="loading"
              class="login-btn"
              @click="handleLogin"
            >
              {{ loading ? '登录中...' : '登 录' }}
            </el-button>
          </el-form-item>
        </el-form>
        
        <div class="login-footer">
          <p>还没有账户？<el-link type="primary" :underline="false" @click="goRegister">立即注册</el-link></p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { login, type LoginParams } from '@/api/auth'

const router = useRouter()

const loginFormRef = ref()
const loading = ref(false)
const showCaptcha = ref(false)
const captchaUrl = ref('')

const loginForm = reactive<LoginParams>({
  username: 'admin',
  password: '123456',
  code: '',
  uuid: '',
  rememberMe: false
})

const loginRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
  ],
  code: [
    { required: true, message: '请输入验证码', trigger: 'blur' }
  ]
}

const refreshCaptcha = () => {
  captchaUrl.value = '/api/captcha?' + Date.now()
}

const goRegister = () => {
  router.push('/register')
}

const handleLogin = async () => {
  const valid = await loginFormRef.value.validate().catch(() => false)
  if (!valid) return
  
  loading.value = true
  
  try {
    const res = await login({
      username: loginForm.username.trim(),
      password: loginForm.password,
      code: loginForm.code,
      uuid: loginForm.uuid,
      rememberMe: loginForm.rememberMe
    })
    
    const { token, userId, username, nickname, avatar, roles, permissions } = res.data
    
    localStorage.setItem('token', token)
    localStorage.setItem('userId', String(userId))
    localStorage.setItem('username', username)
    localStorage.setItem('nickname', nickname || '')
    localStorage.setItem('avatar', avatar || '')
    
    if (roles && roles.length > 0) {
      localStorage.setItem('roles', JSON.stringify(roles))
    }
    if (permissions && permissions.length > 0) {
      localStorage.setItem('permissions', JSON.stringify(permissions))
    }
    
    ElMessage.success('登录成功')
    
    router.push('/dashboard')
  } catch (error: any) {
    console.error('登录失败:', error)
  } finally {
    loading.value = false
  }
}
</script>

<style lang="scss" scoped>
.login-container {
  width: 100%;
  height: 100%;
  display: flex;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.login-left {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 40px;
  color: #fff;
  
  .login-logo {
    display: flex;
    align-items: center;
    margin-bottom: 30px;
    
    img {
      width: 60px;
      height: 60px;
      border-radius: 12px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    }
    
    span {
      margin-left: 15px;
      font-size: 32px;
      font-weight: bold;
      text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
    }
  }
  
  .login-title {
    font-size: 42px;
    font-weight: bold;
    margin-bottom: 15px;
    text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
  }
  
  .login-subtitle {
    font-size: 18px;
    opacity: 0.9;
    margin-bottom: 60px;
  }
  
  .login-features {
    display: flex;
    gap: 40px;
    
    .feature-item {
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 20px;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 12px;
      backdrop-filter: blur(10px);
      transition: all 0.3s;
      
      &:hover {
        background: rgba(255, 255, 255, 0.2);
        transform: translateY(-5px);
      }
      
      .el-icon {
        font-size: 36px;
        margin-bottom: 10px;
      }
      
      span {
        font-size: 14px;
      }
    }
  }
}

.login-right {
  width: 480px;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px;
  background: #fff;
  
  .login-box {
    width: 100%;
    
    .box-title {
      font-size: 28px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 10px;
    }
    
    .box-subtitle {
      font-size: 14px;
      color: #909399;
      margin-bottom: 40px;
    }
    
    .login-form {
      .captcha-row {
        display: flex;
        gap: 15px;
        
        .captcha-img {
          width: 120px;
          height: 40px;
          border-radius: 4px;
          overflow: hidden;
          cursor: pointer;
          border: 1px solid #dcdfe6;
          
          img {
            width: 100%;
            height: 100%;
          }
        }
      }
      
      .login-options {
        display: flex;
        justify-content: space-between;
        width: 100%;
      }
      
      .login-btn {
        width: 100%;
        font-size: 16px;
        letter-spacing: 4px;
      }
    }
    
    .login-footer {
      text-align: center;
      margin-top: 30px;
      
      p {
        color: #909399;
        font-size: 14px;
      }
    }
  }
}
</style>
