<!--<template>-->
<!--  <el-main class="product-list bgimage">-->
<!--    <div class="top-section">-->

<!--      <div class="side-card category-card">-->
<!--        <div class="side-header">-->
<!--          <span class="header-icon">📚</span>-->
<!--          <span class="header-text">图书分类</span>-->
<!--        </div>-->

<!--        <div class="side-columns-list">-->
<!--          <div-->
<!--              v-for="(column, index) in columns.slice(0, 10)"-->
<!--              :key="column.id"-->
<!--              class="side-column-item"-->
<!--              @click.stop="goToColumnDetail(column.id)"-->
<!--          >-->
<!--            <span class="col-dot"></span>-->
<!--            {{ column.theme }}-->
<!--          </div>-->
<!--        </div>-->

<!--        <div class="side-footer" @click.stop="goToColumns">-->
<!--          <span>全部分类</span>-->
<!--          <el-icon><ArrowRight /></el-icon>-->
<!--        </div>-->
<!--      </div>-->

<!--      <div class="carousel-container">-->
<!--        <el-carousel-->
<!--            height="380px"-->
<!--            :interval="4000"-->
<!--            trigger="click"-->
<!--            type="card"-->
<!--            arrow="hover"-->
<!--            class="ad-carousel"-->
<!--        >-->
<!--          <el-carousel-item-->
<!--              v-for="ad in advertisements"-->
<!--              :key="ad.id"-->
<!--              class="ad-carousel-item"-->
<!--          >-->
<!--            <div class="ad-card-inner" @click="goToProductDetail(ad.productId)">-->
<!--              <div class="ad-info">-->
<!--                <h2 class="ad-title">{{ ad.title }}</h2>-->
<!--                <p class="ad-desc">{{ ad.content || '探索更多精彩内容，尽在书海...' }}</p>-->
<!--                <el-button type="primary" round class="ad-btn">立即查看</el-button>-->
<!--              </div>-->
<!--              <div class="ad-image-wrapper">-->
<!--                <img :src="ad.imgUrl" :alt="ad.title" class="ad-img" />-->
<!--              </div>-->
<!--            </div>-->
<!--          </el-carousel-item>-->
<!--        </el-carousel>-->
<!--      </div>-->

<!--      <div class="side-card rank-card">-->
<!--        <div class="side-header rank-header">-->
<!--          <span class="header-icon">🏆</span>-->
<!--          <span class="header-text">热销榜单</span>-->
<!--        </div>-->

<!--        <div class="side-rank-list">-->
<!--          <div-->
<!--              v-for="(product, index) in products.slice(0, 10)"-->
<!--              :key="product.id"-->
<!--              class="side-rank-item"-->
<!--              @click.stop="goToProductDetail(product.id)"-->
<!--          >-->
<!--            <span class="rank-num" :class="'rank-' + (index + 1)">{{ index + 1 }}</span>-->
<!--            <span class="rank-name">{{ product.title }}</span>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->

<!--    <div class="section-title-bar">-->
<!--      <h2>全部书籍</h2>-->
<!--      <span class="subtitle">海量好书任你挑选</span>-->
<!--    </div>-->

<!--    <div class="all-books-grid">-->
<!--      <div-->
<!--          v-for="product in products"-->
<!--          :key="product.id"-->
<!--          class="product-card"-->
<!--          @click="goToProductDetail(product.id)"-->
<!--      >-->
<!--        <div class="card-image-box">-->
<!--          <img-->
<!--              :src="Array.isArray(product.cover) && product.cover.length > 0 ? product.cover[0] : 'https://via.placeholder.com/150'"-->
<!--              loading="lazy"-->
<!--              alt="Product Cover"-->
<!--          />-->
<!--          <div class="hover-overlay">-->
<!--            <span>点击详情</span>-->
<!--          </div>-->
<!--        </div>-->

<!--        <div class="card-info">-->
<!--          <h3 class="product-title" :title="product.title">{{ product.title }}</h3>-->
<!--          <div class="product-meta">-->
<!--            <div class="product-price">-->
<!--              <span class="currency">￥</span>-->
<!--              <span class="amount">{{ product.price }}</span>-->
<!--            </div>-->
<!--            <div class="cart-icon-btn">GO</div>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->
<!--  </el-main>-->
<!--</template>-->

<!--<script setup lang="ts">-->
<!--import { ref, onMounted } from 'vue';-->
<!--import { useRouter } from 'vue-router';-->
<!--import { getAllProduct, Product, getRankProduct } from '../../api/product.ts';-->
<!--import { getAllAdvertisement, Advertisement } from '../../api/advertisement.ts';-->
<!--import { getAllColumns } from '../../api/columns';-->

<!--const products = ref<Product[]>([]);-->
<!--async function get_getRankproducts() {-->
<!--  try {-->
<!--    const res = await getRankProduct();-->
<!--    console.log("get_getRankproducts",res);-->
<!--    if (res.data && Array.isArray(res.data.data)) {-->
<!--      products.value = res.data.data;-->
<!--      console.log(res.data);-->
<!--    } else {-->
<!--      console.error('获取数据失败：响应格式不符合预期');-->
<!--    }-->
<!--  } catch (error) {-->
<!--    console.error('获取商店列表失败:', error);-->
<!--  }-->
<!--}-->

<!--function goToProductDetail(productId: number) {-->
<!--  router.push({ path: `/home/product/${productId}` });-->
<!--}-->




<!--interface Column {-->
<!--  id: number;-->
<!--  theme: string;-->
<!--  description: string;-->
<!--  covers: string[];-->
<!--}-->

<!--const columns = ref<Column[]>([]);-->

<!--const fetchAllColumns = async () => {-->
<!--  try {-->
<!--    const res = await getAllColumns();-->
<!--    if (res.data.code === '200') {-->
<!--      columns.value = res.data.data;-->
<!--    }-->
<!--  } catch (error) {-->
<!--    console.error("获取所有栏目失败:", error);-->
<!--  }-->
<!--};-->

<!--const router = useRouter();-->
<!--const advertisements = ref<Advertisement[]>([]);-->

<!--async function fetchAdvertisements() {-->
<!--  try {-->
<!--    const res = await getAllAdvertisement();-->
<!--    if (res.data && Array.isArray(res.data.data)) {-->
<!--      advertisements.value = res.data.data;-->
<!--    }-->
<!--  } catch (error) { console.error('获取广告失败:', error); }-->
<!--}-->

<!--const hotProducts = ref<Product[]>([]);-->

<!--async function fetchHotProducts() {-->
<!--  try {-->
<!--    const res = await getRankProduct();-->
<!--    const list = res.data.data || [];-->
<!--    hotProducts.value = list.slice(0, 4);-->
<!--  } catch (error) { console.error("获取热门书籍失败:", error); }-->
<!--}-->

<!--async function get_getAllproducts() {-->
<!--  try {-->
<!--    const res = await getAllProduct();-->
<!--    if (res.data && Array.isArray(res.data.data)) {-->
<!--      products.value = res.data.data;-->
<!--    }-->
<!--  } catch (error) { console.error('获取商品列表失败:', error); }-->
<!--}-->

<!--function goToColumns() {-->
<!--  router.push('/home/all-columns');-->
<!--}-->

<!--function goToRankings() {-->
<!--  router.push('/home/rankings');-->
<!--}-->

<!--const goToColumnDetail = (columnId: number) => {-->
<!--  router.push({ path: `/home/columns/${columnId}` });-->
<!--};-->


<!--onMounted(() => {-->
<!--  get_getAllproducts();-->
<!--  fetchHotProducts();-->
<!--  fetchAdvertisements();-->
<!--  fetchAllColumns();-->
<!--  get_getRankproducts();-->
<!--});-->
<!--</script>-->

<!--<style scoped>-->
<!--/* ======== 基础设置 ======== */-->
<!--.bgimage {-->
<!--  background: #f0f2f5; /*稍微深一点的灰白，突出白色卡片*/-->
<!--  min-height: 100vh;-->
<!--  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', Arial, sans-serif;-->
<!--  padding: 0; /* 让 main 撑满 */-->
<!--  padding-bottom: 60px;-->
<!--}-->

<!--/* 顶部布局容器 */-->
<!--.top-section {-->
<!--  width: 100%;-->
<!--  max-width: 1440px; /* 增加宽度 */-->
<!--  margin: 20px auto;-->
<!--  padding: 0 20px;-->
<!--  display: grid;-->
<!--  /* 左侧栏 | 中间轮播 | 右侧栏 - 比例调整 */-->
<!--  grid-template-columns: 260px 1fr 260px;-->
<!--  gap: 24px;-->
<!--  align-items: stretch;-->
<!--}-->

<!--/* ======== 侧边栏通用卡片 ======== */-->
<!--.side-card {-->
<!--  background: #fff;-->
<!--  border-radius: 16px;-->
<!--  display: flex;-->
<!--  flex-direction: column;-->
<!--  overflow: hidden;-->
<!--  box-shadow: 0 4px 20px rgba(0,0,0,0.05);-->
<!--  height: 420px; /* 和轮播高度区配（轮播380+上下边距/阴影） */-->
<!--  border: 1px solid #fff;-->
<!--}-->

<!--.side-header {-->
<!--  padding: 16px 20px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 8px;-->
<!--  border-bottom: 1px solid #f2f2f2;-->
<!--}-->

<!--/* 分类特定的头部颜色 */-->
<!--.category-card .side-header {-->
<!--  background: linear-gradient(135deg, #e3f2fd 0%, #ffffff 100%);-->
<!--}-->
<!--.category-card .header-text { color: #1976d2; font-weight: 700; font-size: 18px; }-->

<!--/* 排行榜特定的头部颜色 */-->
<!--.rank-card .side-header {-->
<!--  background: linear-gradient(135deg, #fff3e0 0%, #ffffff 100%);-->
<!--}-->
<!--.rank-card .header-text { color: #ed6c02; font-weight: 700; font-size: 18px; }-->

<!--.header-icon { font-size: 20px; }-->

<!--/* 列表区域 */-->
<!--.side-columns-list, .side-rank-list {-->
<!--  flex: 1;-->
<!--  overflow-y: auto;-->
<!--  padding: 10px 0;-->
<!--}-->

<!--/* 滚动条美化 */-->
<!--.side-columns-list::-webkit-scrollbar, .side-rank-list::-webkit-scrollbar {-->
<!--  width: 4px;-->
<!--}-->
<!--.side-columns-list::-webkit-scrollbar-thumb { background: #e0e0e0; border-radius: 4px;}-->

<!--/* &#45;&#45;&#45;&#45; 分类列表项 &#45;&#45;&#45;&#45; */-->
<!--.side-column-item {-->
<!--  padding: 10px 20px;-->
<!--  font-size: 15px;-->
<!--  color: #555;-->
<!--  cursor: pointer;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  transition: all 0.2s;-->
<!--}-->
<!--.side-column-item:hover {-->
<!--  background-color: #f0f9ff;-->
<!--  color: #1976d2;-->
<!--  padding-left: 24px; /* 悬停右移效果 */-->
<!--}-->
<!--.col-dot {-->
<!--  width: 6px;-->
<!--  height: 6px;-->
<!--  background: #ccc;-->
<!--  border-radius: 50%;-->
<!--  margin-right: 10px;-->
<!--  transition: background 0.2s;-->
<!--}-->
<!--.side-column-item:hover .col-dot { background: #1976d2; }-->

<!--/* &#45;&#45;&#45;&#45; 排行榜列表项 &#45;&#45;&#45;&#45; */-->
<!--.side-rank-item {-->
<!--  padding: 9px 20px;-->
<!--  font-size: 14px;-->
<!--  color: #444;-->
<!--  cursor: pointer;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  white-space: nowrap;-->
<!--  overflow: hidden;-->
<!--  text-overflow: ellipsis;-->
<!--}-->
<!--.side-rank-item:hover { background-color: #fff8f0; }-->

<!--.rank-num {-->
<!--  width: 20px;-->
<!--  height: 20px;-->
<!--  line-height: 20px;-->
<!--  text-align: center;-->
<!--  border-radius: 4px;-->
<!--  font-size: 12px;-->
<!--  font-weight: bold;-->
<!--  color: #999;-->
<!--  background: #f5f5f5;-->
<!--  margin-right: 10px;-->
<!--  flex-shrink: 0;-->
<!--}-->
<!--/* 前三名高亮 */-->
<!--.rank-1 { background: #ffc107; color: #fff; text-shadow: 0 1px 1px rgba(0,0,0,0.2); } /* 金 */-->
<!--.rank-2 { background: #cfd8dc; color: #fff; text-shadow: 0 1px 1px rgba(0,0,0,0.2); } /* 银 */-->
<!--.rank-3 { background: #d7ccc8; color: #fff; text-shadow: 0 1px 1px rgba(0,0,0,0.2); } /* 铜 */-->

<!--.rank-name {-->
<!--  overflow: hidden;-->
<!--  text-overflow: ellipsis;-->
<!--}-->

<!--.side-footer {-->
<!--  padding: 12px;-->
<!--  text-align: center;-->
<!--  font-size: 13px;-->
<!--  color: #888;-->
<!--  cursor: pointer;-->
<!--  border-top: 1px solid #f5f5f5;-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--  gap: 4px;-->
<!--}-->
<!--.side-footer:hover { color: #1976d2; }-->


<!--/* ======== 广告轮播 ======== */-->
<!--.carousel-container {-->
<!--  overflow: visible; /* 允许阴影溢出 */-->
<!--}-->

<!--/* 覆盖 Element Plus 样式 */-->
<!--:deep(.el-carousel__mask) {-->
<!--  background-color: #fff;-->
<!--  opacity: 0.4;-->
<!--}-->

<!--.ad-carousel-item {-->
<!--  border-radius: 12px;-->
<!--  /* 解决 transform 导致的圆角失效 */-->
<!--  overflow: hidden;-->
<!--}-->

<!--.ad-card-inner {-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  display: flex;-->
<!--  background: #fff;-->
<!--  /* 增加一个微妙的渐变背景 */-->
<!--  background: linear-gradient(120deg, #ffffff 30%, #f0f7ff 100%);-->
<!--  cursor: pointer;-->
<!--  position: relative;-->
<!--}-->

<!--.ad-info {-->
<!--  flex: 1;-->
<!--  padding: 40px;-->
<!--  display: flex;-->
<!--  flex-direction: column;-->
<!--  justify-content: center;-->
<!--  align-items: flex-start;-->
<!--  z-index: 2;-->
<!--}-->

<!--.ad-title {-->
<!--  font-size: 28px;-->
<!--  font-weight: 800;-->
<!--  color: #333;-->
<!--  margin-bottom: 16px;-->
<!--  line-height: 1.2;-->
<!--}-->

<!--.ad-desc {-->
<!--  font-size: 16px;-->
<!--  color: #666;-->
<!--  margin-bottom: 24px;-->
<!--  line-height: 1.5;-->
<!--  display: -webkit-box;-->
<!--  -webkit-line-clamp: 2;-->
<!--  -webkit-box-orient: vertical;-->
<!--  overflow: hidden;-->
<!--}-->

<!--.ad-btn {-->
<!--  padding: 10px 28px;-->
<!--  font-weight: 600;-->
<!--  background: linear-gradient(90deg, #409eff, #337ecc);-->
<!--  border: none;-->
<!--  box-shadow: 0 4px 12px rgba(64,158,255,0.4);-->
<!--}-->

<!--.ad-image-wrapper {-->
<!--  flex: 0 0 55%; /* 图片占宽度的 55% */-->
<!--  height: 100%;-->
<!--  overflow: hidden;-->
<!--  position: relative;-->
<!--}-->

<!--.ad-img {-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  object-fit: cover;-->
<!--  /* 斜切效果 */-->
<!--  mask-image: linear-gradient(to right, transparent 0%, black 20%);-->
<!--  -webkit-mask-image: linear-gradient(to right, transparent 0%, black 15%);-->
<!--}-->


<!--/* ======== 下方书籍网格 (重点修改) ======== */-->
<!--.section-title-bar {-->
<!--  max-width: 1440px;-->
<!--  margin: 40px auto 20px;-->
<!--  padding: 0 20px;-->
<!--  display: flex;-->
<!--  align-items: baseline;-->
<!--  gap: 12px;-->
<!--}-->
<!--.section-title-bar h2 {-->
<!--  font-size: 24px;-->
<!--  color: #333;-->
<!--  margin: 0;-->
<!--}-->
<!--.section-title-bar .subtitle {-->
<!--  font-size: 14px;-->
<!--  color: #999;-->
<!--}-->

<!--.all-books-grid {-->
<!--  max-width: 1440px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--  display: grid;-->
<!--  /* 关键：使用 Grid 布局，最小宽度 180px，自动填满 */-->
<!--  grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));-->
<!--  gap: 32px;-->
<!--}-->

<!--.product-card {-->
<!--  background: #fff;-->
<!--  border-radius: 12px;-->
<!--  transition: all 0.3s ease;-->
<!--  cursor: pointer;-->
<!--  position: relative;-->
<!--  overflow: hidden;-->
<!--  border: 1px solid transparent;-->
<!--  display: flex;-->
<!--  flex-direction: column;-->
<!--}-->

<!--.product-card:hover {-->
<!--  transform: translateY(-8px); /* 上浮 */-->
<!--  box-shadow: 0 12px 24px rgba(0,0,0,0.1);-->
<!--  border-color: #e0e0e0;-->
<!--}-->

<!--.card-image-box {-->
<!--  width: 100%;-->
<!--  aspect-ratio: 3 / 4; /* 固定图片比例 */-->
<!--  background: #f9f9f9;-->
<!--  position: relative;-->
<!--  overflow: hidden;-->
<!--}-->

<!--.card-image-box img {-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  object-fit: cover;-->
<!--  transition: transform 0.5s ease;-->
<!--}-->

<!--/* 图片悬停放大 */-->
<!--.product-card:hover .card-image-box img {-->
<!--  transform: scale(1.08);-->
<!--}-->

<!--.card-info {-->
<!--  padding: 12px;-->
<!--  flex: 1;-->
<!--  display: flex;-->
<!--  flex-direction: column;-->
<!--  justify-content: space-between;-->
<!--}-->

<!--.product-title {-->
<!--  font-size: 15px;-->
<!--  font-weight: 600;-->
<!--  color: #333;-->
<!--  margin: 0 0 8px 0;-->
<!--  line-height: 1.4;-->
<!--  /* 限制两行，多出显示省略号 */-->
<!--  display: -webkit-box;-->
<!--  -webkit-line-clamp: 2;-->
<!--  -webkit-box-orient: vertical;-->
<!--  overflow: hidden;-->
<!--}-->

<!--.product-meta {-->
<!--  display: flex;-->
<!--  justify-content: space-between;-->
<!--  align-items: center;-->
<!--  margin-top: auto; /* 推到底部 */-->
<!--}-->

<!--.product-price {-->
<!--  color: #f56c6c;-->
<!--  font-weight: 700;-->
<!--}-->
<!--.currency { font-size: 12px; }-->
<!--.amount { font-size: 18px; }-->

<!--.cart-icon-btn {-->
<!--  font-size: 12px;-->
<!--  background: #f2f3f5;-->
<!--  color: #666;-->
<!--  padding: 4px 8px;-->
<!--  border-radius: 4px;-->
<!--  transition: all 0.2s;-->
<!--}-->
<!--.product-card:hover .cart-icon-btn {-->
<!--  background: #ecf5ff;-->
<!--  color: #409eff;-->
<!--}-->
<!--</style>-->
<template>
  <el-main class="secondhand-market">
    <!-- 悬浮发布按钮 -->
    <el-button 
      class="floating-publish-btn" 
      type="warning" 
      size="large"
      @click="goToCreateProduct"
    >
      <el-icon :size="20"><Plus /></el-icon>
      <span class="btn-text">发布闲置</span>
    </el-button>

    <!-- 顶部搜索栏 -->
    <div class="search-section">
      <div class="search-container">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索你想要的二手商品..."
          size="large"
          class="search-input"
          @keyup.enter="handleSearch"
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
          <template #append>
            <el-button type="primary" @click="handleSearch">搜索</el-button>
          </template>
        </el-input>
      </div>
    </div>

    <!-- 分类标签 -->
    <div class="category-section">
      <div class="category-container">
        <div 
          v-for="category in categories" 
          :key="category.id"
          class="category-tag"
          :class="{ active: selectedCategory === category.id }"
          @click="selectCategory(category.id)"
        >
          <span class="category-icon">{{ category.icon }}</span>
          <span class="category-name">{{ category.name }}</span>
        </div>
      </div>
    </div>

    <!-- 商品列表标题栏 -->
    <div class="products-header">
      <div class="header-left">
        <h2 class="page-title">闲置好物</h2>
        <span class="product-count">共 {{ products.length }} 件商品</span>
      </div>
      <div class="header-right">
        <el-select v-model="sortType" placeholder="排序方式" size="default" style="width: 140px">
          <el-option label="最新发布" value="newest" />
          <el-option label="价格从低到高" value="price-asc" />
          <el-option label="价格从高到低" value="price-desc" />
          <el-option label="评分最高" value="rate-desc" />
        </el-select>
      </div>
    </div>

    <!-- 商品网格 -->
    <div class="products-grid">
      <div
        v-for="product in sortedProducts"
        :key="product.id"
        class="product-item"
        @click="goToProductDetail(product.id)"
      >
        <!-- 商品图片 -->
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

        <!-- 商品信息 -->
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

    <!-- 空状态 -->
    <el-empty 
      v-if="products.length === 0" 
      description="暂无商品，快来发布第一个闲置吧！"
      :image-size="200"
    >
      <el-button type="primary" @click="goToCreateProduct">立即发布</el-button>
    </el-empty>
  </el-main>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { getAllProduct, Product, searchProduct } from '../../api/product.ts';
import { Plus, Search, Star } from '@element-plus/icons-vue';
import { ElMessage } from 'element-plus';

const router = useRouter();
const products = ref<Product[]>([]);
const searchKeyword = ref('');
const selectedCategory = ref<number | null>(null);
const sortType = ref('newest');

// 分类数据
const categories = ref([
  { id: null, name: '全部', icon: '🏠' },
  { id: 1, name: '数码产品', icon: '📱' },
  { id: 2, name: '图书教材', icon: '📚' },
  { id: 3, name: '生活用品', icon: '🛋️' },
  { id: 4, name: '运动户外', icon: '⚽' },
  { id: 5, name: '服饰配饰', icon: '👔' },
  { id: 6, name: '其他', icon: '📦' }
]);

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

// 排序后的商品列表
const sortedProducts = computed(() => {
  let filtered = [...products.value];
  
  // 按分类筛选
  if (selectedCategory.value !== null) {
    filtered = filtered.filter(p => 
      p.columnIds?.includes(selectedCategory.value!)
    );
  }
  
  // 排序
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
      // 默认按最新（假设 id 越大越新）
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
    } else {
      console.error('获取数据失败：响应格式不符合预期');
    }
  } catch (error) {
    console.error('获取商品列表失败:', error);
    ElMessage.error('获取商品列表失败');
  }
}

// 搜索商品
async function handleSearch() {
  if (!searchKeyword.value.trim()) {
    fetchAllProducts();
    return;
  }
  
  try {
    const res = await searchProduct(searchKeyword.value);
    if (res.data && Array.isArray(res.data.data)) {
      products.value = res.data.data;
      ElMessage.success(`找到 ${products.value.length} 件相关商品`);
    }
  } catch (error) {
    console.error('搜索失败:', error);
    ElMessage.error('搜索失败，请重试');
  }
}

// 选择分类
function selectCategory(categoryId: number | null) {
  selectedCategory.value = categoryId;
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
  padding: 60px 20px 80px;
  position: relative;
}

.search-section::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 60px;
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

/* ========== 分类标签 ========== */
.category-section {
  margin-top: -40px;
  padding: 0 20px 30px;
  position: relative;
  z-index: 20;
}

.category-container {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  justify-content: center;
}

.category-tag {
  background: #fff;
  padding: 10px 20px;
  border-radius: 25px;
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border: 2px solid transparent;
}

.category-tag:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
}

.category-tag.active {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  border-color: #667eea;
}

.category-icon {
  font-size: 18px;
}

.category-name {
  font-size: 14px;
  font-weight: 500;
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
    padding: 40px 15px 60px;
  }
  
  .category-container {
    gap: 8px;
  }
  
  .category-tag {
    padding: 8px 16px;
    font-size: 13px;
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