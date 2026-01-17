<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { useRouter } from 'vue-router';
import { ElMessageBox } from 'element-plus';
import { SwitchButton, Plus } from '@element-plus/icons-vue';
import { userInfo } from '../api/user';

const router = useRouter();

// 管理员信息
const username = sessionStorage.getItem('username');
const avatar = ref('');

async function getAdminInfo() {
  if (!username) {
    console.log('Header: 未检测到用户名');
    return;
  }
  try {
    const res = await userInfo(username);
    // 移除角色检查，允许所有登录用户访问
    avatar.value = res.data.data.avatar || 'https://cube.elemecdn.com/0/88/03b0d39583f48206768a7534e55bcpng.png';
    sessionStorage.setItem('userId', res.data.data.id);
  } catch (error) {
    console.error('获取用户信息失败:', error);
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
  ElMessageBox.confirm('确认退出系统？','提示',{
    confirmButtonText: '退出', cancelButtonText: '取消', type: 'warning',
    center: true
  }).then(() => {
    sessionStorage.clear();
    router.push({ path: '/login' });
  });
}
</script>

<template>
  <header :class="['admin-header', { shrink: isShrink }]">
    <div class="header-inner">
      <div class="brand-area" @click="router.push('/home/all-products')">
        <span class="logo-text">南哪二手</span>
        <span class="badge-text">交易平台</span>
      </div>

      <nav class="admin-nav">
        <div class="nav-link" @click="router.push('/home/all-products')">首页</div>
      </nav>

      <div class="right-area">

        <div class="action-btn create-btn" @click="router.push('/home/create-product')">
          <el-icon><Plus /></el-icon> <span>发布闲置</span>
        </div>

        <div class="divider"></div>

        <div class="user-profile">
          <img :src="avatar" class="admin-avatar" @click="router.push('/home/dashboard')" title="个人中心"/>
          <div class="logout-btn" @click="logout" title="退出登录">
            <el-icon><SwitchButton /></el-icon>
          </div>
        </div>
      </div>
    </div>
  </header>

  <div class="page-content">
    <slot></slot>
  </div>
</template>

<style scoped>
/* 整体布局变量 */
:root {
  --header-bg: rgba(20, 20, 20, 0.9);
  --header-text: #e0e0e0;
  --accent-color: #409eff;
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
  width: 100%; max-width: 1600px;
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
.page-content { padding-top: 20px; min-height: 6vh; background: #0a0a0a; color: #ccc; }
</style>