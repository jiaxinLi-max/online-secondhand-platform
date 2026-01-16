<template>
  <div class="product-detail-page">
    <!-- 返回按钮 -->
    <div class="back-bar">
      <el-button text @click="$router.back()">
        <el-icon><ArrowLeft /></el-icon>
        返回
      </el-button>
    </div>

    <!-- 主内容区 -->
    <div class="main-content">
      <!-- 左侧图片 -->
      <div class="gallery-section">
        <div class="main-image">
          <img :src="currentImage" :alt="product.title" />
          <span class="quality-badge" v-if="product.rate >= 4.5">优质</span>
        </div>
        <div class="thumb-list" v-if="product.cover?.length > 1">
          <div
            v-for="(img, i) in product.cover"
            :key="i"
            class="thumb"
            :class="{ active: i === currentIndex }"
            @click="currentIndex = i"
          >
            <img :src="img" />
          </div>
        </div>
      </div>

      <!-- 右侧信息 -->
      <div class="info-section">
        <h1 class="title">{{ product.title }}</h1>
        
        <div class="price-box">
          <span class="symbol">¥</span>
          <span class="price">{{ product.price }}</span>
        </div>

        <div class="rating" v-if="product.rate">
          <el-rate v-model="product.rate" disabled show-score text-color="#ff9900" />
        </div>

        <div class="info-item">
          <label>商品描述</label>
          <p>{{ product.description || '暂无描述' }}</p>
        </div>

        <div class="info-item" v-if="product.detail">
          <label>详细说明</label>
          <p>{{ product.detail }}</p>
        </div>

        <div class="specs" v-if="specifications.length">
          <label>商品参数</label>
          <div class="spec-grid">
            <div class="spec-row" v-for="spec in specifications" :key="spec.id">
              <span class="spec-name">{{ spec.item }}</span>
              <span class="spec-value">{{ spec.value }}</span>
            </div>
          </div>
        </div>

        <!-- 顾客操作 -->
        <div class="actions" v-if="role === 'CUSTOMER'">
          <div class="qty-row">
            <span>数量</span>
            <el-input-number v-model="quantity" :min="1" :max="10" />
            <span class="stock-tip" v-if="stockAmount <= 10">仅剩 {{ stockAmount }} 件</span>
          </div>
          <el-button type="warning" size="large" class="cart-btn" @click="addToCart">
            <el-icon><ShoppingCart /></el-icon>
            加入购物车
          </el-button>
        </div>

        <!-- 管理员操作 -->
        <div class="admin-actions" v-if="role === 'MANAGER'">
          <div class="stock-row">
            <span>库存: {{ stockAmount }}</span>
            <el-input-number v-model="newStock" :min="0" />
            <el-button type="primary" @click="updateStock">更新库存</el-button>
          </div>
          <div class="btn-row">
            <el-button type="primary" @click="openEditDialog">编辑商品</el-button>
            <el-button type="danger" @click="deleteProduct">删除商品</el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 评论区 -->
    <div class="comments-section">
      <div class="section-header">
        <h2>用户评价 ({{ comments.length }})</h2>
        <el-button v-if="role === 'CUSTOMER'" type="primary" @click="showForm = !showForm">
          {{ showForm ? '收起' : '发表评价' }}
        </el-button>
      </div>

      <!-- 评价表单 -->
      <div class="comment-form" v-if="showForm">
        <el-input v-model="commentContent" type="textarea" :rows="3" placeholder="分享你的使用体验..." />
        <div class="form-footer">
          <el-rate v-model="commentScore" show-text :texts="['极差', '失望', '一般', '满意', '惊喜']" />
          <el-button type="primary" :disabled="!commentContent || !commentScore" @click="submitComment">
            提交
          </el-button>
        </div>
      </div>

      <!-- 评论列表 -->
      <div class="comment-list">
        <div class="comment-item" v-for="c in comments" :key="c.id">
          <el-avatar :src="c.avatar" :size="40" />
          <div class="comment-body">
            <div class="comment-top">
              <span class="username">{{ c.username }}</span>
              <span class="time">{{ formatTime(c.time) }}</span>
            </div>
            <el-rate v-model="c.score" disabled size="small" />
            <p class="comment-text">{{ c.content }}</p>
            <div class="comment-footer">
              <span class="like" @click="likeComment(c.id)" v-if="role === 'CUSTOMER'">
                ❤️ {{ c.likes || 0 }}
              </span>
              <el-button 
                v-if="role === 'MANAGER' || c.userId === currentUserId" 
                type="danger" text size="small" 
                @click="delComment(c.id)"
              >
                删除
              </el-button>
            </div>
          </div>
        </div>
        <el-empty v-if="!comments.length" description="暂无评价" />
      </div>
    </div>

    <!-- 编辑弹窗 -->
    <el-dialog v-model="showEditDialog" title="编辑商品" width="600px">
      <el-form :model="editForm" label-width="80px">
        <el-form-item label="标题">
          <el-input v-model="editForm.title" />
        </el-form-item>
        <el-form-item label="价格">
          <el-input-number v-model="editForm.price" :min="0" :precision="2" />
        </el-form-item>
        <el-form-item label="描述">
          <el-input v-model="editForm.description" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="详情">
          <el-input v-model="editForm.detail" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="规格">
          <div class="spec-edit" v-for="(s, i) in editSpecs" :key="i">
            <el-input v-model="s.item" placeholder="名称" style="width: 120px" />
            <el-input v-model="s.value" placeholder="值" style="width: 180px" />
            <el-button text type="danger" @click="editSpecs.splice(i, 1)">删除</el-button>
          </div>
          <el-button text type="primary" @click="editSpecs.push({ item: '', value: '' })">+ 添加</el-button>
        </el-form-item>
        <el-form-item label="图片">
          <el-upload
            v-model:file-list="fileList"
            action="#"
            list-type="picture-card"
            :http-request="() => {}"
            :on-change="handleUpload"
            :on-remove="handleRemove"
          >
            <el-icon><Plus /></el-icon>
          </el-upload>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showEditDialog = false">取消</el-button>
        <el-button type="primary" @click="saveProduct">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox, type UploadFile } from 'element-plus'
import { ArrowLeft, ShoppingCart, Plus } from '@element-plus/icons-vue'
import { 
  getProduct, updateProductInfo, deleteTheProduct, 
  getStockpile, updateStockpile, type Product, type Specification 
} from '../../api/product'
import { addCart } from '../../api/cart'
import { getTheAllComment, createComment, deleteComment, likeComment as likeCommentApi, type Comment } from '../../api/comment'
import { getUserInfo } from '../../api/user'
import { getImage } from '../../api/tools'

const route = useRoute()
const router = useRouter()
const productId = route.params.productId as string
const currentUserId = Number(sessionStorage.getItem('userId'))
const role = sessionStorage.getItem('role') || ''

// 商品数据
const product = ref<Partial<Product>>({})
const specifications = ref<Specification[]>([])
const stockAmount = ref(0)
const currentIndex = ref(0)
const quantity = ref(1)
const newStock = ref(0)

// 评论数据
const comments = ref<(Comment & { username: string; avatar: string })[]>([])
const showForm = ref(false)
const commentContent = ref('')
const commentScore = ref(0)

// 编辑数据
const showEditDialog = ref(false)
const editForm = ref<Partial<Product>>({})
const editSpecs = ref<{ item: string; value: string }[]>([])
const fileList = ref<UploadFile[]>([])

const currentImage = computed(() => 
  product.value.cover?.[currentIndex.value] || 'https://via.placeholder.com/400'
)

// 加载商品
async function loadProduct() {
  try {
    const res = await getProduct(productId)
    if (res.data.code == 200) {
      product.value = res.data.data
      specifications.value = res.data.data.specifications || []
    }
  } catch (e) { console.error(e) }
}

// 加载库存
async function loadStock() {
  try {
    const res = await getStockpile(productId)
    if (res.data.code == 200) stockAmount.value = res.data.data.amount
  } catch (e) { console.error(e) }
}

// 加载评论
async function loadComments() {
  try {
    const res = await getTheAllComment(productId)
    if (res.data.code == 200) {
      const list = res.data.data || []
      comments.value = await Promise.all(
        list.map(async (c: Comment) => {
          let username = '用户', avatar = ''
          try {
            const u = await getUserInfo(c.userId)
            if (u.data.code == 200) {
              username = u.data.data.username
              avatar = u.data.data.avatar
            }
          } catch {}
          return { ...c, username, avatar }
        })
      )
    }
  } catch (e) { console.error(e) }
}

// 加入购物车
async function addToCart() {
  const userId = sessionStorage.getItem('userId')
  if (!userId) return ElMessage.error('请先登录')
  try {
    const res = await addCart(Number(userId), Number(productId), quantity.value)
    if (res.data.code === '200') ElMessage.success('已加入购物车')
    else ElMessage.error(res.data.msg || '添加失败')
  } catch { ElMessage.error('添加失败') }
}

// 更新库存
async function updateStock() {
  try {
    const res = await updateStockpile({ productId, amount: newStock.value })
    if (res.data.code == 200) {
      stockAmount.value = newStock.value
      ElMessage.success('库存已更新')
    }
  } catch { ElMessage.error('更新失败') }
}

// 删除商品
async function deleteProduct() {
  try {
    await ElMessageBox.confirm('确定删除该商品？', '提示', { type: 'warning' })
    const res = await deleteTheProduct(productId)
    if (res.data.code == 200) {
      ElMessage.success('已删除')
      router.push('/home/all-products')
    }
  } catch {}
}

// 打开编辑弹窗
function openEditDialog() {
  editForm.value = { ...product.value }
  editSpecs.value = specifications.value.map(s => ({ item: s.item, value: s.value }))
  fileList.value = (product.value.cover || []).map((url, i) => ({
    name: `img${i}`, url, uid: Date.now() + i, status: 'success'
  }))
  showEditDialog.value = true
}

// 图片上传
async function handleUpload(file: UploadFile, list: UploadFile[]) {
  if (!file.raw) return
  try {
    const res = await getImage(file.raw)
    if (res?.code === '200') {
      file.url = res.data
      fileList.value = list
    } else {
      list.pop()
      fileList.value = list
    }
  } catch { list.pop(); fileList.value = list }
}

function handleRemove(file: UploadFile) {
  fileList.value = fileList.value.filter(f => f.uid !== file.uid)
}

// 保存商品
async function saveProduct() {
  const payload = {
    ...editForm.value,
    specifications: editSpecs.value,
    cover: fileList.value.map(f => f.url).filter(Boolean)
  }
  try {
    const res = await updateProductInfo(payload as any)
    if (res.data.code == 200) {
      ElMessage.success('保存成功')
      showEditDialog.value = false
      loadProduct()
    }
  } catch { ElMessage.error('保存失败') }
}

// 提交评论
async function submitComment() {
  if (!sessionStorage.getItem('token')) return ElMessage.error('请先登录')
  try {
    const res = await createComment({
      userId: currentUserId,
      productId: Number(productId),
      content: commentContent.value,
      score: commentScore.value
    })
    if (res.data.code == 200) {
      ElMessage.success('评价成功')
      commentContent.value = ''
      commentScore.value = 0
      showForm.value = false
      loadComments()
    }
  } catch { ElMessage.error('提交失败') }
}

// 点赞
async function likeComment(id: number) {
  try {
    const res = await likeCommentApi(id, currentUserId)
    if (res.data.code == 200) loadComments()
  } catch {}
}

// 删除评论
async function delComment(id: number) {
  try {
    await ElMessageBox.confirm('删除该评论？', '提示')
    const res = await deleteComment(id)
    if (res.data.code == 200) {
      ElMessage.success('已删除')
      loadComments()
    }
  } catch {}
}

function formatTime(t: string) {
  const d = new Date(t)
  return `${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`
}

onMounted(() => {
  loadProduct()
  loadStock()
  loadComments()
})
</script>

<style scoped>
.product-detail-page {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
  background: #f5f7fa;
  min-height: 100vh;
}

.back-bar {
  margin-bottom: 20px;
}

.main-content {
  display: flex;
  gap: 40px;
  background: #fff;
  padding: 30px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.08);
}

/* 图片区 */
.gallery-section {
  flex: 0 0 400px;
}

.main-image {
  position: relative;
  width: 400px;
  height: 400px;
  border-radius: 8px;
  overflow: hidden;
  background: #f5f5f5;
}

.main-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.quality-badge {
  position: absolute;
  top: 12px;
  right: 12px;
  background: linear-gradient(135deg, #ff9500, #ff5e3a);
  color: #fff;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
}

.thumb-list {
  display: flex;
  gap: 10px;
  margin-top: 15px;
}

.thumb {
  width: 60px;
  height: 60px;
  border-radius: 6px;
  overflow: hidden;
  cursor: pointer;
  border: 2px solid transparent;
  transition: border-color 0.2s;
}

.thumb.active {
  border-color: #ff9500;
}

.thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* 信息区 */
.info-section {
  flex: 1;
}

.title {
  font-size: 24px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 20px;
  line-height: 1.4;
}

.price-box {
  background: linear-gradient(135deg, #ff6b6b, #ee5a24);
  color: #fff;
  padding: 15px 20px;
  border-radius: 8px;
  margin-bottom: 20px;
}

.price-box .symbol {
  font-size: 18px;
}

.price-box .price {
  font-size: 32px;
  font-weight: 700;
}

.rating {
  margin-bottom: 20px;
}

.info-item {
  margin-bottom: 20px;
}

.info-item label {
  display: block;
  font-size: 14px;
  color: #909399;
  margin-bottom: 8px;
}

.info-item p {
  color: #606266;
  line-height: 1.6;
  margin: 0;
}

.specs label {
  display: block;
  font-size: 14px;
  color: #909399;
  margin-bottom: 10px;
}

.spec-grid {
  background: #f9f9f9;
  border-radius: 8px;
  padding: 15px;
}

.spec-row {
  display: flex;
  padding: 8px 0;
  border-bottom: 1px dashed #eee;
}

.spec-row:last-child {
  border-bottom: none;
}

.spec-name {
  width: 100px;
  color: #909399;
  flex-shrink: 0;
}

.spec-value {
  color: #303133;
}

/* 操作区 */
.actions {
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid #eee;
}

.qty-row {
  display: flex;
  align-items: center;
  gap: 15px;
  margin-bottom: 20px;
}

.stock-tip {
  color: #ff6b6b;
  font-size: 13px;
}

.cart-btn {
  width: 100%;
  height: 50px;
  font-size: 16px;
  border-radius: 25px;
}

.admin-actions {
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid #eee;
}

.stock-row {
  display: flex;
  align-items: center;
  gap: 15px;
  margin-bottom: 15px;
}

.btn-row {
  display: flex;
  gap: 10px;
}

/* 评论区 */
.comments-section {
  background: #fff;
  margin-top: 30px;
  padding: 30px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.08);
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.section-header h2 {
  font-size: 18px;
  margin: 0;
}

.comment-form {
  background: #f9f9f9;
  padding: 20px;
  border-radius: 8px;
  margin-bottom: 20px;
}

.form-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 15px;
}

.comment-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.comment-item {
  display: flex;
  gap: 15px;
  padding-bottom: 20px;
  border-bottom: 1px solid #f0f0f0;
}

.comment-item:last-child {
  border-bottom: none;
}

.comment-body {
  flex: 1;
}

.comment-top {
  display: flex;
  justify-content: space-between;
  margin-bottom: 5px;
}

.username {
  font-weight: 500;
  color: #303133;
}

.time {
  color: #909399;
  font-size: 13px;
}

.comment-text {
  color: #606266;
  line-height: 1.6;
  margin: 10px 0;
}

.comment-footer {
  display: flex;
  align-items: center;
  gap: 15px;
}

.like {
  cursor: pointer;
  font-size: 14px;
  color: #909399;
  transition: color 0.2s;
}

.like:hover {
  color: #ff6b6b;
}

/* 编辑弹窗 */
.spec-edit {
  display: flex;
  gap: 10px;
  margin-bottom: 10px;
}

/* 响应式 */
@media (max-width: 900px) {
  .main-content {
    flex-direction: column;
  }
  
  .gallery-section {
    flex: none;
    width: 100%;
  }
  
  .main-image {
    width: 100%;
    height: 300px;
  }
}
</style>
