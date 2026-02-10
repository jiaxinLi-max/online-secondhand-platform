

<!--&lt;!&ndash;<template>&ndash;&gt;-->
<!--&lt;!&ndash;  <div class="create_comment bgimage">&ndash;&gt;-->
<!--&lt;!&ndash;    <h1 class="create-comment-title">创建评价</h1>&ndash;&gt;-->
<!--&lt;!&ndash;    <el-form ref="form" label-width="120px" class="product-form">&ndash;&gt;-->
<!--&lt;!&ndash;      &lt;!&ndash; 基本信息 &ndash;&gt;&ndash;&gt;-->
<!--&lt;!&ndash;      <el-form-item label="评价内容" prop="commentContent" >&ndash;&gt;-->
<!--&lt;!&ndash;        <el-input v-model="content" placeholder="请输入评价内容" ></el-input>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="评分" prop="score">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-rate&ndash;&gt;-->
<!--&lt;!&ndash;            v-model="score"&ndash;&gt;-->
<!--&lt;!&ndash;            :allow-half="true"&ndash;&gt;-->
<!--&lt;!&ndash;            show-text&ndash;&gt;-->
<!--&lt;!&ndash;            :texts="['极差', '失望', '一般', '满意', '惊喜']"&ndash;&gt;-->
<!--&lt;!&ndash;        />&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->



<!--&lt;!&ndash;      <el-form-item>&ndash;&gt;-->
<!--&lt;!&ndash;        <el-button&ndash;&gt;-->
<!--&lt;!&ndash;            @click.prevent="handleCreateComment"&ndash;&gt;-->
<!--&lt;!&ndash;            :disabled="createDisabled"&ndash;&gt;-->
<!--&lt;!&ndash;            type="primary"&ndash;&gt;-->
<!--&lt;!&ndash;            plain&ndash;&gt;-->
<!--&lt;!&ndash;            class="custom-black-button"&ndash;&gt;-->
<!--&lt;!&ndash;        >&ndash;&gt;-->
<!--&lt;!&ndash;          创建评价&ndash;&gt;-->
<!--&lt;!&ndash;        </el-button>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->
<!--&lt;!&ndash;    </el-form>&ndash;&gt;-->
<!--&lt;!&ndash;  </div>&ndash;&gt;-->
<!--&lt;!&ndash;</template>&ndash;&gt;-->

<!--&lt;!&ndash;<script lang="ts" setup>&ndash;&gt;-->
<!--&lt;!&ndash;import { ref, computed,onMounted } from 'vue';&ndash;&gt;-->
<!--&lt;!&ndash;import { ElMessage } from 'element-plus';&ndash;&gt;-->
<!--&lt;!&ndash;import type { UploadFile } from 'element-plus';&ndash;&gt;-->
<!--&lt;!&ndash;import { Plus } from '@element-plus/icons-vue';&ndash;&gt;-->
<!--&lt;!&ndash;import { getImage } from '../../api/tools';&ndash;&gt;-->
<!--&lt;!&ndash;import {useRoute, useRouter} from "vue-router";&ndash;&gt;-->
<!--&lt;!&ndash;import {createComment} from "../../api/comment.ts";&ndash;&gt;-->

<!--&lt;!&ndash;const content = ref('');&ndash;&gt;-->
<!--&lt;!&ndash;const score = ref<number>(); // 修改为对应的类型&ndash;&gt;-->
<!--&lt;!&ndash;console.log("CreateComment 页面加载了");&ndash;&gt;-->
<!--&lt;!&ndash;// 计算属性，检查输入状态&ndash;&gt;-->
<!--&lt;!&ndash;const createDisabled = computed(() => {&ndash;&gt;-->
<!--&lt;!&ndash;  return !content.value || !score.value;&ndash;&gt;-->
<!--&lt;!&ndash;});&ndash;&gt;-->



<!--&lt;!&ndash;async function handleCreateComment() {&ndash;&gt;-->
<!--&lt;!&ndash;  const token = sessionStorage.getItem('token');&ndash;&gt;-->
<!--&lt;!&ndash;  if (!token) {&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.error('请先登录!');&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->

<!--&lt;!&ndash;  const route = useRoute();&ndash;&gt;-->
<!--&lt;!&ndash;  const productId=Number(route.params.productId);&ndash;&gt;-->


<!--&lt;!&ndash;  const payload = {&ndash;&gt;-->
<!--&lt;!&ndash;    userId: Number(sessionStorage.getItem('userId')),&ndash;&gt;-->
<!--&lt;!&ndash;    content: content.value,&ndash;&gt;-->
<!--&lt;!&ndash;    score: score.value,&ndash;&gt;-->
<!--&lt;!&ndash;    productId:productId,&ndash;&gt;-->
<!--&lt;!&ndash;  };&ndash;&gt;-->

<!--&lt;!&ndash;  try {&ndash;&gt;-->
<!--&lt;!&ndash;    const res = await createComment(payload);&ndash;&gt;-->
<!--&lt;!&ndash;    if (res.data.code === '200') {&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.success('创建评价成功');&ndash;&gt;-->
<!--&lt;!&ndash;      // 重置输入框&ndash;&gt;-->
<!--&lt;!&ndash;      content.value = '';&ndash;&gt;-->
<!--&lt;!&ndash;      score.value = 0;&ndash;&gt;-->
<!--&lt;!&ndash;    } else {&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.error(res.data.message);&ndash;&gt;-->
<!--&lt;!&ndash;    }&ndash;&gt;-->
<!--&lt;!&ndash;  } catch (error) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.log("error",error);&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.error('创建评价失败');&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;</script>&ndash;&gt;-->

<!--&lt;!&ndash;<style scoped>&ndash;&gt;-->
<!--&lt;!&ndash;.create-comment-title {&ndash;&gt;-->
<!--&lt;!&ndash;  margin-left: 25%;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.dialog-image {&ndash;&gt;-->
<!--&lt;!&ndash;  max-width: 100%;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.custom-black-button {&ndash;&gt;-->
<!--&lt;!&ndash;  background-color: #000000 !important; /* 设置按钮背景为黑色 */&ndash;&gt;-->
<!--&lt;!&ndash;  border-color: #000000 !important; /* 设置按钮边框为黑色 */&ndash;&gt;-->
<!--&lt;!&ndash;  color: white !important; /* 设置按钮文字为白色 */&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.custom-black-button:hover {&ndash;&gt;-->
<!--&lt;!&ndash;  background-color: #333333 !important; /* 鼠标悬停时的背景颜色 */&ndash;&gt;-->
<!--&lt;!&ndash;  border-color: #333333 !important; /* 鼠标悬停时的边框颜色 */&ndash;&gt;-->
<!--&lt;!&ndash;  color: white !important; /* 鼠标悬停时的文字颜色 */&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->
<!--&lt;!&ndash;.bgimage {&ndash;&gt;-->
<!--&lt;!&ndash;  background-color: rgba(0, 0, 0, 0.3);&ndash;&gt;-->
<!--&lt;!&ndash;  background-image: url("../../assets/kenan.png");&ndash;&gt;-->

<!--&lt;!&ndash;  background-size: cover;&ndash;&gt;-->
<!--&lt;!&ndash;  background-repeat: no-repeat;&ndash;&gt;-->
<!--&lt;!&ndash;  background-position: center;&ndash;&gt;-->
<!--&lt;!&ndash;  min-height: 100vh;&ndash;&gt;-->

<!--&lt;!&ndash;}&ndash;&gt;-->
<!--&lt;!&ndash;.create-product-title {&ndash;&gt;-->
<!--&lt;!&ndash;  margin-left: 25%;&ndash;&gt;-->
<!--&lt;!&ndash;  color: white; /* ← 加上这一句 */&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->
<!--&lt;!&ndash;::v-deep(.el-form-item__label) {&ndash;&gt;-->
<!--&lt;!&ndash;  color: white;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->
<!--&lt;!&ndash;</style>&ndash;&gt;-->
<!--<template>-->
<!--  <div class="create_comment bgimage">-->
<!--    <h1 class="create-comment-title">创建评价</h1>-->
<!--    <el-form ref="form" label-width="120px" class="product-form">-->
<!--      &lt;!&ndash; 评价内容 &ndash;&gt;-->
<!--      <el-form-item label="评价内容" prop="commentContent">-->
<!--        <el-input v-model="content" placeholder="请输入评价内容" />-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 评分 &ndash;&gt;-->
<!--      <el-form-item label="评分" prop="score">-->
<!--        <el-rate-->
<!--            v-model="score"-->
<!--            :allow-half="true"-->
<!--            show-text-->
<!--            :texts="['极差', '失望', '一般', '满意', '惊喜']"-->
<!--        />-->
<!--      </el-form-item>-->


<!--      &lt;!&ndash; 提交按钮 &ndash;&gt;-->
<!--      <el-form-item>-->
<!--        <el-button-->
<!--            @click.prevent="handleCreateComment"-->
<!--            :disabled="createDisabled"-->
<!--            type="primary"-->
<!--            plain-->
<!--            class="custom-black-button"-->
<!--        >-->
<!--          创建评价-->
<!--        </el-button>-->
<!--      </el-form-item>-->
<!--    </el-form>-->
<!--  </div>-->
<!--</template>-->

<!--<script lang="ts" setup>-->
<!--import { ref, computed } from 'vue'-->
<!--import { ElMessage } from 'element-plus'-->
<!--import { useRoute } from 'vue-router'-->
<!--import { createComment } from '../../api/comment'-->

<!--// 顶层使用 useRoute 获取参数-->
<!--const route = useRoute()-->
<!--const productId = route.params.productId-->
<!--console.log("productId", productId)-->
<!--// 评价内容和评分-->
<!--const content = ref('')-->
<!--const score = ref<number>(0)-->

<!--// 按钮禁用逻辑-->
<!--const createDisabled = computed(() => !content.value || !score.value)-->

<!--// 创建评价事件-->
<!--async function handleCreateComment() {-->
<!--  const token = sessionStorage.getItem('token')-->
<!--  if (!token) {-->
<!--    ElMessage.error('请先登录!')-->
<!--    return-->
<!--  }-->

<!--  const payload = {-->
<!--    userId: Number(sessionStorage.getItem('userId')),-->
<!--    content: content.value,-->
<!--    score: score.value,-->
<!--    productId: productId-->
<!--  }-->

<!--  try {-->
<!--    const res = await createComment(payload)-->
<!--    if (res.data.code === '200') {-->

<!--      ElMessage.success('创建评价成功')-->
<!--      content.value = ''-->
<!--      score.value = 0-->
<!--    } else {-->
<!--      ElMessage.error(res.data.message)-->
<!--    }-->
<!--  } catch (error) {-->
<!--    console.error('error', error)-->
<!--    ElMessage.error('创建评价失败')-->
<!--  }-->
<!--}-->
<!--</script>-->

<!--<style scoped>-->
<!--.create-comment-title {-->
<!--  margin-left: 25%;-->
<!--}-->

<!--.dialog-image {-->
<!--  max-width: 100%;-->
<!--}-->

<!--.custom-black-button {-->
<!--  background-color: #000000 !important;-->
<!--  border-color: #000000 !important;-->
<!--  color: white !important;-->
<!--}-->

<!--.custom-black-button:hover {-->
<!--  background-color: #333333 !important;-->
<!--  border-color: #333333 !important;-->
<!--  color: white !important;-->
<!--}-->

<!--.bgimage {-->

<!--  background-image: url("../../assets/780.jpg");-->
<!--  background-position: center top;-->
<!--  background-size: 1500px auto; /* 或根据需求调整为 cover 或百分比 */-->
<!--  background-repeat: no-repeat;-->
<!--  background-attachment: fixed; /* 关键属性：背景固定 */-->
<!--  background-color: #7b6b4d; /* 深羊驼色兜底 */-->
<!--  min-height: 100vh;-->
<!--}-->

<!--.create-product-title {-->
<!--  margin-left: 25%;-->
<!--  color: white;-->
<!--}-->

<!--::v-deep(.el-form-item__label) {-->
<!--  color: white;-->
<!--}-->
<!--</style>-->
