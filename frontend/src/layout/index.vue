<template>
  <el-container class="layout-container">
    <el-aside :width="isCollapse ? '64px' : '240px'" class="layout-aside">
      <div class="logo">
        <img src="https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=modern%20e-commerce%20platform%20logo%20icon%20simple&image_size=square" alt="Logo" />
        <span v-show="!isCollapse" class="logo-text">EC Mall</span>
      </div>
      <el-menu
        :default-active="activeMenu"
        :collapse="isCollapse"
        :collapse-transition="false"
        background-color="#304156"
        text-color="#bfcbd9"
        active-text-color="#409eff"
        router
      >
        <el-menu-item index="/dashboard">
          <el-icon><HomeFilled /></el-icon>
          <template #title>首页</template>
        </el-menu-item>
        <el-sub-menu index="system">
          <template #title>
            <el-icon><Setting /></el-icon>
            <span>系统管理</span>
          </template>
          <el-menu-item index="/system/user">
            <el-icon><User /></el-icon>
            <template #title>用户管理</template>
          </el-menu-item>
          <el-menu-item index="/system/role">
            <el-icon><UserFilled /></el-icon>
            <template #title>角色管理</template>
          </el-menu-item>
          <el-menu-item index="/system/menu">
            <el-icon><Menu /></el-icon>
            <template #title>菜单管理</template>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="merchant">
          <template #title>
            <el-icon><OfficeBuilding /></el-icon>
            <span>商户管理</span>
          </template>
          <el-menu-item index="/merchant/list">
            <el-icon><List /></el-icon>
            <template #title>商户列表</template>
          </el-menu-item>
          <el-menu-item index="/merchant/audit">
            <el-icon><DocumentChecked /></el-icon>
            <template #title>入驻审核</template>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="product">
          <template #title>
            <el-icon><Goods /></el-icon>
            <span>商品管理</span>
          </template>
          <el-menu-item index="/product/list">
            <el-icon><List /></el-icon>
            <template #title>商品列表</template>
          </el-menu-item>
          <el-menu-item index="/product/category">
            <el-icon><FolderOpened /></el-icon>
            <template #title>商品分类</template>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="order">
          <template #title>
            <el-icon><ShoppingCart /></el-icon>
            <span>订单管理</span>
          </template>
          <el-menu-item index="/order/list">
            <el-icon><Document /></el-icon>
            <template #title>订单列表</template>
          </el-menu-item>
          <el-menu-item index="/order/refund">
            <el-icon><Refund /></el-icon>
            <template #title>售后管理</template>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="marketing">
          <template #title>
            <el-icon><Promotion /></el-icon>
            <span>营销管理</span>
          </template>
          <el-menu-item index="/marketing/coupon">
            <el-icon><Ticket /></el-icon>
            <template #title>优惠券</template>
          </el-menu-item>
          <el-menu-item index="/marketing/seckill">
            <el-icon><Timer /></el-icon>
            <template #title>秒杀活动</template>
          </el-menu-item>
        </el-sub-menu>
      </el-menu>
    </el-aside>
    <el-container class="layout-main">
      <el-header class="layout-header">
        <div class="header-left">
          <el-icon class="collapse-btn" @click="toggleCollapse">
            <Fold v-if="!isCollapse" />
            <Expand v-else />
          </el-icon>
          <el-breadcrumb separator="/">
            <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
            <el-breadcrumb-item>{{ currentRouteTitle }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        <div class="header-right">
          <div class="search-box">
            <el-input
              v-model="searchKeyword"
              placeholder="搜索菜单、功能..."
              prefix-icon="Search"
              clearable
            >
            </el-input>
          </div>
          <el-tooltip content="消息通知" placement="bottom">
            <el-badge :value="5" class="header-item">
              <el-icon class="header-icon"><Bell /></el-icon>
            </el-badge>
          </el-tooltip>
          <el-tooltip content="全屏显示" placement="bottom">
            <el-icon class="header-item header-icon" @click="toggleFullscreen">
              <FullScreen v-if="!isFullscreen" />
              <Close v-else />
            </el-icon>
          </el-tooltip>
          <el-dropdown @command="handleCommand">
            <div class="user-info">
              <el-avatar :size="36" src="https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=professional%20business%20man%20avatar%20portrait&image_size=square" />
              <span class="user-name">管理员</span>
              <el-icon><ArrowDown /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">
                  <el-icon><User /></el-icon>
                  个人中心
                </el-dropdown-item>
                <el-dropdown-item command="settings">
                  <el-icon><Setting /></el-icon>
                  系统设置
                </el-dropdown-item>
                <el-dropdown-item divided command="logout">
                  <el-icon><SwitchButton /></el-icon>
                  退出登录
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </el-header>
      <el-main class="layout-content">
        <router-view v-slot="{ Component }">
          <transition name="fade-transform" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'

const route = useRoute()
const router = useRouter()

const isCollapse = ref(false)
const isFullscreen = ref(false)
const searchKeyword = ref('')

const activeMenu = computed(() => route.path)

const currentRouteTitle = computed(() => {
  return route.meta.title as string || '首页'
})

const toggleCollapse = () => {
  isCollapse.value = !isCollapse.value
}

const toggleFullscreen = () => {
  if (!document.fullscreenElement) {
    document.documentElement.requestFullscreen()
    isFullscreen.value = true
  } else {
    document.exitFullscreen()
    isFullscreen.value = false
  }
}

const handleCommand = (command: string) => {
  if (command === 'logout') {
    ElMessageBox.confirm('确定要退出登录吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(() => {
      localStorage.removeItem('token')
      router.push('/login')
    })
  }
}
</script>

<style lang="scss" scoped>
.layout-container {
  width: 100%;
  height: 100%;
}

.layout-aside {
  background-color: #304156;
  transition: width 0.3s;
  overflow: hidden;
  
  .logo {
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: center;
    background-color: #2b3a4a;
    padding: 0 15px;
    
    img {
      width: 40px;
      height: 40px;
      border-radius: 8px;
    }
    
    .logo-text {
      margin-left: 12px;
      font-size: 20px;
      font-weight: bold;
      color: #fff;
      white-space: nowrap;
    }
  }
}

:deep(.el-menu) {
  border-right: none;
  
  .el-menu-item,
  .el-sub-menu__title {
    height: 50px;
    line-height: 50px;
    
    &:hover {
      background-color: rgba(0, 0, 0, 0.1);
    }
  }
  
  .el-sub-menu .el-menu-item {
    background-color: #1f2d3d !important;
    
    &:hover {
      background-color: #001528 !important;
    }
  }
}

.layout-main {
  display: flex;
  flex-direction: column;
  background-color: #f0f2f5;
}

.layout-header {
  height: 60px;
  background-color: #fff;
  box-shadow: 0 1px 4px rgba(0, 21, 41, 0.08);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
  
  .header-left {
    display: flex;
    align-items: center;
    
    .collapse-btn {
      font-size: 20px;
      cursor: pointer;
      padding: 5px;
      border-radius: 4px;
      transition: all 0.3s;
      
      &:hover {
        background-color: #f5f7fa;
      }
    }
    
    .el-breadcrumb {
      margin-left: 20px;
    }
  }
  
  .header-right {
    display: flex;
    align-items: center;
    
    .search-box {
      width: 200px;
      margin-right: 20px;
    }
    
    .header-item {
      margin-right: 20px;
      cursor: pointer;
    }
    
    .header-icon {
      font-size: 20px;
      color: #606266;
      transition: color 0.3s;
      
      &:hover {
        color: #409eff;
      }
    }
    
    .user-info {
      display: flex;
      align-items: center;
      cursor: pointer;
      padding: 5px 10px;
      border-radius: 4px;
      transition: background-color 0.3s;
      
      &:hover {
        background-color: #f5f7fa;
      }
      
      .user-name {
        margin: 0 8px;
        color: #606266;
        font-size: 14px;
      }
      
      .el-icon {
        font-size: 12px;
        color: #909399;
      }
    }
  }
}

.layout-content {
  padding: 20px;
  overflow-y: auto;
}

.fade-transform-enter-active,
.fade-transform-leave-active {
  transition: all 0.3s;
}

.fade-transform-enter-from {
  opacity: 0;
  transform: translateX(30px);
}

.fade-transform-leave-to {
  opacity: 0;
  transform: translateX(-30px);
}
</style>
