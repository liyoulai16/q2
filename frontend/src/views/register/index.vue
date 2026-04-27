<template>
  <div class="register-container">
    <div class="register-left">
      <div class="register-logo" @click="goLogin">
        <img src="https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=modern%20e-commerce%20platform%20logo%20icon%20gradient&image_size=square" alt="Logo" />
        <span>EC Mall</span>
      </div>
      <h1 class="register-title">电商多商户运营管理平台</h1>
      <p class="register-subtitle">一站式电商解决方案，助力企业数字化转型</p>
      <div class="register-features">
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
    <div class="register-right">
      <div class="register-box">
        <h2 class="box-title">创建账户</h2>
        <p class="box-subtitle">请填写以下信息完成注册</p>
        
        <el-form ref="registerFormRef" :model="registerForm" :rules="registerRules" class="register-form">
          <el-form-item prop="username">
            <el-input
              v-model="registerForm.username"
              placeholder="请输入用户名（3-20个字符，字母数字下划线）"
              prefix-icon="User"
              size="large"
              @keyup.enter="handleRegister"
            />
          </el-form-item>
          <el-form-item prop="nickname">
            <el-input
              v-model="registerForm.nickname"
              placeholder="请输入昵称（选填）"
              prefix-icon="UserFilled"
              size="large"
              @keyup.enter="handleRegister"
            />
          </el-form-item>
          <el-form-item prop="email">
            <el-input
              v-model="registerForm.email"
              placeholder="请输入邮箱（选填）"
              prefix-icon="Message"
              size="large"
              @keyup.enter="handleRegister"
            />
          </el-form-item>
          <el-form-item prop="phone">
            <el-input
              v-model="registerForm.phone"
              placeholder="请输入手机号（选填）"
              prefix-icon="Phone"
              size="large"
              @keyup.enter="handleRegister"
            />
          </el-form-item>
          <el-form-item prop="password">
            <el-input
              v-model="registerForm.password"
              type="password"
              placeholder="请输入密码（6-20个字符）"
              prefix-icon="Lock"
              size="large"
              show-password
              @keyup.enter="handleRegister"
            />
          </el-form-item>
          <el-form-item prop="confirmPassword">
            <el-input
              v-model="registerForm.confirmPassword"
              type="password"
              placeholder="请再次输入密码"
              prefix-icon="Lock"
              size="large"
              show-password
              @keyup.enter="handleRegister"
            />
          </el-form-item>
          <el-form-item>
            <el-button
              type="primary"
              size="large"
              :loading="loading"
              class="register-btn"
              @click="handleRegister"
            >
              {{ loading ? '注册中...' : '注 册' }}
            </el-button>
          </el-form-item>
        </el-form>
        
        <div class="register-footer">
          <p>已有账户？<el-link type="primary" :underline="false" @click="goLogin">立即登录</el-link></p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { register, type RegisterParams } from '@/api/auth'

const router = useRouter()

const registerFormRef = ref()
const loading = ref(false)

const validateConfirmPassword = (rule: any, value: string, callback: any) => {
  if (value !== registerForm.password) {
    callback(new Error('两次输入的密码不一致'))
  } else {
    callback()
  }
}

const registerForm = reactive<RegisterParams>({
  username: '',
  password: '',
  confirmPassword: '',
  nickname: '',
  email: '',
  phone: ''
})

const registerRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 3, max: 20, message: '用户名长度必须在3-20个字符之间', trigger: 'blur' },
    { pattern: /^[a-zA-Z0-9_]+$/, message: '用户名只能包含字母、数字和下划线', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, max: 20, message: '密码长度必须在6-20个字符之间', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '请再次输入密码', trigger: 'blur' },
    { validator: validateConfirmPassword, trigger: 'blur' }
  ],
  email: [
    { type: 'email', message: '邮箱格式不正确', trigger: 'blur' }
  ],
  phone: [
    { pattern: /^1[3-9]\d{9}$/, message: '手机号格式不正确', trigger: 'blur' }
  ]
}

const goLogin = () => {
  router.push('/login')
}

const handleRegister = async () => {
  const valid = await registerFormRef.value.validate().catch(() => false)
  if (!valid) return
  
  loading.value = true
  
  try {
    await register({
      username: registerForm.username.trim(),
      password: registerForm.password,
      confirmPassword: registerForm.confirmPassword,
      nickname: registerForm.nickname?.trim() || undefined,
      email: registerForm.email?.trim() || undefined,
      phone: registerForm.phone?.trim() || undefined
    })
    
    ElMessage.success('注册成功，请登录')
    router.push('/login')
  } catch (error: any) {
    console.error('注册失败:', error)
  } finally {
    loading.value = false
  }
}
</script>

<style lang="scss" scoped>
.register-container {
  width: 100%;
  height: 100%;
  display: flex;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.register-left {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 40px;
  color: #fff;
  
  .register-logo {
    display: flex;
    align-items: center;
    margin-bottom: 30px;
    cursor: pointer;
    transition: transform 0.3s;
    
    &:hover {
      transform: scale(1.02);
    }
    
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
  
  .register-title {
    font-size: 42px;
    font-weight: bold;
    margin-bottom: 15px;
    text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
  }
  
  .register-subtitle {
    font-size: 18px;
    opacity: 0.9;
    margin-bottom: 60px;
  }
  
  .register-features {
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

.register-right {
  width: 480px;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px;
  background: #fff;
  overflow-y: auto;
  
  .register-box {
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
      margin-bottom: 30px;
    }
    
    .register-form {
      :deep(.el-form-item) {
        margin-bottom: 18px;
      }
      
      .register-btn {
        width: 100%;
        font-size: 16px;
        letter-spacing: 4px;
      }
    }
    
    .register-footer {
      text-align: center;
      margin-top: 20px;
      
      p {
        color: #909399;
        font-size: 14px;
      }
    }
  }
}
</style>
