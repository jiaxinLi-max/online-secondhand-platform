<!--<script setup lang="ts">-->
<!--import { ref, onMounted, onUnmounted, computed } from 'vue';-->
<!--import { useRouter, useRoute } from 'vue-router';-->
<!--import { ElMessageBox, ElBadge, ElTooltip, ElTag } from 'element-plus';-->
<!--import { User, SwitchButton, Plus, ShoppingCart, Document, ChatSquare } from '@element-plus/icons-vue';-->
<!--import { searchProduct } from '../api/product';-->
<!--import { userInfo } from '../api/user';-->
<!--import { Cart } from '../api/cart';-->
<!--import { parseRole } from '../utils';-->

<!--const router = useRouter();-->
<!--const route = useRoute();-->

<!--// 搜索-->
<!--const searchKeyword = ref('');-->
<!--const suggestions = ref<{ value: string }[]>([]);-->
<!--const showSuggestions = ref(false);-->

<!--async function fetchSuggestions(keyword: string) {-->
<!--  if (!keyword.trim()) {-->
<!--    suggestions.value = [];-->
<!--    return;-->
<!--  }-->
<!--  try {-->
<!--    const res = await searchProduct(keyword);-->
<!--    suggestions.value = res.data.data.map((item: any) => ({ value: item.title || '' })).slice(0, 5);-->
<!--  } catch {-->
<!--    suggestions.value = [];-->
<!--  }-->
<!--}-->

<!--function onInputChange() {-->
<!--  if (searchKeyword.value.trim()) {-->
<!--    fetchSuggestions(searchKeyword.value);-->
<!--    showSuggestions.value = true;-->
<!--  } else showSuggestions.value = false;-->
<!--}-->

<!--function onSelectSuggestion(item: { value: string }) {-->
<!--  searchKeyword.value = item.value;-->
<!--  showSuggestions.value = false;-->
<!--  router.push({ name: 'SearchResults', params: { keyword: item.value } });-->
<!--}-->

<!--function onSearch() {-->
<!--  if (!searchKeyword.value.trim()) return;-->
<!--  showSuggestions.value = false;-->
<!--  router.push({ name: 'SearchResults', params: { keyword: searchKeyword.value.trim() } });-->
<!--}-->

<!--function onKeydown(event: KeyboardEvent) {-->
<!--  if (event.key === 'Enter') onSearch();-->
<!--}-->

<!--// 用户信息-->
<!--const username = sessionStorage.getItem('username');-->
<!--const role = ref('');-->
<!--const avatar = ref('');-->

<!--async function getUserInfo() {-->
<!--  if (!username) {-->
<!--    role.value = 'tourist';-->
<!--    avatar.value = 'https://bpic.588ku.com/back_origin_min_pic/19/10/22/7d5760a4e3926576c237d950d5964db1.jpg';-->
<!--  }-->
<!--  try {-->
<!--    const res = await userInfo(username);-->
<!--    avatar.value = res.data.data.avatar || 'https://bpic.588ku.com/back_origin_min_pic/19/10/22/7d5760a4e3926576c237d950d5964db1.jpg';-->
<!--    role.value = res.data.data.role;-->
<!--    sessionStorage.setItem('userId', res.data.data.id);-->
<!--  } catch (error) {-->
<!--    console.error('获取用户信息失败:', error);-->
<!--  }-->
<!--}-->

<!--onMounted(() => {-->
<!--  getUserInfo();-->
<!--});-->

<!--// 购物车-->
<!--const cart = ref<Cart[]>([]);-->
<!--const cartItemCount = computed(() => cart.value.reduce((total, item) => total + item.quantity, 0));-->

<!--// 子导航显示-->
<!--const showSubNav = computed(() => ['/home/all-products','/home/rankings','/home/all-columns'].includes(route.path));-->

<!--// 悬浮缩放-->
<!--const isShrink = ref(false);-->
<!--const handleScroll = () => { isShrink.value = window.scrollY > 40; };-->
<!--onMounted(() => window.addEventListener('scroll', handleScroll));-->
<!--onUnmounted(() => window.removeEventListener('scroll', handleScroll));-->

<!--// 退出-->
<!--function logout() {-->
<!--  ElMessageBox.confirm('是否要退出登录？','提示',{-->
<!--    confirmButtonText: '是', cancelButtonText: '否', type: 'warning',-->
<!--    center: true, showClose: false-->
<!--  }).then(() => {-->
<!--    sessionStorage.setItem('token','');-->
<!--    router.push({ path: '/login' });-->
<!--  });-->
<!--}-->
<!--</script>-->

<!--<template>-->
<!--  &lt;!&ndash; Header &ndash;&gt;-->
<!--  <header :class="['detective-header', { shrink: isShrink }]">-->
<!--    <div class="header-inner">-->
<!--      &lt;!&ndash; Logo &ndash;&gt;-->
<!--      <div class="logo" @click="router.push('/home/all-products')">南哪helper</div>-->

<!--      &lt;!&ndash; 搜索栏 &ndash;&gt;-->
<!--      <div class="search-wrapper">-->
<!--        <input-->
<!--            v-model="searchKeyword"-->
<!--            @input="onInputChange"-->
<!--            @keydown="onKeydown"-->
<!--            class="search-bar"-->
<!--            placeholder="输入商品名搜索..."-->
<!--        />-->
<!--        <ul v-if="showSuggestions && suggestions.length" class="suggestions-list">-->
<!--          <li v-for="(item, idx) in suggestions" :key="idx" class="suggestion-item" @click="onSelectSuggestion(item)">-->
<!--            {{ item.value }}-->
<!--          </li>-->
<!--        </ul>-->
<!--      </div>-->

<!--      &lt;!&ndash; 右侧区域 &ndash;&gt;-->
<!--      <div class="right-area">-->


<!--        <div v-if="role==='CUSTOMER'" class="icon-group">-->
<!--          <el-tooltip content="真相笔记">-->
<!--            <div class="icon-btn" @click="router.push('/home/all-postings')"><el-icon><ChatSquare /></el-icon></div>-->
<!--          </el-tooltip>-->

<!--          <el-tooltip content="购物车">-->
<!--            <div class="icon-btn" @click="router.push('/home/cart')">-->
<!--              <el-icon><ShoppingCart /></el-icon>-->
<!--            </div>-->
<!--          </el-tooltip>-->
<!--        </div>-->

<!--        <div v-if="role==='MANAGER'" class="icon-group">-->
<!--          <el-dropdown trigger="click">-->
<!--            <span class="dropdown-trigger"><el-icon><Plus /></el-icon></span>-->
<!--            <template #dropdown>-->
<!--              <el-dropdown-menu>-->
<!--                <el-dropdown-item @click="router.push('/home/create-product')">创建书籍</el-dropdown-item>-->
<!--                <el-dropdown-item @click="router.push('/home/create-columns')">创建栏目</el-dropdown-item>-->
<!--                <el-dropdown-item @click="router.push('/home/create-question')">创建问题</el-dropdown-item>-->
<!--                <el-dropdown-item @click="router.push('/home/all-advertisements')">广告管理</el-dropdown-item>-->
<!--              </el-dropdown-menu>-->
<!--            </template>-->
<!--          </el-dropdown>-->
<!--        </div>-->

<!--        &lt;!&ndash; 游客模式 &ndash;&gt;-->
<!--        <div v-if="role==='tourist'" class="icon-group">-->
<!--          <el-tooltip content="登录以获得更多功能">-->
<!--            <div class="icon-btn" @click="router.push('/login')">-->
<!--              <el-icon><User /></el-icon>-->
<!--            </div>-->
<!--          </el-tooltip>-->
<!--        </div>-->


<!--        <div class="avatar-area">-->
<!--          <img-->
<!--              :src="avatar"-->
<!--              class="user-avatar"-->
<!--              @click="role==='tourist' ? router.push('/login') : router.push('/home/dashboard')"-->
<!--          />-->
<!--        </div>-->

<!--        <div class="logout-area" @click="logout"><el-icon><SwitchButton /></el-icon></div>-->
<!--      </div>-->
<!--    </div>-->
<!--  </header>-->

<!--&lt;!&ndash;  &lt;!&ndash; 子导航固定在 header 底部 &ndash;&gt;&ndash;&gt;-->
<!--&lt;!&ndash;  <div v-if="showSubNav" class="sub-nav">&ndash;&gt;-->
<!--&lt;!&ndash;    <div class="nav-item" @click="router.push('/home/all-products')">全部</div>&ndash;&gt;-->
<!--&lt;!&ndash;    <div class="nav-item" @click="router.push('/home/all-columns')">栏目</div>&ndash;&gt;-->
<!--&lt;!&ndash;    <div class="nav-item" @click="router.push('/home/rankings')">热销榜</div>&ndash;&gt;-->
<!--&lt;!&ndash;  </div>&ndash;&gt;-->

<!--  &lt;!&ndash; 页面内容 &ndash;&gt;-->
<!--  <div class="page-content">-->
<!--    <slot></slot>-->
<!--  </div>-->
<!--</template>-->

<!--<style scoped>-->
<!--/* Header */-->
<!--.detective-header {-->
<!--  position: fixed; top: 0; left: 0; width: 100%; z-index: 2000;-->
<!--  background: rgba(18,18,18,0.75); backdrop-filter: blur(14px);-->
<!--  transition: all 0.25s ease; padding: 22px 40px;-->
<!--  box-shadow: 0 4px 18px rgba(0,0,0,0.42);-->
<!--}-->
<!--.detective-header.shrink { padding: 10px 40px; background: rgba(18,18,18,0.6); backdrop-filter: blur(8px); }-->

<!--.header-inner {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: flex-start; /* 改为靠左 */-->
<!--  gap: 100px; /* 左右间距 */-->
<!--}-->
<!--.logo { font-size:22px; font-weight:600; color:#e7d3a0; letter-spacing:2px; cursor:pointer; user-select:none; transition: all .25s; }-->
<!--.detective-header.shrink .logo { font-size:18px; opacity:0.85; }-->

<!--.search-wrapper { flex:1; max-width:540px; margin-left:40px; position:relative; }-->
<!--.search-bar { width:100%; padding:10px 14px; border-radius:14px; border:none;-->
<!--  background: rgba(255,255,255,0.08); color:#efece6; outline:none; backdrop-filter: blur(12px);-->
<!--  transition: all .3s; }-->
<!--.detective-header.shrink .search-bar { transform: scale(0.92); opacity:0.9; }-->

<!--/* 下拉补全 */-->
<!--.suggestions-list { position:absolute; top:44px; left:0; right:0; background: rgba(10,10,10,0.9);-->
<!--  border-radius:8px; max-height:260px; overflow-y:auto; z-index:3000; padding:6px 0; box-shadow:0 8px 30px rgba(0,0,0,0.5);}-->
<!--.suggestion-item { padding:10px 14px; color:#efece6; cursor:pointer; }-->
<!--.suggestion-item:hover { background: rgba(198,166,103,0.12); color:#fff; }-->

<!--/* 右侧 */-->
<!--.right-area { display:flex; align-items:center; gap:14px; margin-left: -20px;}-->
<!--.role-tag { background:transparent; color:#d7caa8; border-color:transparent; font-weight:600; }-->
<!--.icon-group { display:flex; gap:10px; align-items:center; }-->
<!--.icon-btn { width:44px;height:44px;border-radius:10px;display:flex;align-items:center;justify-content:center;background: rgba(255,255,255,0.03);color:#efece6;cursor:pointer;transition: all .15s; }-->
<!--.icon-btn:hover { background: rgba(198,166,103,0.12); transform: translateY(-2px); }-->

<!--.avatar-area .user-avatar { width:40px;height:40px;border-radius:50%;object-fit:cover;border:2px solid rgba(255,255,255,0.06);cursor:pointer;transition: all .12s; box-shadow:0 2px 8px rgba(0,0,0,0.25);}-->
<!--.avatar-area .user-avatar:hover { transform: translateY(-2px) scale(1.06); box-shadow:0 8px 20px rgba(198,166,103,0.14); }-->

<!--.logout-area {-->
<!--  width: 44px;-->
<!--  height: 44px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  cursor: pointer;-->
<!--  color: #efece6;-->
<!--  border-radius: 8px;-->
<!--  flex-shrink: 0;       /* 防止被挤压 */-->
<!--}-->
<!--.logout-area:hover { background: rgba(255,255,255,0.03); }-->

<!--/* 子导航固定在 header 底部 */-->
<!--.sub-nav {-->
<!--  position: fixed; top: 80px; left:0; width:100%; display:flex; justify-content:center;-->
<!--  gap:30px; background-color:#d7caa8; padding:10px 0; z-index:1900;-->
<!--  box-shadow:0 1px 3px rgba(0,0,0,0.12);-->
<!--}-->
<!--.nav-item { padding:6px 14px; color:#3b3225; font-weight:600; font-size:15px; cursor:pointer; border-radius:6px; transition:.2s; }-->
<!--.nav-item:hover { background-color:rgba(59,50,37,0.95); color:#fff; box-shadow:0 6px 18px rgba(198,166,103,0.12); }-->

<!--/* 页面内容预留 Header + Sub-nav 高度 */-->
<!--.page-content { padding-top: 80px; } /* header 80 + sub-nav 52 */-->


<!--</style>-->
<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { useRouter } from 'vue-router';
import { ElMessageBox, ElMessage } from 'element-plus';
import { SwitchButton, Plus, dataBoard, Monitor, Setting } from '@element-plus/icons-vue';
import { searchProduct } from '../api/product';
import { userInfo } from '../api/user';

const router = useRouter();

// 搜索 (管理员可能需要搜索商品进行下架/管理)
const searchKeyword = ref('');
const suggestions = ref<{ value: string }[]>([]);
const showSuggestions = ref(false);

async function fetchSuggestions(keyword: string) {
  if (!keyword.trim()) {
    suggestions.value = [];
    return;
  }
  try {
    const res = await searchProduct(keyword);
    suggestions.value = res.data.data.map((item: any) => ({ value: item.title || '' })).slice(0, 5);
  } catch {
    suggestions.value = [];
  }
}

function onInputChange() {
  if (searchKeyword.value.trim()) {
    fetchSuggestions(searchKeyword.value);
    showSuggestions.value = true;
  } else showSuggestions.value = false;
}

function onSelectSuggestion(item: { value: string }) {
  searchKeyword.value = item.value;
  showSuggestions.value = false;
  router.push({ name: 'SearchResults', params: { keyword: item.value } });
}

function onSearch() {
  if (!searchKeyword.value.trim()) return;
  showSuggestions.value = false;
  router.push({ name: 'SearchResults', params: { keyword: searchKeyword.value.trim() } });
}

function onKeydown(event: KeyboardEvent) {
  if (event.key === 'Enter') onSearch();
}

// 管理员信息
const username = sessionStorage.getItem('username');
const avatar = ref('');

async function getAdminInfo() {
  if (!username) {
    ElMessage.warning('未检测到登录信息，请登录');
    router.push('/login');
    return;
  }
  try {
    const res = await userInfo(username);
    // 简单校验一下权限，虽然前端只是辅助，后端才是核心
    if (res.data.data.role !== 'MANAGER') {
      ElMessage.error('非管理员账号，无法访问后台');
      router.push('/login');
      return;
    }
    avatar.value = res.data.data.avatar || 'https://cube.elemecdn.com/0/88/03b0d39583f48206768a7534e55bcpng.png';
    sessionStorage.setItem('userId', res.data.data.id);
  } catch (error) {
    console.error('获取管理员信息失败:', error);
  }
}

onMounted(() => {
  getAdminInfo();
  window.addEventListener('scroll', handleScroll);
});

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll);
});

// 悬浮缩放效果
const isShrink = ref(false);
const handleScroll = () => { isShrink.value = window.scrollY > 40; };

// 退出
function logout() {
  ElMessageBox.confirm('确认退出管理后台？','提示',{
    confirmButtonText: '退出', cancelButtonText: '取消', type: 'warning',
    center: true
  }).then(() => {
    sessionStorage.clear();
    router.push({ path: '/login' });
  });
}
</script>

<template>
  <!-- Header -->
  <header :class="['admin-header', { shrink: isShrink }]">
    <div class="header-inner">
      <!-- Logo / Title -->
      <div class="brand-area" @click="router.push('/home/dashboard')">
        <span class="logo-text">南哪二手</span>
        <span class="badge-text">管理后台</span>
      </div>

      <!-- 快捷导航 (平铺显示常用功能，比下拉更高效) -->
      <nav class="admin-nav">
        <div class="nav-link" @click="router.push('/home/all-products')">商品管理</div>

        <div class="nav-link" @click="router.push('/home/all-advertisements')">广告配置</div>
      </nav>

      <!-- 搜索栏 -->
      <div class="search-wrapper">
        <input
            v-model="searchKeyword"
            @input="onInputChange"
            @keydown="onKeydown"
            class="search-bar"
            placeholder="搜索商品 ID 或名称..."
        />
        <ul v-if="showSuggestions && suggestions.length" class="suggestions-list">
          <li v-for="(item, idx) in suggestions" :key="idx" class="suggestion-item" @click="onSelectSuggestion(item)">
            {{ item.value }}
          </li>
        </ul>
      </div>

      <!-- 右侧操作区 -->
      <div class="right-area">

        <!-- 快速创建下拉 -->
        <el-dropdown trigger="click">
          <div class="action-btn create-btn">
            <el-icon><Plus /></el-icon> <span>新建</span>
          </div>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item @click="router.push('/home/create-product')">发布官方商品</el-dropdown-item>

            </el-dropdown-menu>
          </template>
        </el-dropdown>

        <!-- 分割线 -->
        <div class="divider"></div>

        <!-- 头像与退出 -->
        <div class="user-profile">
          <img :src="avatar" class="admin-avatar" @click="router.push('/home/dashboard')" title="个人中心"/>
          <div class="logout-btn" @click="logout" title="退出登录">
            <el-icon><SwitchButton /></el-icon>
          </div>
        </div>
      </div>
    </div>
  </header>

  <!-- 页面内容容器 -->
  <div class="page-content">
    <slot></slot>
  </div>
</template>

<style scoped>
/* 整体布局变量 */
:root {
  --header-bg: rgba(20, 20, 20, 0.9);
  --header-text: #e0e0e0;
  --accent-color: #409eff; /* 管理后台通常用蓝色系更显专业，或者保持原来的金色 */
  --accent-hover: #66b1ff;
}

/* Header 容器 */
.admin-header {
  position: fixed; top: 0; left: 0; width: 100%; z-index: 2000;
  background: var(--header-bg); backdrop-filter: blur(12px);
  border-bottom: 1px solid rgba(255,255,255,0.05);
  transition: all 0.3s ease; padding: 0 40px; height: 70px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.3);
  display: flex; justify-content: center;
}
.admin-header.shrink { height: 60px; background: rgba(20, 20, 20, 0.95); }

.header-inner {
  width: 100%; max-width: 1600px; /* 限制最大宽度，适配超大屏 */
  display: flex; align-items: center; justify-content: space-between;
  height: 100%;
}

/* Brand */
.brand-area { cursor: pointer; display: flex; align-items: center; gap: 8px; user-select: none; }
.logo-text { font-size: 20px; font-weight: 700; color: #fff; letter-spacing: 1px; }
.badge-text {
  font-size: 12px; background: #E6A23C; color: #000;
  padding: 2px 6px; border-radius: 4px; font-weight: 600;
}

/* 中间导航 */
.admin-nav { display: flex; gap: 30px; margin-left: 40px; margin-right: auto; }
.nav-link {
  color: #a0a0a0; font-size: 15px; cursor: pointer; transition: 0.2s; font-weight: 500;
}
.nav-link:hover { color: #fff; }

/* 搜索栏 */
.search-wrapper { position: relative; width: 300px; margin-right: 30px; }
.search-bar {
  width: 100%; padding: 8px 12px; border-radius: 6px; border: 1px solid rgba(255,255,255,0.1);
  background: rgba(255,255,255,0.05); color: #fff; outline: none; transition: 0.3s;
}
.search-bar:focus { border-color: var(--accent-color); background: rgba(0,0,0,0.2); }
.suggestions-list {
  position: absolute; top: 40px; left: 0; width: 100%; background: #1f1f1f;
  border: 1px solid #333; border-radius: 4px; z-index: 3000; max-height: 300px; overflow-y: auto;
}
.suggestion-item { padding: 10px; color: #ccc; cursor: pointer; font-size: 14px; }
.suggestion-item:hover { background: #333; color: #fff; }

/* 右侧区域 */
.right-area { display: flex; align-items: center; gap: 15px; }

/* 新建按钮 */
.action-btn {
  display: flex; align-items: center; gap: 5px; padding: 6px 15px;
  background: var(--accent-color); color: #fff; border-radius: 4px;
  font-size: 14px; cursor: pointer; transition: 0.2s;
}
.action-btn:hover { background: var(--accent-hover); }
.create-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3); }

.divider { width: 1px; height: 24px; background: rgba(255,255,255,0.15); margin: 0 5px; }

/* 用户信息 */
.user-profile { display: flex; align-items: center; gap: 12px; }
.admin-avatar {
  width: 36px; height: 36px; border-radius: 50%; object-fit: cover;
  border: 2px solid rgba(255,255,255,0.1); cursor: pointer; transition: 0.2s;
}
.admin-avatar:hover { border-color: var(--accent-color); }
.logout-btn {
  color: #909399; cursor: pointer; font-size: 20px; padding: 5px; transition: 0.2s; display: flex;
}
.logout-btn:hover { color: #F56C6C; }

/* 内容区域 Padding */
.page-content { padding-top: 80px; min-height: 100vh; background: #0a0a0a; color: #ccc; }
</style>