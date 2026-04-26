<template>
  <div class="dashboard-container">
    <div class="page-header">
      <div class="header-info">
        <h1 class="page-title">运营数据概览</h1>
        <p class="page-desc">实时查看平台运营数据，掌握业务动态</p>
      </div>
      <div class="header-actions">
        <el-radio-group v-model="timeRange" size="large" @change="handleTimeRangeChange">
          <el-radio-button label="today">今日</el-radio-button>
          <el-radio-button label="week">本周</el-radio-button>
          <el-radio-button label="month">本月</el-radio-button>
          <el-radio-button label="year">本年</el-radio-button>
        </el-radio-group>
        <el-button type="primary" :icon="Refresh" @click="refreshData">刷新数据</el-button>
      </div>
    </div>
    
    <div class="stats-cards">
      <div class="stat-card order-card">
        <div class="card-left">
          <div class="card-icon">
            <el-icon><ShoppingCart /></el-icon>
          </div>
          <div class="card-info">
            <p class="card-label">总订单数</p>
            <p class="card-value">{{ formatNumber(statistics.totalOrders) }}</p>
            <p class="card-trend up">
              <el-icon><ArrowUp /></el-icon>
              较昨日 +12.5%
            </p>
          </div>
        </div>
        <div class="card-right">
          <div class="mini-chart" ref="orderChartRef"></div>
        </div>
      </div>
      
      <div class="stat-card sales-card">
        <div class="card-left">
          <div class="card-icon">
            <el-icon><Money /></el-icon>
          </div>
          <div class="card-info">
            <p class="card-label">总销售额</p>
            <p class="card-value">¥{{ formatMoney(statistics.totalSales) }}</p>
            <p class="card-trend up">
              <el-icon><ArrowUp /></el-icon>
              较昨日 +8.3%
            </p>
          </div>
        </div>
        <div class="card-right">
          <div class="mini-chart" ref="salesChartRef"></div>
        </div>
      </div>
      
      <div class="stat-card user-card">
        <div class="card-left">
          <div class="card-icon">
            <el-icon><User /></el-icon>
          </div>
          <div class="card-info">
            <p class="card-label">总用户数</p>
            <p class="card-value">{{ formatNumber(statistics.totalUsers) }}</p>
            <p class="card-trend up">
              <el-icon><ArrowUp /></el-icon>
              较昨日 +5.2%
            </p>
          </div>
        </div>
        <div class="card-right">
          <div class="mini-chart" ref="userChartRef"></div>
        </div>
      </div>
      
      <div class="stat-card merchant-card">
        <div class="card-left">
          <div class="card-icon">
            <el-icon><OfficeBuilding /></el-icon>
          </div>
          <div class="card-info">
            <p class="card-label">入驻商户</p>
            <p class="card-value">{{ formatNumber(statistics.totalMerchants) }}</p>
            <p class="card-trend down">
              <el-icon><ArrowDown /></el-icon>
              较昨日 -2.1%
            </p>
          </div>
        </div>
        <div class="card-right">
          <div class="mini-chart" ref="merchantChartRef"></div>
        </div>
      </div>
    </div>
    
    <div class="charts-row">
      <el-card class="chart-card trend-chart" shadow="never">
        <template #header>
          <div class="card-header">
            <span class="header-title">数据趋势</span>
            <div class="header-tabs">
              <el-radio-group v-model="trendType" size="small" @change="updateTrendChart">
                <el-radio-button label="orders">订单量</el-radio-button>
                <el-radio-button label="sales">销售额</el-radio-button>
                <el-radio-button label="users">用户数</el-radio-button>
              </el-radio-group>
            </div>
          </div>
        </template>
        <div class="chart-content" ref="trendChartRef"></div>
      </el-card>
      
      <el-card class="chart-card category-chart" shadow="never">
        <template #header>
          <div class="card-header">
            <span class="header-title">类目销售占比</span>
          </div>
        </template>
        <div class="chart-content" ref="categoryChartRef"></div>
      </el-card>
    </div>
    
    <div class="tables-row">
      <el-card class="table-card hot-products" shadow="never">
        <template #header>
          <div class="card-header">
            <span class="header-title">热销商品 TOP 8</span>
            <el-button type="primary" text :icon="ArrowRight">查看全部</el-button>
          </div>
        </template>
        <el-table :data="hotProducts" :row-class-name="getRowClassName" stripe>
          <el-table-column prop="id" label="排名" width="80" align="center">
            <template #default="{ $index }">
              <span :class="['rank-badge', 'rank-' + ($index + 1)]">{{ $index + 1 }}</span>
            </template>
          </el-table-column>
          <el-table-column prop="name" label="商品名称" min-width="200">
            <template #default="{ row }">
              <div class="product-info">
                <el-image :src="row.image" :preview-src-list="[row.image]" fit="cover" class="product-img" />
                <span class="product-name text-ellipsis">{{ row.name }}</span>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="price" label="单价" width="120" align="right">
            <template #default="{ row }">
              <span class="price-text">¥{{ formatMoney(row.price) }}</span>
            </template>
          </el-table-column>
          <el-table-column prop="sales" label="销量" width="100" align="center">
            <template #default="{ row }">
              <el-tag type="primary" effect="plain">{{ formatNumber(row.sales) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="revenue" label="销售额" width="140" align="right">
            <template #default="{ row }">
              <span class="revenue-text">¥{{ formatMoney(row.revenue) }}</span>
            </template>
          </el-table-column>
          <el-table-column label="操作" width="100" align="center" fixed="right">
            <template #default>
              <el-button type="primary" text size="small">详情</el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-card>
    </div>
    
    <div class="tables-row">
      <el-card class="table-card recent-orders" shadow="never">
        <template #header>
          <div class="card-header">
            <span class="header-title">最近订单</span>
            <el-button type="primary" text :icon="ArrowRight">查看全部</el-button>
          </div>
        </template>
        <el-table :data="recentOrders" stripe>
          <el-table-column prop="orderNo" label="订单号" width="180">
            <template #default="{ row }">
              <span class="order-no text-ellipsis">{{ row.orderNo }}</span>
            </template>
          </el-table-column>
          <el-table-column prop="user" label="用户" width="100" align="center" />
          <el-table-column prop="product" label="商品" min-width="150">
            <template #default="{ row }">
              <span class="product-name text-ellipsis">{{ row.product }}</span>
            </template>
          </el-table-column>
          <el-table-column prop="amount" label="金额" width="120" align="right">
            <template #default="{ row }">
              <span class="amount-text">¥{{ formatMoney(row.amount) }}</span>
            </template>
          </el-table-column>
          <el-table-column prop="status" label="状态" width="100" align="center">
            <template #default="{ row }">
              <el-tag :type="getStatusType(row.statusColor)" effect="light">
                {{ row.status }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="createTime" label="下单时间" width="180" align="center" />
          <el-table-column label="操作" width="120" align="center" fixed="right">
            <template #default>
              <el-button type="primary" text size="small">查看</el-button>
              <el-button type="primary" text size="small">处理</el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-card>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, nextTick } from 'vue'
import * as echarts from 'echarts'
import { getStatistics, getTrend, getCategorySales, getHotProducts, getRecentOrders, type StatisticsData, type TrendData, type CategoryData, type HotProduct, type RecentOrder } from '@/api/dashboard'

const timeRange = ref('today')
const trendType = ref('orders')

const statistics = reactive<StatisticsData>({
  totalOrders: 0,
  todayOrders: 0,
  totalSales: 0,
  todaySales: 0,
  totalUsers: 0,
  todayUsers: 0,
  totalMerchants: 0,
  activeMerchants: 0
})

const trendData = ref<TrendData[]>([])
const categoryData = ref<CategoryData[]>([])
const hotProducts = ref<HotProduct[]>([])
const recentOrders = ref<RecentOrder[]>([])

const orderChartRef = ref<HTMLElement>()
const salesChartRef = ref<HTMLElement>()
const userChartRef = ref<HTMLElement>()
const merchantChartRef = ref<HTMLElement>()
const trendChartRef = ref<HTMLElement>()
const categoryChartRef = ref<HTMLElement>()

let trendChartInstance: echarts.ECharts | null = null
let categoryChartInstance: echarts.ECharts | null = null

const formatNumber = (num: number): string => {
  if (num >= 10000) {
    return (num / 10000).toFixed(1) + 'w'
  }
  return num.toLocaleString()
}

const formatMoney = (num: number): string => {
  return Number(num).toLocaleString('zh-CN', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
}

const getStatusType = (color: number): string => {
  const types: Record<number, string> = {
    1: 'warning',
    2: 'primary',
    3: 'info',
    4: 'success',
    5: 'success'
  }
  return types[color] || 'info'
}

const getRowClassName = ({ rowIndex }: { rowIndex: number }): string => {
  if (rowIndex < 3) {
    return `top-${rowIndex + 1}-row`
  }
  return ''
}

const handleTimeRangeChange = () => {
  refreshData()
}

const refreshData = async () => {
  await Promise.all([
    fetchStatistics(),
    fetchTrend(),
    fetchCategory(),
    fetchHotProducts(),
    fetchRecentOrders()
  ])
  
  nextTick(() => {
    initMiniCharts()
    initTrendChart()
    initCategoryChart()
  })
}

const fetchStatistics = async () => {
  try {
    const res = await getStatistics()
    Object.assign(statistics, res.data)
  } catch (error) {
    console.error('获取统计数据失败:', error)
  }
}

const fetchTrend = async () => {
  try {
    const res = await getTrend()
    trendData.value = res.data
  } catch (error) {
    console.error('获取趋势数据失败:', error)
  }
}

const fetchCategory = async () => {
  try {
    const res = await getCategorySales()
    categoryData.value = res.data
  } catch (error) {
    console.error('获取类目数据失败:', error)
  }
}

const fetchHotProducts = async () => {
  try {
    const res = await getHotProducts()
    hotProducts.value = res.data
  } catch (error) {
    console.error('获取热销商品失败:', error)
  }
}

const fetchRecentOrders = async () => {
  try {
    const res = await getRecentOrders()
    recentOrders.value = res.data
  } catch (error) {
    console.error('获取最近订单失败:', error)
  }
}

const initMiniCharts = () => {
  const miniData = [120, 132, 101, 134, 90, 230, 210]
  
  const createMiniChart = (el: HTMLElement | undefined, color: string) => {
    if (!el) return
    const chart = echarts.init(el)
    chart.setOption({
      grid: {
        left: 0,
        right: 0,
        top: 0,
        bottom: 0
      },
      xAxis: {
        type: 'category',
        show: false,
        data: ['1', '2', '3', '4', '5', '6', '7']
      },
      yAxis: {
        type: 'value',
        show: false
      },
      series: [{
        data: miniData,
        type: 'line',
        smooth: true,
        symbol: 'none',
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: color + '40' },
            { offset: 1, color: color + '00' }
          ])
        },
        lineStyle: {
          color,
          width: 2
        }
      }]
    })
  }
  
  createMiniChart(orderChartRef.value, '#409eff')
  createMiniChart(salesChartRef.value, '#67c23a')
  createMiniChart(userChartRef.value, '#e6a23c')
  createMiniChart(merchantChartRef.value, '#909399')
}

const initTrendChart = () => {
  if (!trendChartRef.value) return
  
  trendChartInstance = echarts.init(trendChartRef.value)
  updateTrendChart()
  
  window.addEventListener('resize', () => {
    trendChartInstance?.resize()
  })
}

const updateTrendChart = () => {
  if (!trendChartInstance) return
  
  const dataMap: Record<string, { key: keyof TrendData; name: string; color: string; unit: string }> = {
    orders: { key: 'orders', name: '订单量', color: '#409eff', unit: '笔' },
    sales: { key: 'sales', name: '销售额', color: '#67c23a', unit: '万' },
    users: { key: 'users', name: '用户数', color: '#e6a23c', unit: '人' }
  }
  
  const config = dataMap[trendType.value]
  
  trendChartInstance.setOption({
    tooltip: {
      trigger: 'axis',
      backgroundColor: 'rgba(255, 255, 255, 0.95)',
      borderColor: '#ebeef5',
      borderWidth: 1,
      textStyle: {
        color: '#606266'
      },
      formatter: (params: any) => {
        const data = params[0]
        return `<div style="padding: 5px 0;">
          <span style="color: #909399; font-size: 12px;">${data.name}</span><br/>
          <span style="display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: ${config.color}; margin-right: 8px;"></span>
          <span style="color: #606266;">${config.name}：</span>
          <span style="color: ${config.color}; font-weight: bold;">${formatNumber(data.value)}${config.unit}</span>
        </div>`
      }
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      boundaryGap: false,
      data: trendData.value.map(item => item.date),
      axisLine: {
        lineStyle: {
          color: '#ebeef5'
        }
      },
      axisLabel: {
        color: '#909399'
      }
    },
    yAxis: {
      type: 'value',
      axisLine: {
        show: false
      },
      axisTick: {
        show: false
      },
      axisLabel: {
        color: '#909399'
      },
      splitLine: {
        lineStyle: {
          color: '#f2f3f5',
          type: 'dashed'
        }
      }
    },
    series: [
      {
        name: config.name,
        type: 'line',
        smooth: true,
        symbol: 'circle',
        symbolSize: 8,
        showSymbol: false,
        data: trendData.value.map(item => item[config.key]),
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: config.color + '30' },
            { offset: 1, color: config.color + '00' }
          ])
        },
        lineStyle: {
          color: config.color,
          width: 3
        },
        itemStyle: {
          color: config.color,
          borderColor: '#fff',
          borderWidth: 2
        },
        emphasis: {
          itemStyle: {
            borderWidth: 3
          }
        }
      }
    ]
  })
}

const initCategoryChart = () => {
  if (!categoryChartRef.value) return
  
  categoryChartInstance = echarts.init(categoryChartRef.value)
  
  const colors = ['#409eff', '#67c23a', '#e6a23c', '#f56c6c', '#909399', '#06b6d4']
  
  categoryChartInstance.setOption({
    tooltip: {
      trigger: 'item',
      backgroundColor: 'rgba(255, 255, 255, 0.95)',
      borderColor: '#ebeef5',
      borderWidth: 1,
      textStyle: {
        color: '#606266'
      },
      formatter: '{b}: {c} ({d}%)'
    },
    legend: {
      type: 'scroll',
      orient: 'vertical',
      right: '5%',
      top: 'center',
      itemWidth: 10,
      itemHeight: 10,
      textStyle: {
        color: '#606266',
        fontSize: 12
      },
      formatter: (name: string) => {
        const item = categoryData.value.find(v => v.name === name)
        if (item) {
          return `${name}  ¥${formatMoney(item.value)}`
        }
        return name
      }
    },
    series: [
      {
        name: '类目销售',
        type: 'pie',
        radius: ['40%', '70%'],
        center: ['35%', '50%'],
        avoidLabelOverlap: false,
        itemStyle: {
          borderRadius: 8,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: false
        },
        emphasis: {
          label: {
            show: true,
            fontSize: 14,
            fontWeight: 'bold',
            formatter: '{b}\n{d}%'
          }
        },
        labelLine: {
          show: false
        },
        color: colors,
        data: categoryData.value.map((item, index) => ({
          value: item.value,
          name: item.name,
          itemStyle: {
            color: colors[index % colors.length]
          }
        }))
      }
    ]
  })
  
  window.addEventListener('resize', () => {
    categoryChartInstance?.resize()
  })
}

onMounted(() => {
  refreshData()
})
</script>

<style lang="scss" scoped>
.dashboard-container {
  width: 100%;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  
  .header-info {
    .page-title {
      font-size: 24px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 5px;
    }
    
    .page-desc {
      font-size: 14px;
      color: #909399;
    }
  }
  
  .header-actions {
    display: flex;
    align-items: center;
    gap: 15px;
  }
}

.stats-cards {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 20px;
  
  .stat-card {
    background: #fff;
    border-radius: 12px;
    padding: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
    transition: all 0.3s;
    position: relative;
    overflow: hidden;
    
    &:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
    }
    
    &::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 4px;
      height: 100%;
    }
    
    &.order-card::before {
      background: linear-gradient(180deg, #409eff 0%, #66b1ff 100%);
    }
    
    &.sales-card::before {
      background: linear-gradient(180deg, #67c23a 0%, #85ce61 100%);
    }
    
    &.user-card::before {
      background: linear-gradient(180deg, #e6a23c 0%, #ebb563 100%);
    }
    
    &.merchant-card::before {
      background: linear-gradient(180deg, #909399 0%, #a6a9ad 100%);
    }
    
    .card-left {
      display: flex;
      align-items: center;
      
      .card-icon {
        width: 56px;
        height: 56px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-right: 15px;
        
        .el-icon {
          font-size: 28px;
          color: #fff;
        }
      }
      
      &.order-card .card-icon {
        background: linear-gradient(135deg, #409eff 0%, #66b1ff 100%);
      }
      
      &.sales-card .card-icon {
        background: linear-gradient(135deg, #67c23a 0%, #85ce61 100%);
      }
      
      &.user-card .card-icon {
        background: linear-gradient(135deg, #e6a23c 0%, #ebb563 100%);
      }
      
      &.merchant-card .card-icon {
        background: linear-gradient(135deg, #909399 0%, #a6a9ad 100%);
      }
      
      .card-info {
        .card-label {
          font-size: 13px;
          color: #909399;
          margin-bottom: 5px;
        }
        
        .card-value {
          font-size: 28px;
          font-weight: bold;
          color: #303133;
          margin-bottom: 5px;
        }
        
        .card-trend {
          font-size: 12px;
          display: flex;
          align-items: center;
          
          .el-icon {
            margin-right: 3px;
          }
          
          &.up {
            color: #67c23a;
          }
          
          &.down {
            color: #f56c6c;
          }
        }
      }
    }
    
    .card-right {
      .mini-chart {
        width: 100px;
        height: 60px;
      }
    }
  }
}

.charts-row {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 20px;
  margin-bottom: 20px;
  
  .chart-card {
    border-radius: 12px;
    
    :deep(.el-card__header) {
      padding: 15px 20px;
      border-bottom: 1px solid #f2f3f5;
    }
    
    :deep(.el-card__body) {
      padding: 20px;
    }
    
    .card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      
      .header-title {
        font-size: 16px;
        font-weight: bold;
        color: #303133;
      }
    }
    
    .chart-content {
      width: 100%;
      height: 320px;
    }
  }
}

.tables-row {
  margin-bottom: 20px;
  
  .table-card {
    border-radius: 12px;
    
    :deep(.el-card__header) {
      padding: 15px 20px;
      border-bottom: 1px solid #f2f3f5;
    }
    
    :deep(.el-card__body) {
      padding: 0;
    }
    
    .card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      
      .header-title {
        font-size: 16px;
        font-weight: bold;
        color: #303133;
      }
    }
    
    :deep(.el-table) {
      th {
        background-color: #fafafa !important;
        color: #606266;
        font-weight: 500;
      }
      
      td {
        color: #606266;
      }
      
      .top-1-row {
        background-color: rgba(255, 193, 7, 0.05) !important;
      }
      
      .top-2-row {
        background-color: rgba(192, 192, 192, 0.05) !important;
      }
      
      .top-3-row {
        background-color: rgba(205, 127, 50, 0.05) !important;
      }
    }
  }
}

.rank-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  border-radius: 6px;
  font-size: 12px;
  font-weight: bold;
  
  &.rank-1 {
    background: linear-gradient(135deg, #ffc107 0%, #ff9800 100%);
    color: #fff;
  }
  
  &.rank-2 {
    background: linear-gradient(135deg, #c0c0c0 0%, #9e9e9e 100%);
    color: #fff;
  }
  
  &.rank-3 {
    background: linear-gradient(135deg, #cd7f32 0%, #a0522d 100%);
    color: #fff;
  }
  
  &:not(.rank-1):not(.rank-2):not(.rank-3) {
    background: #f5f7fa;
    color: #909399;
  }
}

.product-info {
  display: flex;
  align-items: center;
  
  .product-img {
    width: 40px;
    height: 40px;
    border-radius: 6px;
    margin-right: 10px;
    border: 1px solid #ebeef5;
  }
  
  .product-name {
    max-width: 180px;
    color: #303133;
  }
}

.price-text {
  color: #f56c6c;
  font-weight: 500;
}

.revenue-text {
  color: #67c23a;
  font-weight: 600;
}

.order-no {
  font-family: 'Monaco', 'Menlo', monospace;
  color: #409eff;
  font-size: 12px;
}

.amount-text {
  color: #f56c6c;
  font-weight: 600;
}

@media (max-width: 1400px) {
  .stats-cards {
    grid-template-columns: repeat(2, 1fr);
  }
  
  .charts-row {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 768px) {
  .stats-cards {
    grid-template-columns: 1fr;
  }
}
</style>
