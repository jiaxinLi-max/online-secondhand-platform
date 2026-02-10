<template>
  <el-main class="secondhand-market">
    <el-button
        class="floating-publish-btn"
        type="warning"
        size="large"
        @click="goToCreateProduct"
    >
      <el-icon :size="20"><Plus /></el-icon>
      <span class="btn-text">发布闲置</span>
    </el-button>

    <div class="search-section">
      <div class="search-container">
        <el-input
            v-model="searchKeyword"
            placeholder="搜索你想要的二手商品..."
            size="large"
            class="search-input"
            clearable
            @input="handleInputSearch"
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
          <template #append>
            <el-button type="primary">搜索</el-button>
          </template>
        </el-input>
      </div>
    </div>

    <div class="products-header">
      <div class="header-left">
        <h2 class="page-title">闲置好物</h2>
        <span class="product-count">共 {{ sortedProducts.length }} 件商品</span>
      </div>
      <div class="header-right">
        <el-select v-model="sortType" placeholder="排序方式" size="default" style="width: 140px">
          <el-option label="最新发布" value="newest" />
          <el-option label="价格从低到高" value="price-asc" />
          <el-option label="价格从高到低" value="price-desc" />
        </el-select>
      </div>
    </div>

    <div class="products-grid">
      <div
          v-for="product in sortedProducts"
          :key="product.id"
          class="product-item"
          @click="goToProductDetail(product.id)"
      >
        <div class="product-image-wrapper">
          <img
              :src="getProductCover(product.cover)"
              :alt="product.title"
              class="product-image"
          />
          <div class="product-badge" v-if="product.rate >= 4.5">
            <el-icon><Star /></el-icon>
            <span>优质</span>
          </div>
        </div>

        <div class="product-content">
          <h3 class="product-name">{{ product.title }}</h3>
          <p class="product-desc">{{ product.description || '暂无描述' }}</p>

          <div class="product-footer">
            <div class="price-section">
              <span class="price-label">￥</span>
              <span class="price-value">{{ product.price }}</span>
            </div>
            <div class="rating-section" v-if="product.rate">
              <el-rate
                  v-model="product.rate"
                  disabled
                  show-score
                  text-color="#ff9900"
                  score-template="{value}"
                  size="small"
              />
            </div>
          </div>
        </div>
      </div>
    </div>

    <el-empty
        v-if="sortedProducts.length === 0"
        :description="products.length === 0 ? '暂无商品，快来发布第一个闲置吧！' : '没有找到相关商品'"
        :image-size="200"
    >
      <el-button type="primary" @click="goToCreateProduct" v-if="products.length === 0">立即发布</el-button>
    </el-empty>
  </el-main>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue';
import { useRouter } from 'vue-router';
// 注意：移除了 searchProduct 的引入，因为我们现在用本地过滤
import { getAllProduct, Product } from '../../api/product.ts';
import { Plus, Search, Star } from '@element-plus/icons-vue';
import { ElMessage } from 'element-plus';

const router = useRouter();
const products = ref<Product[]>([]); // 存储从后台获取的所有原始数据
const searchKeyword = ref('');
const sortType = ref('newest');

// 获取商品封面
const getProductCover = (cover: string | string[]) => {
  if (Array.isArray(cover) && cover.length > 0) {
    return cover[0];
  }
  if (typeof cover === 'string' && cover) {
    return cover;
  }
  return 'https://via.placeholder.com/300x300?text=暂无图片';
};

// 核心逻辑：排序 + 搜索过滤 (前端实现)
const sortedProducts = computed(() => {
  // 1. 先复制一份数据
  let filtered = [...products.value];

  // 2. 执行搜索过滤 (如果输入框有字)
  if (searchKeyword.value.trim()) {
    const keyword = searchKeyword.value.toLowerCase().trim();
    filtered = filtered.filter(p => {
      // 在标题和描述中查找
      const titleMatch = p.title && p.title.toLowerCase().includes(keyword);
      const descMatch = p.description && p.description.toLowerCase().includes(keyword);
      return titleMatch || descMatch;
    });
  }

  // 3. 执行排序
  switch (sortType.value) {
    case 'price-asc':
      filtered.sort((a, b) => a.price - b.price);
      break;
    case 'price-desc':
      filtered.sort((a, b) => b.price - a.price);
      break;
    case 'rate-desc':
      filtered.sort((a, b) => (b.rate || 0) - (a.rate || 0));
      break;
    case 'newest':
    default:
      // 默认按ID倒序（假设ID越大越新）
      filtered.sort((a, b) => Number(b.id) - Number(a.id));
      break;
  }

  return filtered;
});

// 获取所有商品
async function fetchAllProducts() {
  try {
    const res = await getAllProduct();
    if (res.data && Array.isArray(res.data.data)) {
      products.value = res.data.data;
      console.log('获取到的商品数据:', products.value);
    } else {
      console.error('获取数据失败：响应格式不符合预期');
    }
  } catch (error) {
    console.error('获取商品列表失败:', error);
    ElMessage.error('获取商品列表失败');
  }
}

// 搜索输入时的处理（因为用了 computed，其实这里什么都不用做，数据会自动更新）
// 这里保留函数是为了方便调试
function handleInputSearch() {
  console.log('当前搜索词:', searchKeyword.value);
}

// 跳转到商品详情
function goToProductDetail(productId: string) {
  router.push({ path: `/home/product/${productId}` });
}

// 跳转到发布页面
function goToCreateProduct() {
  router.push('/home/create-product');
}

onMounted(() => {
  fetchAllProducts();
});
</script>

<style scoped>
/* ========== 基础布局 ========== */
.secondhand-market {
  background: #f5f7fa;
  min-height: 100vh;
  padding: 0;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Hiragino Sans GB',
  'Microsoft YaHei', 'Helvetica Neue', Helvetica, Arial, sans-serif;
}

/* ========== 搜索区域 ========== */
.search-section {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  /* 调整高度，因为去掉了分类栏 */
  padding: 60px 20px 60px;
  position: relative;
  margin-bottom: 30px; /* 增加底部间距 */
}

.search-section::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 30px; /* 减小白色圆弧的高度 */
  background: #f5f7fa;
  border-radius: 30px 30px 0 0;
}

.search-container {
  max-width: 800px;
  margin: 0 auto;
  position: relative;
  z-index: 10;
}

.search-input {
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
  border-radius: 50px;
}

:deep(.search-input .el-input__wrapper) {
  border-radius: 50px;
  padding: 8px 20px;
  box-shadow: none;
  border: none;
}

:deep(.search-input .el-input-group__append) {
  border-radius: 0 50px 50px 0;
  background: #409eff;
  border: none;
  box-shadow: none;
}

:deep(.search-input .el-input-group__append .el-button) {
  background: transparent;
  border: none;
  color: #fff;
  font-weight: 600;
}

/* ========== 商品列表头部 ========== */
.products-header {
  max-width: 1200px;
  margin: 0 auto 30px;
  padding: 0 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.header-left {
  display: flex;
  align-items: baseline;
  gap: 12px;
}

.page-title {
  font-size: 28px;
  font-weight: 700;
  color: #303133;
  margin: 0;
}

.product-count {
  font-size: 14px;
  color: #909399;
}

/* ========== 商品网格 ========== */
.products-grid {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 60px;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 24px;
}

.product-item {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
  display: flex;
  flex-direction: column;
}

.product-item:hover {
  transform: translateY(-6px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
}

/* 商品图片 */
.product-image-wrapper {
  width: 100%;
  height: 260px;
  position: relative;
  overflow: hidden;
  background: #f5f7fa;
}

.product-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.product-item:hover .product-image {
  transform: scale(1.08);
}

.product-badge {
  position: absolute;
  top: 12px;
  right: 12px;
  background: rgba(255, 193, 7, 0.95);
  color: #fff;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 4px;
  box-shadow: 0 2px 8px rgba(255, 193, 7, 0.4);
}

/* 商品内容 */
.product-content {
  padding: 16px;
  flex: 1;
  display: flex;
  flex-direction: column;
}

.product-name {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 8px 0;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  min-height: 44px;
}

.product-desc {
  font-size: 13px;
  color: #909399;
  margin: 0 0 12px 0;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  flex: 1;
}

.product-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: auto;
  padding-top: 12px;
  border-top: 1px solid #f0f0f0;
}

.price-section {
  display: flex;
  align-items: baseline;
}

.price-label {
  font-size: 14px;
  color: #ff6b6b;
  font-weight: 600;
}

.price-value {
  font-size: 24px;
  color: #ff6b6b;
  font-weight: 700;
  margin-left: 2px;
}

.rating-section {
  display: flex;
  align-items: center;
}

:deep(.rating-section .el-rate) {
  height: 18px;
}

:deep(.rating-section .el-rate__text) {
  font-size: 12px;
  color: #909399;
  margin-left: 4px;
}

/* ========== 悬浮发布按钮 ========== */
.floating-publish-btn {
  position: fixed;
  bottom: 40px;
  right: 40px;
  height: 56px;
  padding: 0 24px;
  border-radius: 28px;
  box-shadow: 0 4px 20px rgba(230, 162, 60, 0.4);
  z-index: 1000;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 600;
  font-size: 15px;
}

.floating-publish-btn:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 30px rgba(230, 162, 60, 0.5);
}

.btn-text {
  font-size: 15px;
}

/* ========== 响应式设计 ========== */
@media (max-width: 768px) {
  .search-section {
    padding: 40px 15px 40px;
  }

  .products-grid {
    grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
    gap: 16px;
    padding: 0 15px 60px;
  }

  .product-image-wrapper {
    height: 200px;
  }

  .page-title {
    font-size: 22px;
  }

  .floating-publish-btn {
    bottom: 20px;
    right: 20px;
    height: 48px;
    padding: 0 20px;
  }

  .btn-text {
    display: none;
  }
}
</style>